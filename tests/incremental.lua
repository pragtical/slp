---Compare incremental updates to fresh scans of the same document.

local test = require "core.test"
local Incremental = require "plugins.slp.scanners.incremental"
local Index = require "plugins.slp.index.symbols"
local Scanner = require "plugins.slp.scanners.scanner"

---Prepare the first indexed snapshot of the sample document.
---@param language string
---@param lines string[]
local function scan(language, lines)
  local path = "example"
  local rows, boundaries = {}, {}
  local tags, refs, locals, imports = Scanner.scan(
    language,
    lines,
    rows,
    nil,
    { path = path, boundaries = boundaries }
  )
  Index.order_tags(tags)
  for _, list in ipairs { tags, refs, locals } do
    for _, tag in ipairs(list) do
      tag.path, tag.language = path, language
    end
  end
  local file = {
    path = path,
    language = language,
    tags = tags,
    locals = locals,
    references = refs,
    imports = imports,
  }
  return {
    language = language,
    path = path,
    rows = { [language] = rows },
    files = { [language] = file },
    id = 1,
    snapshot = Incremental.snapshot(lines, nil, boundaries, function() end),
  }
end

---Apply an edit and check which existing records can be reused.
---@param state table
---@param lines string[]
---@param stable? boolean
local function update(state, lines, stable)
  local language = state.language
  local edit = Incremental.scan(state, lines)
  test.ok(edit, language)
  local file, reused = Incremental.commit(state, lines, nil, edit)
  state.files[language] = file
  test.equal(reused, stable, language)
  local fresh = scan(language, lines)
  for _, key in ipairs { "tags", "locals", "references", "imports" } do
    test.same(file[key], fresh.files[language][key], language .. " " .. key)
  end
  test.same(state.rows, fresh.rows)
  test.same(state.snapshot, fresh.snapshot)
end

test.describe("Incremental declarations", function()
  test.test(
    "inserts a prototype between guarded directives without scanning the next block",
    function()
      for _, language in ipairs {
        "C",
        "C++",
        "Objective-C",
        "GLSL",
        "HLSL",
        "FreeFEM++",
      } do
        local lines = Scanner.lines([[
#define CORE 1
#ifndef PRIVATE
# define PRIVATE static
#endif
/* Next unit */
#ifndef OMIT_OPTION
#include "config.h"
int option;
#endif
]])
        local state = scan(language, lines)
        table.insert(lines, 5, "\n")
        table.insert(lines, 6, "\n")
        update(state, lines, true)
        lines[6] = "int testing_function(int args);\n"
        local edit = Incremental.scan(state, lines)
        test.ok(edit, language)
        test.equal(edit.range.first, 5)
        test.equal(edit.range.last, 6)
        test.equal(edit.tags[1].kind, "prototype")
        test.equal(edit.tags[1].name, "testing_function")
        update(state, lines, false)
        table.remove(lines, 6)
        table.remove(lines, 5)
        update(state, lines, false)
      end
    end
  )

  test.test("handles an empty old or new range at the first line", function()
    local lines = Scanner.lines('#include "helper.h"\nint last;\n')
    local state = scan("C", lines)
    table.insert(lines, 1, "int first(void);\n")
    update(state, lines, false)
    table.remove(lines, 1)
    update(state, lines, false)
  end)

  test.test(
    "matches a fresh parse across insertions, deletions and signature edits",
    function()
      for _, language in ipairs { "C", "C++", "AngelScript", "GLSL", "HLSL" } do
        local lines = Scanner.lines([[
int first(int n) { return n; }
/// Use the previous value.
int middle(int value) {
  int localValue = first(value);
  return localValue;
}
int after(int numbers) {
  return first(numbers);
}
int tail;
]])
        local state = scan(language, lines)
        local tags = state.files[language].tags
        local first, tail = tags[1], tags[#tags]
        table.insert(lines, 4, "  /* } */ int extra = first(2);\n")
        update(state, lines, true)
        table.remove(lines, 4)
        lines[4] = "  int localValue = other(value);\n"
        update(state, lines, true)
        lines[3] = "int changed(int input) {\n"
        update(state, lines, false)
        tags = state.files[language].tags
        test.ok(first == tags[1])
        test.ok(tail == tags[#tags])
      end
    end
  )

  test.test("waits for the alias following a record body", function()
    for _, language in ipairs { "C", "C++" } do
      local lines = Scanner.lines([[
int first;
typedef struct {
  int value;
} Item;
int next;
]])
      local state = scan(language, lines)
      lines[4] = "}\n"
      test.is_nil(Incremental.scan(state, lines))
      table.insert(lines, 5, "Item;\n")
      update(state, lines, false)
      lines[3] = "  double value;\n"
      update(state, lines, false)
    end
  end)

  test.test(
    "replaces, appends and removes whole declarations at EOF",
    function()
      local lines = Scanner.lines("int first;\nint next;\nint final;\n")
      local state = scan("C", lines)
      lines[3] = "int final() { return next; }\n"
      update(state, lines, false)
      lines[4] = "int another() { return final(); }\n"
      update(state, lines, false)
      table.remove(lines)
      update(state, lines, false)
      table.remove(lines, 2)
      update(state, lines, false)
    end
  )

  test.test(
    "rescans long functions without touching unrelated declarations",
    function()
      local lines = Scanner.lines(
        "int first;\nint work() {\n"
          .. string.rep("  /* padding */\n", 8000)
          .. "  return 0;\n}\nint tail;\n"
      )
      local state = scan("C", lines)
      lines[6100] = "  int value = read();\n"
      local edit = Incremental.scan(state, lines)
      test.ok(edit)
      test.equal(edit.range.first, 2)
      test.equal(edit.range.last, 8004)
      test.equal(edit.locals[1].name, "value")
      test.equal(edit.references[1].name, "read")
    end
  )

  test.test(
    "preserves enclosing guards and relocates later conditional groups",
    function()
      local lines = Scanner.lines([[
#if ENABLED
int first;
int current(int n) {
  return n;
}
#else
int alternate;
#endif
#ifdef VERSION
#define VALUE 1
#else
#define VALUE 2
#endif
int tail;
]])
      local state = scan("C", lines)
      table.insert(lines, 4, "  int changed = 1;\n")
      update(state, lines, true)
      lines[4] = "#else\n"
      test.is_nil(Incremental.scan(state, lines))
      lines[4] = "#define NEW_ITEM 1\n"
      test.is_nil(Incremental.scan(state, lines))
    end
  )

  test.test(
    "rejects an unsafe splice without changing published rows",
    function()
      local original = [[int first;
int work() {
  run();
}
int after;
]]
      local state = scan("C", Scanner.lines(original))
      for _, change in ipairs {
        "/*",
        "{",
        "}",
        "#if SOMETHING",
        "#include <new.h>",
      } do
        local lines = Scanner.lines(original)
        lines[3] = change .. "\n"
        test.is_nil(Incremental.scan(state, lines), change)
      end
      test.same(state, scan("C", Scanner.lines(original)))
      local lines = Scanner.lines(original)
      lines[3] = "  done();\n"
      update(state, lines, true)
      local unsupported = scan("Lua", Scanner.lines("function f() end\n"))
      test.is_nil(Incremental.scan(unsupported, lines))
    end
  )
end)
