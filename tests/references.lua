---Test indexed references, call relationships and rename safety in the editor.

local core = require "core"
local common = require "core.common"
local command = require "core.command"
local config = require "core.config"
local test = require "core.test"
local slp = require "plugins.slp"
local References = require "plugins.slp.navigation.references"

local workspace = slp.workspace

---Wait for an editor or worker condition with a bounded deadline.
---@param condition fun():any Wait for a truthy result.
local function await(condition)
  local deadline = system.get_time() + 8
  repeat
    if workspace.error then error(workspace.error) end
    if condition() then return end
    if system.get_time() > deadline then error("Timed out waiting for SLP") end
    coroutine.yield(0.02)
  until false
end

---Write a project fixture to disk before opening it.
---@param path string
---@param text string
local function write(path, text)
  local f = assert(io.open(path, "wb"))
  assert(f:write(text))
  f:close()
end

---Wait for the workspace to publish the latest state of the document.
---@param doc core.doc
local function ready(doc)
  await(function()
    local file = workspace.index.files[doc.abs_filename]
    return not workspace.scan
      and file
      and file.buffer
      and file.change_id == doc:get_change_id()
  end)
end

---Create and open the main fixture and optional companion source.
---@param ctx table
---@param extension string
---@param text string
---@param other? string
local function open(ctx, extension, text, other)
  ctx.path = ctx.root .. PATHSEP .. "main." .. extension
  ctx.other = ctx.root .. PATHSEP .. "other." .. extension
  write(ctx.path, text)
  if other then write(ctx.other, other) end
  ctx.project = core.add_project(ctx.root)
  local doc = core.open_doc(ctx.path)
  ctx.view = core.root_view:open_doc(doc)
  workspace:rebuild()
  ready(doc)
  return doc
end

