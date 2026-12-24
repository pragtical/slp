---Test iteration bindings, visibility and shadowing in loop bodies.

local test = require "core.test"
local Scanner = require "plugins.slp.scanners.scanner"
local Locals = require "plugins.slp.analysis.locals"

-- Each case binds "value" and optionally "key". The collection is a read.
local cases = {
  { "PHP", "foreach ($items as $key => &$value) {" },
  { "PowerShell", "foreach ($value in $items) {" },
  { "Python", "for key, value in items:" },
  { "Starlark", "for key, value in items:" },
  { "Shell script", "for value in $items; do" },
  { "PKGBUILD", "for value in $items; do" },
  { "Ring", "for value in items" },
  { "Tcl", "foreach {key value} $items {" },
  { "R", "for (value in items) {" },
  { "Ruby", "for key, value in items do" },
  { "Ruby", "items.each do |key, value|", "end" },
  { "Awk script", "for (value in items) {" },
  { "AutoHotkey", "For key, value in items {" },
  { "GDScript", "for value in items:", "" },
  { "MoonScript", "for key, value in pairs items", "" },
  { "Nim", "for key, value in items:", "" },
  { "Julia", "for (key, value) in items", "end" },
  { "Gravity", "for (var value in items) {", "}" },
  { "Umka", "for key, value^ in items {", "}" },
  { "Objective-C", "for (NSString *value in items) {", "}", "NSString" },
  { "CMake", "FOREACH(key value IN ZIP_LISTS items entries)", "ENDFOREACH()" },
  { "Zig", "for (items, 0..) |*value, key| {", "}" },
  { "Scala", "for ((key, value) <- items) {", "}" },
  { "Meson", "foreach key, value : items", "endforeach" },
  { "Lua", "for key, value in pairs(items) do", "end" },
  { "Teal", "for key, value in pairs(items) do", "end" },
  { "Nelua", "for key, value in pairs(items) do", "end" },
  { "PICO-8", "for key, value in pairs(items) do", "end" },
  { "C#", "foreach (var (key, value) in items) {", "}" },
  { "C++", "for (const auto& [key, value] : items) {", "}" },
  { "C++", "for (const std::string& value : items) {", "}", "std::string" },
  { "C3", "foreach (key, &value : items) {", "}" },
  { "D", "foreach (key, ref value; items) {", "}" },
  { "AngelScript", "foreach (auto value, auto key : items) {", "}" },
  { "Java", "for (Widget value : items) {", "}", "Widget" },
  { "JavaScript", "for (const [key, value] of items) {", "}" },
  { "JavaScript", "for (const {key, value} of items) {", "}" },
  { "TypeScript", "for (let value of items) {", "}" },
  { "Dart", "for (final value in items) {", "}" },
  { "Groovy", "for (def value in items) {", "}" },
  { "Go", "for key, value := range items {", "}" },
  { "V", "for key, value in items {", "}" },
  { "Odin", "for value, key in items {", "}" },
  { "Swift", "for (key, value) in items {", "}" },
  { "Rust", "for (key, value) in items {", "}" },
  { "Kotlin", "for ((key, value) in items) {", "}" },
  { "Haxe", "for (value in items) {", "}" },
  { "Haxe", "for (key => value in items) {", "}" },
  { "Wren", "for (value in items) {", "}" },
  { "Buzz", "foreach (key, value in items) {", "}" },
  { "Perl", "foreach my $value (@items) {", "}" },
}

---Scan a loop fixture with an optional token cache.
---@param language string
---@param text string
---@param cache? table
local function scan(language, text, cache)
  local lines = Scanner.lines(text)
  local tags, _, locals = Scanner.scan(language, lines, cache)
  return { buffer = true, language = language, tags = tags, locals = locals }, {
    lines = lines,
  }
end

test.describe("Iteration variables", function()
  test.test(
    "PHP collects the writable parts of nested foreach targets",
    function()
      local source = [=[<?php
function display($rows) {
    FOREACH (load($rows, ["as" => $option]) /* as $wrong */
        AS $key => ['code' => &$code, $selector => [$first, , $last]]) {
        echo $code;
    }
    foreach ($rows as list($a, $b)) {}
    foreach ($rows as $obj->field) {}
    foreach ($rows as $dest[$offset]) {}
    $dictionary = [$code => $read];
    echo 'foreach ($fake as $ghost)';
}
]=]
      local cached = {}
      local file, doc = scan("PHP", source, cached)
      local seen = {}
      for _, tag in ipairs(file.locals) do
        seen[tag.name] = true
        test.equal(
          doc.lines[tag.line]:sub(tag.col, tag.col + #tag.name - 1),
          tag.name
        )
      end
      for _, name in ipairs { "rows", "key", "code", "first", "last", "a", "b" } do
        test.ok(seen[name], name)
      end
      for _, name in ipairs {
        "option",
        "wrong",
        "selector",
        "obj",
        "field",
        "dest",
        "offset",
        "read",
        "fake",
        "ghost",
      } do
        test.is_nil(seen[name], name)
      end
      test.is_nil(Locals.visible(file, doc, 3, 3).code)
      test.ok(Locals.visible(file, doc, 5, 9).code)
      local changed = scan("PHP", source:gsub("FOREACH", "other", 1), cached)
      test.is_nil(Locals.visible(changed, doc, 5, 9).code)
    end
  )

  test.test("loop locals shadow an outer name only in the body", function()
    local file, doc = scan(
      "Lua",
      [=[local item = {}
for item in pairs(item) do
  print(item)
end
print(item)
]=]
    )
    ---@param line integer
    ---@param col integer
    local function binding(line, col)
      return Locals.visible(file, doc, line, col).item.line
    end
    test.equal(binding(2, 5), 2)
    test.equal(binding(2, 19), 1)
    test.equal(binding(3, 10), 2)
    test.equal(binding(5, 8), 1)
  end)

  test.test("ignores incomplete headers and collection expressions", function()
    for _, example in ipairs {
      { "PHP", "<?php foreach ($items as $index => " },
      { "Python", "values = [x for x in items]" },
      { "Shell script", "echo for item in items" },
      { "Tcl", "puts foreach item" },
      { "JavaScript", "const text = 'for (let item of items) {'" },
      { "C++", "for (const auto& item : items)" },
      { "Lua", "-- for item in items do" },
    } do
      local file = scan(example[1], example[2])
      test.equal(#file.locals, 0, example[1])
      for _, tag in ipairs(file.tags) do
        test.not_equal(tag.name, "item")
        test.not_equal(tag.name, "index")
        test.not_equal(tag.name, "x")
      end
    end
  end)

  for _, case in ipairs(cases) do
    test.test(
      case[1] .. " identifies iteration targets in " .. case[2],
      function()
        local language, header, close, typeref = table.unpack(case)
        local text = header
          .. "\n  consume(value)\n"
          .. (close or "")
          .. "\nnext_line\n"
        local file, doc = scan(language, text)
        local group = close and file.locals or file.tags
        local seen = {}
        for _, tag in ipairs(group) do
          if tag.name == "key" or tag.name == "value" then
            test.is_nil(seen[tag.name], tag.name)
            test.equal(tag.line, 1)
            test.equal(tag.col, (header:find(tag.name, 1, true)))
            seen[tag.name] = tag
          end
          test.not_equal(tag.name, "items")
        end
        test.ok(seen.value, header)
        if typeref then test.equal(seen.value.typeref, typeref) end
        if header:find("key") then test.ok(seen.key) end
        if close then
          test.ok(Locals.visible(file, doc, 2, 3).value)
          test.is_nil(Locals.visible(file, doc, 4, 1).value)
          for _, tag in ipairs(file.tags) do
            test.not_equal(tag.name, "value")
          end
        end
      end
    )
  end
end)