---Collect comparable source coordinates from a reference result.
---@param result table
local function positions(result)
  local matches = {}
  for _, file in ipairs(result.files) do
    for _, row in ipairs(file.lines) do
      for _, pos in ipairs(row.positions) do
        matches[#matches + 1] = common.basename(file.path)
          .. ":"
          .. row.line
          .. ":"
          .. pos.col1
      end
    end
  end
  return table.concat(matches, " ")
end

test.describe("Resolved project references", function()
  test.before_each(function(ctx)
    ctx.cwd = system.getcwd()
    ctx.root = core.temp_filename("-slp-references")
    assert(system.mkdir(ctx.root))
    ctx.delay = workspace.options.update_delay
    workspace.options.update_delay = 0
  end)

  test.after_each(function(ctx)
    if core.nag_view.visible and core.nag_view.title == "Apply Rename" then
      command.perform("dialog:select-no")
    end
    if core.command_view:is_open() then core.command_view:exit() end
    local root = core.root_view.root_node
    ---@param view table
    local function close(view)
      local node = root:get_node_for_view(view)
      if node then node:remove_view(root, view) end
    end
    if ctx.results then close(ctx.results) end
    for i = #core.docs, 1, -1 do
      local doc = core.docs[i]
      if
        doc.abs_filename and common.path_belongs_to(doc.abs_filename, ctx.root)
      then
        for _, view in ipairs(core.get_views_referencing_doc(doc)) do
          close(view)
        end
        table.remove(core.docs, i)
        doc:on_close()
      end
    end
    workspace.options.update_delay = ctx.delay
    if ctx.project then core.remove_project(ctx.project) end
    system.chdir(ctx.cwd)
    workspace:rebuild()
    common.rm(ctx.root, true)
  end)

  ---@param doc core.doc
  ---@param line integer
  ---@param col integer
  ---@param direction string
  local function calls(doc, line, col, direction)
    local result =
      assert(References.find(workspace, doc, line, col, "hierarchy"))
    return require("plugins.slp.navigation.calls").collect(
      workspace,
      result.indexes,
      result.target,
      direction,
      function() return true end
    )
  end

  test.test(
    "binds saved and live method calls to their respective classes",
    function(ctx)
      local doc = open(
        ctx,
        "php",
        [[<?php
class Alpha {
  public static function visit() {}
}
class Beta {
  public static function visit() {}
}
]],
        [[<?php
function render() {
  Alpha::visit();
  Beta::visit();
}
]]
      )
      local rows = calls(doc, 3, 28, "incoming")
      test.equal(#rows, 1)
      test.equal(rows[1].tag.name, "render")
      test.equal(#rows[1].sites, 1)
      test.equal(rows[1].sites[1].line, 3)
      local other = core.open_doc(ctx.other)
      core.root_view:open_doc(other)
      other:insert(4, 1, "  Alpha::visit();\n")
      ready(other)
      rows = calls(doc, 3, 28, "incoming")
      test.equal(#rows, 1)
      test.equal(#rows[1].sites, 2)
      rows = calls(other, 2, 11, "outgoing")
      test.equal(#rows, 2)
      test.ok(rows[1].tag.scope ~= rows[2].tag.scope)
    end
  )

  test.test(
    "follows named imports but skips shadowed parameters and nested calls",
    function(ctx)
      local doc = open(
        ctx,
        "js",
        [[export function compute(n) { return n; }
]],
        [[import { compute as calculate } from './main.js';
function render() {
  calculate(1);
  function nested() { calculate(2); }
}
function shadow(calculate) { calculate(3); }
]]
      )
      local rows = calls(doc, 1, 18, "incoming")
      test.equal(#rows, 2)
      test.equal(rows[1].tag.name, "nested")
      test.equal(rows[2].tag.name, "render")
      local other = core.open_doc(ctx.other)
      core.root_view:open_doc(other)
      ready(other)
      rows = calls(other, 2, 12, "outgoing")
      test.equal(#rows, 1)
      test.equal(rows[1].tag.name, "compute")
      test.equal(#rows[1].sites, 1)
      test.equal(rows[1].sites[1].line, 3)
    end
  )

  test.test(
    "finds outgoing calls in a saved implementation from its prototype",
    function(ctx)
      local doc = open(
        ctx,
        "c",
        [[void process(int n);
void start(void) { process(1); }
]],
        [[void report(int n) {}
void process(int count) { report(count); }
]]
      )
      local rows = calls(doc, 1, 8, "outgoing")
      test.equal(#rows, 1)
      test.equal(rows[1].tag.name, "report")
      test.equal(rows[1].sites[1].path, ctx.other)
    end
  )

  test.test(
    "keeps parameter writes and captures apart from fields, comments and shadows",
    function(ctx)
      local doc = open(
        ctx,
        "lua",
        [[local function example(value)
  value = transform(value)
  local function nested() return value end
  do
    local value = 2
    print(value)
  end
  print(other.value, "value") -- value
  return value
end
local function another(value) return value end
]],
        "value = 1\n"
      )
      local found = assert(References.find(workspace, doc, 2, 22))
      test.equal(
        positions(found),
        "main.lua:1:24 main.lua:2:3 main.lua:2:21 main.lua:3:34 main.lua:9:10"
      )
      test.ok(not References.find(workspace, doc, 8, 25))
    end
  )

  test.test(
    "checks each method receiver and its namespace across the database",
    function(ctx)
      local doc = open(
        ctx,
        "php",
        [=[<?php
namespace Site;
class First {
  public static function visit() {}
}
class Second {
  public static function visit() {}
}
First::visit();
Second::visit();
]=],
        [=[<?php
namespace More;
use Site\First as Page;
Page::visit();
\Site\First::visit();
\Site\Second::visit();
// First::visit();
echo "visit()";
]=]
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 4, 28))),
        "main.php:4:26 main.php:9:8 other.php:4:7 other.php:5:14"
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 9, 9, "tagged"))),
        "main.php:9:8 other.php:4:7 other.php:5:14"
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 2, 13))),
        "main.php:2:11 other.php:3:5 other.php:5:2 other.php:6:2"
      )
    end
  )

  ---@param path string
  local function read(path)
    local f = assert(io.open(path, "rb"))
    local text = f:read("*a")
    f:close()
    return text
  end

  ---@param ctx table
  ---@param replacement string
  local function preview(ctx, replacement)
    test.ok(command.perform("slp:preview-rename"))
    test.ok(core.command_view:is_open())
    core.command_view:set_text(replacement)
    core.command_view:submit()
    await(function() return not slp.navigation.request end)
    test.ok(core.active_view.result, "Expected a rename preview")
    ctx.results = core.active_view
    return ctx.results
  end

  test.test(
    "applies checked edits to a live buffer and the saved callers, preserving bytes",
    function(ctx)
      local original = "function calculate(x) return x end\ncalculate(2)\n"
      local other = "\239\187\191calculate(1)\r\ncalculate(calculate(3))"
      local doc = open(ctx, "lua", original, other)
      doc:set_selection(1, 12)
      local view = preview(ctx, "sum")
      test.equal(view.result.count, 5)
      view.list:toggle_check(3)
      view.apply_button.on_click()
      test.equal(core.nag_view.title, "Apply Rename")
      test.ok(command.perform("dialog:select-no"))
      test.ok(not core.nag_view.visible, core.log_items[#core.log_items].text)
      test.equal(read(ctx.other), other)
      test.ok(not doc:is_dirty())
      view.apply_button.on_click()
      core.nag_view:change_hovered(1)
      test.ok(command.perform("dialog:select"))
      local last = core.log_items[#core.log_items]
      test.ok(
        not core.nag_view.visible and not view.apply_button,
        last.text .. (last.info or "")
      )
      test.equal(doc.lines[1], "function sum(x) return x end\n")
      test.equal(doc.lines[2], "calculate(2)\n")
      test.ok(doc:is_dirty())
      test.equal(read(ctx.path), original)
      test.equal(read(ctx.other), "\239\187\191sum(1)\r\nsum(sum(3))")
      test.ok(not view:apply())
      core.root_view:open_doc(doc)
      ready(doc)
      await(function()
        local session = workspace.sessions.Lua
        return session and not session.pending and not session.scanning
      end)
      local refreshed = assert(References.find(workspace, doc, 1, 11))
      test.equal(refreshed.count, 4)
      doc:undo()
      test.equal(doc.lines[1], "function calculate(x) return x end\n")
    end
  )

  test.test(
    "rejects a stale file before editing any selected occurrence",
    function(ctx)
      local doc = open(ctx, "lua", "function compute() end\n", "compute()\n")
      doc:set_selection(1, 13)
      local view = preview(ctx, "updated")
      test.equal(view.result.count, 2)
      write(ctx.other, "changed()\n")
      test.ok(not view:apply())
      test.equal(read(ctx.other), "changed()\n")
      test.ok(not doc:is_dirty())
    end
  )

  -- Inject failures only during Apply, never while the editor is indexing.
  ---@param view table
  ---@param object table
  ---@param key string
  ---@param fault function
  local function failed_apply(view, object, key, fault)
    local original, saved = object[key], workspace.saved
    local notifications = {}
    ---@param self slp.workspace
    ---@param path string
    ---@param host string
    workspace.saved = function(self, path, host)
      notifications[#notifications + 1] = read(path)
      saved(self, path, host)
    end
    ---@param ... any
    object[key] = function(...) return fault(original, ...) end
    local ok, count, message = pcall(view.apply, view)
    object[key], workspace.saved = original, saved
    test.ok(ok, count)
    test.ok(not count and message)
    test.ok(view.apply_button)
    return message, notifications
  end

  test.test(
    "restores earlier files when a later caller cannot be reopened",
    function(ctx)
      local third = ctx.root .. PATHSEP .. "third.lua"
      local caller = "\239\187\191compute(1)\r\ncompute(2)"
      write(third, caller)
      local doc = open(ctx, "lua", "function compute(n) end\n", caller)
      doc:insert(1, 1, "-- unsaved\n")
      ready(doc)
      doc:set_selection(2, 13)
      local id = doc:get_change_id()
      local view = preview(ctx, "calculate")
      local files = view.result.files
      test.equal(#files, 3)
      files[2].lines[2].positions[1].checked = false
      local attempts, changed = 0, false
      local message, saved = failed_apply(
        view,
        io,
        "open",
        function(original, path, mode)
          if path == files[3].path and mode == "r+b" then
            attempts = attempts + 1
            if attempts == 2 then
              changed = read(files[2].path) ~= caller
              return nil, "simulated open failure"
            end
          end
          return original(path, mode)
        end
      )
      test.ok(changed)
      test.ok(message:find("simulated open failure", 1, true))
      test.equal(read(ctx.other), caller)
      test.equal(read(third), caller)
      test.equal(doc:get_change_id(), id)
      test.equal(doc.lines[1], "-- unsaved\n")
      test.equal(doc.lines[2], "function compute(n) end\n")
      test.equal(#saved, 1)
      test.equal(saved[1], caller)
      test.equal(files[2].lines[1].text, "compute(1)")
      test.equal(view:apply(), 3)
      test.equal(read(files[2].path), "\239\187\191calculate(1)\r\ncompute(2)")
      test.equal(
        read(files[3].path),
        "\239\187\191calculate(1)\r\ncalculate(2)"
      )
      doc:undo()
      test.equal(doc:get_change_id(), id)
    end
  )

  test.test(
    "rolls back the failing write and earlier writes on a truncate error",
    function(ctx)
      local third = ctx.root .. PATHSEP .. "third.lua"
      local caller = "compute(1)\r\ncompute(2)\n"
      write(third, caller)
      local doc = open(ctx, "lua", "function compute(n) end\n", caller)
      doc:set_selection(1, 13)
      local view = preview(ctx, "run")
      local writes = 0
      local message, saved = failed_apply(
        view,
        system,
        "ftruncate",
        function(original, ...)
          writes = writes + 1
          if writes == 2 then return false, "simulated truncate failure" end
          return original(...)
        end
      )
      test.ok(message:find("simulated truncate failure", 1, true))
      test.equal(read(ctx.other), caller)
      test.equal(read(third), caller)
      test.ok(not doc:is_dirty())
      test.equal(#saved, 2)
      test.equal(saved[1], caller)
      test.equal(saved[2], caller)
    end
  )

  for _, operation in ipairs { "write", "close" } do
    test.test("restores bytes after a failed " .. operation, function(ctx)
      local caller = "compute(1)\n"
      local doc = open(ctx, "lua", "function compute(n) end\n", caller)
      doc:set_selection(1, 13)
      local view = preview(ctx, "calculate")
      local attempts = 0
      local message = failed_apply(
        view,
        io,
        "open",
        function(original, path, mode)
          local handle, err = original(path, mode)
          if path ~= ctx.other or mode ~= "r+b" then return handle, err end
          attempts = attempts + 1
          if attempts ~= 2 then return handle, err end
          -- Forward I/O to the real file, failing just one operation after
          -- it has affected the file on disk.
          local proxy = {}
          for _, method in ipairs { "read", "seek", "write", "flush", "close" } do
            ---@param ... any
            proxy[method] = function(_, ...)
              if method ~= operation then return handle[method](handle, ...) end
              if method == "write" then
                local text = ...
                assert(handle:write(text:sub(1, 5)))
              else
                assert(handle:close())
              end
              return nil, "simulated " .. operation .. " failure"
            end
          end
          return proxy
        end
      )
      test.ok(message:find("simulated " .. operation .. " failure", 1, true))
      test.ok(message:find("Rename rolled back", 1, true))
      test.equal(read(ctx.other), caller)
      test.ok(not doc:is_dirty())
      test.equal(view:apply(), 2)
      test.equal(read(ctx.other), "calculate(1)\n")
    end)
  end

  test.test(
    "restores open documents, undo state and disk after a document edit fails",
    function(ctx)
      local third = ctx.root .. PATHSEP .. "third.lua"
      write(third, "compute()\n")
      local doc = open(ctx, "lua", "function compute() end\n", "compute()\n")
      doc:insert(1, 1, "-- unsaved\n")
      doc.undo_stack.force_group = true
      doc:insert(1, 1, "-- redo\n")
      doc:undo()
      ready(doc)
      doc:set_selection(2, 13)
      local view = preview(ctx, "run")
      local files = view.result.files
      test.equal(#files, 3)
      -- Opening a result after preview routes that edit through the buffer.
      local other = core.open_doc(files[2].path)
      core.root_view:open_doc(other)
      local id, other_id = doc:get_change_id(), other:get_change_id()
      local changed = false
      local maximum, timeout = config.max_undos, config.undo_merge_timeout
      config.max_undos, config.undo_merge_timeout = 1, 0
      local ok, message, saved = pcall(
        failed_apply,
        view,
        other,
        "insert",
        function(original, ...)
          original(...)
          changed = doc.lines[2] == "function run() end\n"
            and read(files[3].path) == "run()\n"
          error("simulated editor failure")
        end
      )
      config.max_undos, config.undo_merge_timeout = maximum, timeout
      test.ok(ok, message)
      test.ok(changed)
      test.ok(message:find("simulated editor failure", 1, true))
      test.equal(doc.lines[1], "-- unsaved\n")
      test.equal(doc.lines[2], "function compute() end\n")
      test.equal(doc:get_change_id(), id)
      local line, col = doc:get_selection()
      test.equal(line, 2)
      test.equal(col, 13)
      test.equal(other.lines[1], "compute()\n")
      test.equal(other:get_change_id(), other_id)
      test.equal(read(files[3].path), "compute()\n")
      test.equal(#saved, 1)
      test.equal(saved[1], "compute()\n")
      doc:redo()
      test.equal(doc.lines[1], "-- redo\n")
      doc:undo()
      doc:undo()
      test.ok(not doc:is_dirty())
      doc:redo()
      test.equal(view:apply(), 3)
    end
  )

  test.test(
    "keeps an external change and recovers other files when rollback is incomplete",
    function(ctx)
      local caller = "compute()\n"
      write(ctx.root .. PATHSEP .. "third.lua", caller)
      write(ctx.root .. PATHSEP .. "fourth.lua", caller)
      local doc = open(ctx, "lua", "function compute() end\n", caller)
      doc:set_selection(1, 13)
      local view = preview(ctx, "run")
      local files = view.result.files
      test.equal(#files, 4)
      local attempts = 0
      local message = failed_apply(
        view,
        io,
        "open",
        function(original, path, mode)
          if path == files[4].path and mode == "r+b" then
            attempts = attempts + 1
            if attempts == 2 then
              write(files[3].path, "new()\n")
              return nil, "simulated open failure"
            end
          end
          return original(path, mode)
        end
      )
      test.ok(message:find("rollback incomplete", 1, true))
      test.ok(message:find(files[3].path, 1, true))
      test.ok(message:find(files[4].path, 1, true))
      test.equal(read(files[2].path), caller)
      test.equal(read(files[3].path), "new()\n")
      test.equal(read(files[4].path), caller)
      test.ok(not doc:is_dirty())
      local recovery = assert(message:match("Original saved in ([^\n]+)"))
      test.ok(common.path_belongs_to(recovery, USERDIR))
      test.equal(read(recovery), caller)
      assert(os.remove(recovery))
      test.ok(not view:apply())
    end
  )

  test.test("requires a backup only when editing closed files", function(ctx)
    local doc = open(ctx, "lua", "function compute() end\n", "compute()\n")
    doc:set_selection(1, 13)
    local view = preview(ctx, "run")
    local message, saved = failed_apply(
      view,
      io,
      "tmpfile",
      function() return nil, "no temporary space" end
    )
    test.ok(message:find("no temporary space", 1, true))
    test.equal(#saved, 0)
    test.equal(read(ctx.other), "compute()\n")
    test.ok(not doc:is_dirty())
    view.list:toggle_check(3)
    local original = io.tmpfile
    ---Simulate a temporary file failure.
    io.tmpfile = function() error("unexpected backup") end
    local ok, count = pcall(view.apply, view)
    io.tmpfile = original
    test.ok(ok, count)
    test.equal(count, 1)
    test.equal(doc.lines[1], "function run() end\n")
    test.equal(read(ctx.other), "compute()\n")
  end)

  test.test(
    "renames a PHP foreach variable across repeated writes",
    function(ctx)
      local doc = open(
        ctx,
        "php",
        [=[<?php
function visit($rows) {
    foreach ($rows as $key => &$value) {
        show($value, $key);
    }
    foreach ($rows as $value) {}
}
function other($value) { return $value; }
]=]
      )
      doc:set_selection(4, 17)
      local view = preview(ctx, "entry")
      test.equal(view.result.count, 3)
      test.equal(view:apply(), 1)
      test.equal(doc.lines[3], "    foreach ($rows as $key => &$entry) {\n")
      test.equal(doc.lines[4], "        show($entry, $key);\n")
      test.equal(doc.lines[6], "    foreach ($rows as $entry) {}\n")
      test.equal(doc.lines[8], "function other($value) { return $value; }\n")
    end
  )

  test.test(
    "renames a Lua loop local independently of its source",
    function(ctx)
      local doc = open(
        ctx,
        "lua",
        [=[local item = {}
for item in pairs(item) do
  print(item)
end
print(item)
]=]
      )
      doc:set_selection(3, 10)
      local view = preview(ctx, "key")
      test.equal(view.result.count, 2)
      test.equal(view:apply(), 1)
      test.equal(doc.lines[2], "for key in pairs(item) do\n")
      test.equal(doc.lines[3], "  print(key)\n")
      test.equal(doc.lines[5], "print(item)\n")
    end
  )

  test.test(
    "renames only the sigiled parameter and preserves its sigil",
    function(ctx)
      local doc = open(
        ctx,
        "php",
        [=[<?php
function demo($item, $other) {
    $item = trim($item);
    return $other->item($item);
}
function another($item) { return $item; }
]=]
      )
      doc:set_selection(3, 8)
      local view = preview(ctx, "value")
      test.equal(view.result.count, 4)
      test.equal(view:apply(), 1)
      test.equal(doc.lines[2], "function demo($value, $other) {\n")
      test.equal(doc.lines[3], "    $value = trim($value);\n")
      test.equal(doc.lines[4], "    return $other->item($value);\n")
      test.equal(doc.lines[6], "function another($item) { return $item; }\n")
    end
  )

  test.test(
    "resolves imported Lua methods and excludes a different module with the same method",
    function(ctx)
      local doc = open(
        ctx,
        "lua",
        [=[local module = require "other"
local localObject = {}
function localObject:run() end
module:run()
localObject:run()
missing:run()
]=],
        [=[local M = {}
function M:run() end
M:run()
return M
]=]
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 4, 9))),
        "main.lua:4:8 other.lua:2:12 other.lua:3:3"
      )
      test.ok(not References.find(workspace, doc, 6, 10))
    end
  )

  test.test("resolves C field accesses from typed receivers", function(ctx)
    local doc = open(
      ctx,
      "c",
      [[typedef struct { int value; } A;
typedef struct { int value; } B;
int show(A *first, B *second) {
  return first->value + second->value;
}
]],
      [[int read(A item) {
  return item.value;
}
]]
    )
    test.equal(
      positions(assert(References.find(workspace, doc, 4, 18))),
      "main.c:1:22 main.c:4:17 other.c:2:15"
    )
  end)

  test.test(
    "distinguishes imported functions from function-local bindings and literals",
    function(ctx)
      local doc = open(
        ctx,
        "js",
        [[import {compute} from "./other";
compute(2);
function test(compute) { return compute(3); }
const obj = {compute: 2};
console.log(obj.compute);
]],
        [[export function compute(n) { return n + 1; }
const text = "compute";
const fn = compute;
]]
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 2, 2))),
        "main.js:1:9 main.js:2:1 other.js:1:17 other.js:3:12"
      )
    end
  )

  test.test(
    "keeps a global distinct from a shadowing parameter in the database",
    function(ctx)
      local doc = open(
        ctx,
        "c",
        [[int counter = 0;
int read(void) { return counter; }
]],
        [[int update(int counter) { return ++counter; }
void increment(void) { counter++; }
]]
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 1, 6))),
        "main.c:1:5 main.c:2:25 other.c:2:24"
      )
    end
  )

  test.test(
    "separates parameter reassignments in different Python functions",
    function(ctx)
      local doc = open(
        ctx,
        "py",
        [[def first(value):
    value = increment(value)
    return value
def second(value):
    return value
]]
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 1, 12))),
        "main.py:1:11 main.py:2:5 main.py:2:23 main.py:3:12"
      )
    end
  )

  test.test(
    "matches table reads but skips keys and local shadows in saved and unsaved buffers",
    function(ctx)
      local doc = open(
        ctx,
        "lua",
        "score = 1\nreturn {score = score}\n",
        "print(score)\nlocal score = 2\nreturn score\n"
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 1, 2))),
        "main.lua:1:1 main.lua:2:17 other.lua:1:7"
      )
      workspace:rebuild()
      ready(doc)
      test.equal(
        positions(assert(References.find(workspace, doc, 2, 18))),
        "main.lua:1:1 main.lua:2:17 other.lua:1:7"
      )
      local other = core.open_doc(ctx.other)
      core.root_view:open_doc(other)
      other:insert(1, 1, "-- score\n")
      ready(other)
      test.equal(
        positions(assert(References.find(workspace, doc, 1, 2))),
        "main.lua:1:1 main.lua:2:17 other.lua:2:7"
      )
    end
  )

  test.test(
    "handles TypeScript object keys and explicit import aliases",
    function(ctx)
      local doc = open(
        ctx,
        "ts",
        [[import {processItem as runItem} from "./other";
const data = {runItem: runItem(1)};
]],
        [[export function processItem(n: number) { return n; }
]]
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 2, 27))),
        "main.ts:1:24 main.ts:2:24"
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 1, 12))),
        "main.ts:1:9 other.ts:1:17"
      )
    end
  )

  test.test(
    "links C prototypes and definitions with distinct parameter spellings",
    function(ctx)
      local doc = open(
        ctx,
        "c",
        [[int compute(int x);
int main(void) { return compute(3); }
]],
        [[int compute(int n) { return n; }
]]
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 1, 6))),
        "main.c:1:5 main.c:2:25 other.c:1:5"
      )
    end
  )

  test.test(
    "navigates from a references tab to the precise occurrence",
    function(ctx)
      local doc = open(ctx, "lua", "function update() end\n", "update()\n")
      doc:set_selection(1, 11)
      test.ok(command.perform("slp:find-references"))
      await(function() return not slp.navigation.request end)
      test.ok(core.active_view.result)
      ctx.results = core.active_view
      local list = ctx.results.list
      test.is_nil(list.replacement)
      test.equal(list.total_results, 2)
      list:on_item_click(list.items[4], 1)
      test.equal(core.active_view.doc.abs_filename, ctx.other)
      test.equal(core.active_view.doc:get_selection_text(), "update")
    end
  )

  test.test(
    "rejects collisions and invalid replacements and cancels a superseded query",
    function(ctx)
      local doc =
        open(ctx, "lua", "local function run(a, b) return a + b end\n")
      doc:set_selection(1, 20)
      test.ok(not References.find(workspace, doc, 1, 20, "rename", "b"))
      test.ok(command.perform("slp:preview-rename"))
      for _, word in ipairs { "a", "end", "a.b", "q()", "" } do
        test.ok(not core.command_view.state.validate(word))
      end
      core.command_view:exit()
      test.ok(command.perform("slp:find-references"))
      doc:set_selection(1, 2)
      await(function() return not slp.navigation.request end)
      test.equal(core.active_view, ctx.view)
    end
  )

  test.test("excludes invalid relative namespace paths", function(ctx)
    local doc = open(
      ctx,
      "php",
      [=[<?php
namespace Site;
class First {}
Site\First::call();
\Site\First::call();
]=],
      [=[<?php
namespace Site;
class Second {}
]=]
    )
    test.equal(
      positions(assert(References.find(workspace, doc, 2, 12))),
      "main.php:2:11 main.php:5:2 other.php:2:11"
    )
  end)

  test.test("preserves an encoded caller during a disk rename", function(ctx)
    local encoding = require "encoding"
    ---@param text string
    local function encode(text)
      return assert(
        encoding.convert(
          "UTF-16LE",
          "UTF-8",
          text,
          { handle_to_bom = true, strict = true }
        )
      )
    end
    local doc = open(
      ctx,
      "lua",
      "function compute() end\n",
      encode('print("café", compute())\r\n')
    )
    doc:set_selection(1, 13)
    local view = preview(ctx, "go")
    test.equal(view.result.count, 2)
    test.equal(view:apply(), 2)
    test.equal(read(ctx.other), encode('print("café", go())\r\n'))
  end)

  test.test(
    "keeps class and namespace paths separate with a shared spelling",
    function(ctx)
      local doc = open(
        ctx,
        "php",
        [=[<?php
namespace Site;
class Module {}
Module::run();
\Site\Module\Tasks::run();
]=],
        [=[<?php
namespace Site\Module;
class Tasks {}
]=]
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 5, 9))),
        "main.php:5:7 other.php:2:16"
      )
      test.equal(
        positions(assert(References.find(workspace, doc, 3, 9))),
        "main.php:3:7 main.php:4:1"
      )
    end
  )

  test.test(
    "rejects unresolved or ambiguous references rather than falling back to words",
    function(ctx)
      write(ctx.root .. PATHSEP .. "third.lua", "function repeated() end\n")
      local doc =
        open(ctx, "lua", "repeated()\nunknown()\n", "function repeated() end\n")
      test.ok(not References.find(workspace, doc, 1, 3, "rename", "merged"))
      test.ok(not References.find(workspace, doc, 2, 3))
    end
  )

  test.test(
    "uses a macro definition as the target while excluding text in a comment",
    function(ctx)
      local doc =
        open(ctx, "c", "#define LIMIT 64\nint table[LIMIT]; // LIMIT\n")
      test.equal(
        positions(assert(References.find(workspace, doc, 1, 10))),
        "main.c:1:9 main.c:2:11"
      )
    end
  )

  test.test(
    "renames mutually exclusive definitions from a preprocessor condition",
    function(ctx)
      local doc = open(
        ctx,
        "c",
        [[#ifndef BUILD_ID
#if FIRST
  #define PLATFORM "first"
#elif SECOND
  #define PLATFORM "second"
#else
  #define PLATFORM "other"
#endif
#if !defined(PLATFORM)
  #error "PLATFORM"
#endif
#define BUILD_ID PREFIX "-" PLATFORM
#endif
]],
        "const char *unrelated = PLATFORM; // PLATFORM\n"
      )
      local expected =
        "main.c:3:11 main.c:5:11 main.c:7:11 main.c:9:14 main.c:12:29"
      test.equal(
        positions(assert(References.find(workspace, doc, 5, 12))),
        expected
      )
      doc:set_selection(9, 18)
      local view = preview(ctx, "TARGET")
      test.equal(positions(view.result), expected)
      test.equal(view:apply(), 1)
      test.equal(doc.lines[3], '  #define TARGET "first"\n')
      test.equal(doc.lines[9], "#if !defined(TARGET)\n")
      test.equal(doc.lines[10], '  #error "PLATFORM"\n')
      test.equal(doc.lines[12], '#define BUILD_ID PREFIX "-" TARGET\n')
    end
  )

  test.test(
    "resolves nested alternatives in an indexed header through an include",
    function(ctx)
      write(
        ctx.root .. PATHSEP .. "options.hpp",
        [[#if HOST
#if WIDE
#define WIDTH 80
#else
#define WIDTH 40
#endif
#else
#define WIDTH 20
#endif
]]
      )
      local doc = open(
        ctx,
        "cpp",
        '#include "options.hpp"\nint cols = WIDTH;\n',
        "#if OTHER\n#define WIDTH 10\n#else\n#define WIDTH 15\n#endif\nint x = WIDTH;\n"
      )
      local expected =
        "main.cpp:2:12 options.hpp:3:9 options.hpp:5:9 options.hpp:8:9"
      test.equal(
        positions(assert(References.find(workspace, doc, 2, 14))),
        expected
      )
      workspace:rebuild()
      ready(doc)
      test.equal(
        positions(assert(References.find(workspace, doc, 2, 14))),
        expected
      )
    end
  )

  test.test(
    "keeps independent redefinitions out of conditional rename groups",
    function(ctx)
      local doc = open(
        ctx,
        "c",
        [[#if FIRST
#define LIMIT 10
#undef LIMIT
#define LIMIT 20
#else
#define LIMIT 30
#endif
int value = LIMIT;
]]
      )
      test.ok(not References.find(workspace, doc, 8, 14, "rename", "BOUND"))
      test.equal(
        positions(assert(References.find(workspace, doc, 2, 10))),
        "main.c:2:9"
      )
    end
  )

  test.test(
    "keeps an embedded script's parameter separate from markup and strings",
    function(ctx)
      local doc = open(
        ctx,
        "html",
        [=[<p>count</p>
<script>
function render(count) {
  return count + "count";
}
</script>
]=]
      )
      doc:set_selection(3, 18)
      workspace:activate(doc)
      ready(doc)
      test.equal(
        positions(assert(References.find(workspace, doc, 3, 18))),
        "main.html:3:17 main.html:4:10"
      )
    end
  )
end)
