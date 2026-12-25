---Drive real Pragtical commands, edits, asynchronous updates and selections.

local core = require "core"
local common = require "core.common"
local command = require "core.command"
local keymap = require "core.keymap"
local config = require "core.config"
local test = require "core.test"
local http = require "core.http"
local slp = require "plugins.slp"
local workspace = slp.workspace

---Yield to the editor until the predicate succeeds or the timeout expires.
---@param condition fun():any Wait for a truthy result.
---@param timeout? number
local function await(condition, timeout)
  local start = system.get_time()
  repeat
    if workspace.error then error(workspace.error) end
    if condition() then return end
    if system.get_time() - start > (timeout or 5) then
      error("Timed out waiting for index or UI")
    end
    coroutine.yield(0.02)
  until false
end

---Write an exact byte sequence to a project fixture.
---@param path string
---@param data string
local function write(path, data)
  local f = assert(io.open(path, "wb"))
  f:write(data)
  f:close()
end

---Read back the contents of a saved fixture.
---@param path string
local function read(path)
  local f = assert(io.open(path, "rb"))
  local data = f:read("*a")
  f:close()
  return data
end

---Close this editor view through its containing node.
---@param view core.docview
local function close(view)
  local root = core.root_view.root_node
  local node = root:get_node_for_view(view)
  if node then node:remove_view(root, view) end
  -- The dummy display can run at 0 FPS, skipping core.step's post-draw cleanup.
  if #core.get_views_referencing_doc(view.doc) == 0 then
    for i, doc in ipairs(core.docs) do
      if doc == view.doc then
        table.remove(core.docs, i)
        doc:on_close()
        break
      end
    end
  end
end

---Perform a registered SLP command and assert it was enabled.
---@param name string
local function run(name) test.ok(command.perform("slp:" .. name), name) end

test.describe("Pragtical integration", function()
  test.before_each(function(ctx)
    ctx.cwd = system.getcwd()
    ctx.root = core.temp_filename("-slp tests")
    assert(system.mkdir(ctx.root))
    ctx.path = ctx.root .. PATHSEP .. "program.lua"
    ctx.other = ctx.root .. PATHSEP .. "library file.lua"
    local ignored = ctx.root .. PATHSEP .. ".git"
    assert(system.mkdir(ignored))
    write(
      ignored .. PATHSEP .. "ignore.lua",
      "function " .. "hiddenTag() end\n"
    )
    write(ctx.path, "local result = Tools:calculateArea(3, 4)\n")
    write(
      ctx.other,
      "-- library\nfunction "
        .. "Tools:calculateArea(w,h)\n  return w * h\nend\n"
    )
    ctx.initial_commands = workspace.commands
    ctx.order = workspace.options.symbols_order
    ctx.delay = workspace.options.update_delay
    ctx.hide_info = config.plugins.autocomplete.hide_info
    ctx.max_suggestions = config.plugins.autocomplete.max_suggestions
    ctx.project_index = workspace.options.project_index
    ctx.external_imports = workspace.options.external_imports
    ctx.import_paths = workspace.options.import_paths
    workspace.options.project_index = true
    ctx.previous_interfaces = workspace.libraries.interface_root
    workspace.libraries.interface_root = ctx.root .. PATHSEP .. "interfaces"
    ctx.previous_root, ctx.http_get = workspace.libraries.root, http.get
    ctx.local_libraries = workspace.options.libraries
    workspace.options.libraries = {}
    ctx.cache = core.temp_filename("-slp-cache")
    workspace.libraries.root = ctx.cache
    workspace.options.update_delay = 0
    ctx.project = core.add_project(ctx.root)
    ctx.doc = core.open_doc(ctx.path)
    ctx.view = core.root_view:open_doc(ctx.doc)
    ctx.doc:set_selection(1, 23)
    workspace:rebuild()
    await(
      function()
        return not workspace.scan and workspace.index.names.calculateArea
      end
    )
  end)

  test.after_each(function(ctx)
    if ctx.restore_maven then system.setenv("MAVEN_REPO_LOCAL", ctx.maven) end
    workspace.commands = ctx.initial_commands
    workspace.libraries.interface_root = ctx.previous_interfaces
    workspace.libraries.root, http.get = ctx.previous_root, ctx.http_get
    workspace.options.libraries = ctx.local_libraries
    if core.command_view:is_open() then core.command_view:exit() end
    slp.outline:set_docked(false)
    if slp.outline:is_visible() then slp.outline:hide() end
    slp.hints:hide_floating()
    slp.hints.autocomplete.close()
    slp.hints.autocomplete.map.slp = nil
    slp.hints.autocomplete.map.slp_test_words = nil
    slp.navigation.history = {}
    workspace.options.symbols_order = ctx.order
    workspace.options.update_delay = ctx.delay
    config.plugins.autocomplete.hide_info = ctx.hide_info
    config.plugins.autocomplete.max_suggestions = ctx.max_suggestions
    workspace.options.project_index = ctx.project_index
    workspace.options.external_imports = ctx.external_imports
    workspace.options.import_paths = ctx.import_paths
    for i = #core.docs, 1, -1 do
      local doc = core.docs[i]
      if
        doc.abs_filename
        and (
          common.path_belongs_to(doc.abs_filename, ctx.root)
          or common.path_belongs_to(doc.abs_filename, ctx.cache)
        )
      then
        for _, view in ipairs(core.get_views_referencing_doc(doc)) do
          close(view)
        end
      end
    end
    if ctx.nested then core.remove_project(ctx.nested) end
    if ctx.project then core.remove_project(ctx.project) end
    system.chdir(ctx.cwd)
    workspace:rebuild()
    common.rm(ctx.root, true)
    if system.get_file_info(ctx.cache) then common.rm(ctx.cache, true) end
  end)

  test.test(
    "opens a large indexed document without building an intermediate disk outline",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "large.lua"
      local lines = { "--[[\n", string.rep("large comment\n", 17000), "]]\n" }
      for i = 1, 1500 do
        lines[#lines + 1] = "function sample" .. i .. "() end\n"
      end
      write(path, table.concat(lines))
      workspace:rebuild_index(ctx.doc)
      await(
        function() return not workspace.scan and workspace.index.files[path] end
      )
      local saved = workspace.index.files[path]
      test.ok(saved.reader)
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      local panel = slp.outline
      panel:set_docked(true)
      -- Refresh before the first buffer tick, with a warm project index.
      panel:refresh()
      test.equal(workspace:document_file(doc), saved)
      test.is_nil(panel.file)
      await(function()
        panel:refresh()
        return panel.file and not panel.build
      end)
      test.ok(panel.file.buffer)
      test.equal(#panel.tree.items, 1500)
      test.equal(panel.tree.items[1500].name, "sample1500")
      test.is_nil(rawget(panel.tree.items[1], "tooltip"))
      test.contains(panel.tree.items[1].tooltip, "large.lua")
      test.is_nil(doc.slp_rows[9000].tokens)
      local scanner = require "plugins.slp.scanners.scanner"
      local rules = require("plugins.slp.protocol.languages").rules("Lua")
      test.equal(scanner.caret(rules, doc, 9000, 5), "comment")
      test.equal(scanner.identifier(rules, doc, 17003, 11), "sample1")
      doc:insert(1, 1, "function unsavedEdit() end\n")
      await(function()
        panel:refresh()
        return not panel.build and workspace.index.names.unsavedEdit
      end)
      test.equal(panel.tree.items[1].name, "unsavedEdit")
      close(view)
      await(function() return workspace.index.files[path] == saved end)
      test.is_nil(workspace.index.names.unsavedEdit)
      test.ok(workspace.index.names.sample1500)
    end
  )

  test.test(
    "completes deep edits immediately and keeps unchanged outline rows",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "large.c"
      local offset = 20000
      write(path, string.rep("/* padding */\n", offset) .. [[
int targetEntry(int n) { return n; }
int work(int value) {
  targetEntry(value);
  return value;
}
int following(void) { return 0; }
void assembly(void) { asm("nop"); }
]])
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      local panel = slp.outline
      panel:set_docked(true)
      ---Wait for the C outline to catch up with the current buffer.
      local function ready()
        panel:refresh()
        local state = workspace.open[doc]
        local file = state and state.files and state.files.C
        return file
          and file.change_id == doc:get_change_id()
          and panel.file == state.document
          and not panel.build
      end
      await(ready, 10)
      local items = panel.tree.items
      local following = items[3]
      test.equal(following.name, "following")
      test.contains(following.tooltip, "large.c:20006")
      test.is_nil(doc.slp_rows[offset].tokens)
      local line = offset + 3
      doc:insert(line, 3, "targetEnt ")
      doc:set_selection(line, 12)
      slp.hints:complete(view, false)
      local source = slp.hints.autocomplete.map.slp
      test.ok(source)
      test.equal(source.items[1].text, "targetEntry")
      test.equal(workspace.language, "C")
      doc:remove(line, 3, line, 13)
      doc:insert(line, 1, "  int added = value;\n")
      await(ready)
      test.ok(panel.tree.items == items)
      test.equal(following.data.line, offset + 7)
      test.contains(following.tooltip, "large.c:20007")
      local context = require "plugins.slp.analysis.context"
      local query = context.at(workspace.index, doc, line + 1, 3)
      test.ok(query.visible.added)
      test.ok(query.visible.value)
      local file = workspace.index.files[path]
      test.equal(file.references[1].line, line + 1)
      test.equal(workspace:language_at(doc, offset + 8, 29), "x86 Assembly")
      doc:remove(line, 1, line + 1, 1)
      await(ready)
      test.ok(panel.tree.items == items)
      test.equal(following.data.line, offset + 6)
      test.is_nil(context.at(workspace.index, doc, line, 3).visible.added)
      doc:insert(offset + 2, 5, "re")
      await(ready)
      test.ok(workspace.index.names.rework)
      test.is_nil(workspace.index.names.work)
      test.equal(panel.tree.items[2].name, "rework")
      local renamed = workspace.open[doc].files.C
      doc:save()
      await(function()
        local state = workspace.open[doc]
        return not state.dirty
          and not state.due
          and not workspace.scan
          and ready()
      end)
      test.ok(workspace.open[doc].files.C == renamed)
      doc:insert(line, 1, "/*")
      await(ready, 10)
      test.is_nil(workspace.index.names.following)
      test.is_nil(workspace.open[doc].files["x86 Assembly"])
    end
  )

  for _, case in ipairs {
    { language = "C", file = "combined.c", next_line = "/* Next unit */\n" },
    {
      language = "C++",
      file = "combined.cpp",
      next_line = "void Panel::paint() {}\n",
      group = "Panel",
    },
  } do
    test.test(
      "patches the outline for a prototype after a macro guard in "
        .. case.language,
      function(ctx)
        local path = ctx.root .. PATHSEP .. case.file
        write(path, [[
#define CORE 1
#ifndef PRIVATE
# define PRIVATE static
#endif
]] .. case.next_line .. [[
#if OPTIONS
#include "config.h"
int following;
#endif
void assembly(void) { asm("nop"); }
]] .. string.rep("/* padding */\n", 1500))
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        local panel = slp.outline
        panel:set_docked(true)
        ---Wait for this language's outline to reflect the current edit.
        local function ready()
          panel:refresh()
          local state = workspace.open[doc]
          local file = state and state.files and state.files[case.language]
          return file
            and file.change_id == doc:get_change_id()
            and panel.file == state.document
            and not panel.build
        end
        await(ready)
        local items = panel.tree.items
        local next_index = case.group and 4 or 3
        local following = items[next_index]
        if case.group then test.equal(items[3].name, case.group) end
        test.equal(following.name, "following")
        doc:insert(5, 1, "\n\n")
        await(ready)
        doc:set_selection(6, 1)
        core.root_view:on_text_input("int testing_function(int args)")
        core.root_view:on_text_input(";")
        await(ready)
        test.ok(panel.tree.items == items)
        test.equal(items[3].name, "testing_function")
        test.equal(items[3].data.line, 6)
        test.equal(items[3].kind, "prototype")
        test.equal(panel.kind_counts.prototype, 1)
        test.ok(panel.tree.selected_item == items[3])
        test.ok(items[next_index + 1] == following)
        test.contains(following.tooltip, case.file .. ":10")
        doc:insert(6, 5, "new_")
        await(ready)
        test.ok(panel.tree.items == items)
        test.equal(items[3].name, "new_testing_function")
        test.is_nil(workspace.index.names.testing_function)
        doc:remove(5, 1, 7, 1)
        await(ready)
        test.ok(panel.tree.items == items)
        test.ok(items[next_index] == following)
        test.equal(following.order, next_index)
        test.contains(following.tooltip, case.file .. ":8")
        test.is_nil(panel.kind_counts.prototype)
        test.is_nil(workspace.index.names.new_testing_function)
      end
    )
  end

  test.test("shows the full plugin name in Tools and Settings", function()
    local name = "Scriptable Language Protocol"
    test.equal(config.plugins.slp.config_spec.name, name)
    local menu = core.menu_view.registrations.slp.entries[1]
    test.equal(menu.id, "slp")
    test.equal(menu.text, name)
  end)

  test.test("describes every option in Settings", function()
    for _, option in ipairs(config.plugins.slp.config_spec) do
      test.match(option.description or "", "%S", option.path)
    end
  end)

  test.test(
    "opts into the right panel and switches back without stealing focus",
    function(ctx)
      local option
      for _, spec in ipairs(workspace.options.config_spec) do
        if spec.path == "show_symbols" then option = spec end
      end
      local panel, root = slp.outline, core.root_view.root_node
      local item = core.status_view:get_item("slp:symbols")
      test.not_ok(option.default)
      test.not_ok(workspace.options.show_symbols)
      test.is_nil(root:get_node_for_view(panel))
      test.ok(item:predicate())
      option.on_apply(true)
      test.ok(panel:is_visible())
      test.not_ok(panel.floating)
      test.not_ok(item:predicate())
      test.equal(core.active_view, ctx.view)
      local node = root:get_node_for_view(panel)
      test.ok(node.locked.x)
      panel.size.x = 0
      panel:update()
      test.ok(panel:get_width() > 0)
      option.on_apply(true)
      test.equal(root:get_node_for_view(panel), node)
      run("view-document-symbols")
      test.equal(core.active_view, panel.filter.textview)
      test.ok(keymap.on_key_pressed("escape"))
      test.ok(panel:is_visible())
      test.equal(core.active_view, ctx.view)
      option.on_apply(false)
      test.not_ok(panel:is_visible())
      test.is_nil(root:get_node_for_view(panel))
      test.ok(item:predicate())
      test.equal(core.active_view, ctx.view)
      run("view-document-symbols")
      test.ok(panel.floating_visible)
      option.on_apply(true)
      test.not_ok(panel.floating_visible)
      test.ok(panel:is_visible())
      test.equal(core.active_view, ctx.view)
    end
  )

  test.test(
    "preserves the last good tag file when publication fails",
    function(ctx)
      local storage = require "plugins.slp.index.storage"
      local path = ctx.root .. PATHSEP .. "previous.tags"
      local missing = core.temp_filename(".part", ctx.root)
      write(path, "last good version")
      test.not_ok(storage.replace(missing, path))
      test.equal(read(path), "last good version")
      test.is_nil(system.get_file_info(missing .. ".bak"))
    end
  )

  test.test(
    "opens a definition from a second root and returns to the original caret",
    function(ctx)
      test.is_nil(workspace.index.names.hiddenTag)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, ctx.other)
      local line, col = core.active_view.doc:get_selection()
      test.equal(line, 2)
      test.equal(col, 16)
      run("go-back")
      test.equal(core.active_view.doc.abs_filename, ctx.path)
      line, col = ctx.doc:get_selection()
      test.equal(line, 1)
      test.equal(col, 23)
    end
  )

  test.test(
    "refreshes unsaved, undone and saved symbols, and restores disk state on close",
    function(ctx)
      local doc = ctx.doc
      doc:insert(1, 1, "function " .. "freshTag() end\n")
      await(function() return workspace.index.names.freshTag end)
      doc:undo()
      await(function() return not workspace.index.names.freshTag end)
      doc:insert(1, 1, "function " .. "savedTag() end\n")
      doc:save()
      await(function() return workspace.index.names.savedTag end)
      doc:insert(1, 1, "function " .. "discardedTag() end\n")
      await(function() return workspace.index.names.discardedTag end)
      close(ctx.view)
      await(
        function()
          return not workspace.open[doc]
            and not workspace.index.names.discardedTag
            and workspace.index.names.savedTag
        end
      )
      test.is_nil(system.get_file_info(ctx.root .. PATHSEP .. "tags"))
    end
  )

  test.test(
    "displays information and argument hints without stealing focus",
    function(ctx)
      run("show-symbol-info")
      test.ok(slp.hints.floating_visible)
      test.equal(slp.hints.rows[1].text, "Tools:calculateArea(w,h)")
      ctx.doc:set_selection(1, 39)
      run("show-signature")
      test.contains(slp.hints.rows[1].text, "argument 2")
      test.equal(slp.hints.rows[1].parameter, "h")
      test.ok(core.active_view == ctx.view)
      ctx.doc:set_selection(1, 1)
      slp.hints:update()
      test.not_ok(slp.hints.floating_visible)
    end
  )

  test.test(
    "emphasizes the active parameter and puts matching overloads first",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "overload.cpp"
      write(
        path,
        [[void paint(int x);
void paint(int x, int y);
void render() {
    paint(1, 2);
}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      await(
        function()
          return not workspace.scan
            and workspace.index.files[path]
            and workspace.index.files[path].buffer
        end
      )
      doc:set_selection(4, 14)
      run("show-signature")
      local rows = slp.hints.rows
      test.equal(rows[1].parameter, "int y")
      test.contains(rows[1].text, "argument 2")
      test.ok(rows[1].offset > 0)
      test.equal(#rows, 2)
    end
  )

  test.test(
    "completes a qualified member through the native popup and shows its signature",
    function(ctx)
      ctx.doc:set_selection(1, 1)
      core.root_view:on_text_input("Tools.")
      test.ok(slp.hints.autocomplete.is_open())
      test.ok(command.perform("autocomplete:complete"))
      test.match(ctx.doc.lines[1], "^Tools%.calculateArea")
      core.root_view:on_text_input("(")
      test.equal(slp.hints.mode, "signature")
      test.ok(slp.hints.floating_visible)
    end
  )

  test.test(
    "offers an implicit scope next to a built-in and completes its members",
    function(ctx)
      write(
        ctx.other,
        "function utf8.custom() end\nutf8extra = {}\nfunction utf8extra.byte(text) end\n"
      )
      workspace:rebuild()
      await(
        function()
          return not workspace.scan and workspace.index.members.utf8extra
        end
      )
      local ac = slp.hints.autocomplete
      ctx.doc:insert(1, 1, "\n")
      ctx.doc:set_selection(1, 1)
      core.root_view:on_text_input("utf8")
      local items = {}
      for _, item in ipairs(ac.map.slp.items) do
        items[item.text] = item
      end
      test.equal(items.utf8.info, "Module")
      test.ok(items.utf8extra)
      test.equal(items.utf8extra.info, "Module")
      test.contains(items.utf8extra.desc, "library file.lua")
      core.root_view:on_text_input("e")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(ctx.doc.lines[1], "utf8extra\n")
      core.root_view:on_text_input(".")
      test.equal(ac.map_manually.slp.items[1].text, "byte")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(ctx.doc.lines[1], "utf8extra.byte\n")
    end
  )

  ---Use a global declaration for tests of unqualified completion and fallback
  ---words. Member completion has its own receiver and replacement range.
  ---@param ctx table
  local function global_area(ctx)
    write(ctx.other, "function calculateArea(w,h) return w * h end\n")
    workspace:rebuild()
    await(
      function()
        return not workspace.scan and workspace.index.names.calculateArea
      end
    )
  end

  test.test(
    "distinguishes SLP completions from text even with Hide Info enabled",
    function(ctx)
      global_area(ctx)
      local ac = slp.hints.autocomplete
      local normal = ac.icons.normal
      ctx.doc:set_selection(1, 1)
      config.plugins.autocomplete.hide_info = true
      core.root_view:on_text_input("calculateAr")
      local item = ac.map.slp.items[1]
      test.equal(item.text, "calculateArea")
      test.equal(item.info, "Function")
      test.contains(ac.icons[item.icon].char, "Function")
      test.ok(ac.icons[item.icon].char ~= normal.char)
      test.ok(config.plugins.autocomplete.hide_info)
      ac.close()
      config.plugins.autocomplete.hide_info = false
      run("complete")
      local manual = ac.map_manually.slp.items[1]
      test.equal(manual.info, item.info)
      test.equal(utf8.len(ac.icons[manual.icon].char), 1)
      test.ok(ac.icons.normal == normal)
      test.ok(command.perform("autocomplete:complete"))
      test.match(ctx.doc.lines[1], "^calculateArealocal result")
    end
  )

  test.test(
    "orders tagged completions before shorter words and keeps word fallbacks",
    function(ctx)
      global_area(ctx)
      local ac = slp.hints.autocomplete
      ac.add {
        name = "slp_test_words",
        items = { calcul = "normal", calculateArea = "normal" },
      }
      ctx.doc:insert(1, 1, "\n\n")
      ctx.doc:set_selection(1, 1)
      config.plugins.autocomplete.max_suggestions = 1
      core.root_view:on_text_input("calcu")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(ctx.doc.lines[1], "calculateArea\n")
      config.plugins.autocomplete.max_suggestions = 2
      ctx.doc:set_selection(2, 1)
      core.root_view:on_text_input("calcu")
      test.ok(command.perform("autocomplete:next"))
      test.ok(command.perform("autocomplete:complete"))
      test.equal(ctx.doc.lines[2], "calcul\n")
      test.equal(
        common.fuzzy_match({ "calculateArea", "calcul" }, "calcu", false)[1],
        "calcul"
      )
    end
  )

  test.test(
    "retains an exact automatic match with metadata and accepts it without editing",
    function(ctx)
      global_area(ctx)
      local ac = slp.hints.autocomplete
      ac.add {
        name = "slp_test_words",
        items = { calculateArea = "normal", calculateAreas = "normal" },
      }
      ctx.doc:insert(1, 1, "\n")
      ctx.doc:set_selection(1, 1)
      core.root_view:on_text_input("calculateAre")
      core.root_view:on_text_input("a")
      local item = ac.map.slp.items[1]
      test.equal(item.text, "calculateArea")
      test.equal(item.info, "Function")
      test.contains(item.desc, "library file.lua")
      local before = ctx.doc:get_change_id()
      test.ok(command.perform("autocomplete:complete"))
      test.equal(ctx.doc:get_change_id(), before)
      test.not_ok(ac.is_open())
      run("complete")
      test.equal(ac.map_manually.slp.items[1].info, "Function")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(ctx.doc:get_change_id(), before)
    end
  )

  test.test(
    "keeps a bare literal distinct from a same-named field as typing continues",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "example.php"
      write(
        ctx.root .. PATHSEP .. "other.php",
        "<?php class Other { public $self; }\n"
      )
      write(path, "<?php\nclass Example { function demo() {\n    \n} }\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      await(
        function() return not workspace.scan and workspace.index.names.self end
      )
      local ac = slp.hints.autocomplete
      doc:set_selection(3, 5)
      for _, text in ipairs { "sel", "f" } do
        core.root_view:on_text_input(text)
        local found
        for _, item in ipairs(ac.map.slp.items) do
          if item.text == "self" then found = item end
        end
        test.ok(found)
        test.equal(found.info, "Literal")
        test.contains(found.desc, "Built-ins")
      end
    end
  )

  test.test(
    "an exact library name remains selectable alongside a longer local",
    function(ctx)
      ctx.doc:insert(1, 1, "local function demo(printer)\n  \nend\n")
      ctx.doc:set_selection(2, 3)
      await(function()
        local file = workspace.index.files[ctx.path]
        return file
          and file.buffer
          and file.tags[1]
          and file.tags[1].name == "demo"
      end)
      core.root_view:on_text_input("print")
      local names = {}
      for _, item in ipairs(slp.hints.autocomplete.map_manually.slp.items) do
        names[item.text] = item.info
      end
      test.equal(names.printer, "Parameter")
      test.equal(names.print, "Function")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(ctx.doc.lines[2], "  print\n")
    end
  )

  test.test(
    "shows scope icons for inferred groups and the reported kind for their immediate parent",
    function(ctx)
      local icons = require "plugins.slp.ui.icons"
      local panel = slp.outline
      local items = panel.items {
        {
          name = "show",
          kind = "method",
          scope = "ui::Viewer",
          scope_kind = "class",
          path = ctx.path,
          line = 1,
        },
      }
      local group, class = items[1], items[1].childs[1]
      local folder = icons.tree({ kind = "scope" })
      local class_icon = icons.tree({ kind = "class" })
      test.equal(panel.tree:get_item_icon(group), folder)
      test.equal(panel.tree:get_item_icon(class), class_icon)
      test.is_nil(panel.tree:get_item_icon({ name = "", label = "No symbols" }))
      test.is_nil(class.data)
    end
  )

  test.test(
    "manual completion leaves an existing identifier intact",
    function(ctx)
      local original = ctx.doc.lines[1]
      ctx.doc:set_selection(1, 27)
      run("complete")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(ctx.doc.lines[1], original)
      local _, col = ctx.doc:get_selection()
      test.equal(col, 35)
    end
  )

  test.test(
    "completes Lua file locals and jumps to the declaration without a function tag",
    function(ctx)
      local doc, ac = ctx.doc, slp.hints.autocomplete
      await(
        function()
          return workspace.index.files[ctx.path]
            and workspace.index.files[ctx.path].buffer
        end
      )
      local previous = workspace.index.files[ctx.path]
      doc:insert(1, 1, "local threads_pending = false\n\n")
      doc:set_selection(2, 1)
      core.root_view:on_text_input("threads_")
      local source = ac.map_manually.slp
      test.ok(source)
      local item = source.items[1]
      test.equal(item.text, "threads_pending")
      test.equal(item.info, "Local")
      test.contains(item.desc, "```lua\nlocal threads_pending = false\n```")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "threads_pending\n")
      run("show-symbol-info")
      test.contains(slp.hints.rows[2].text, "local threads_pending = false")
      run("goto-definition")
      local line, col = doc:get_selection()
      test.equal(line, 1)
      test.equal(col, 7)
      await(function() return workspace.index.files[ctx.path] ~= previous end)
      test.is_nil(workspace.index.names.threads_pending)
    end
  )

  test.test(
    "keeps file locals visible in functions and restores shadowed names after blocks",
    function(ctx)
      local scopes = require "plugins.slp.analysis.locals"
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [[local first, second = 1, 2
local quoted = "local fake = 2"
-- local ignored = 3
local function shadowExample(first)
  local inner = first
  if first then
    local second = 4
    print(second)
  end
  print(second)
end
print(first)
local later = 5
]]
      )
      await(function()
        local file = workspace.index.files[ctx.path]
        return file and file.tags[1] and file.tags[1].name == "shadowExample"
      end)
      local file = workspace.index.files[ctx.path]
      local inside = scopes.visible(file, doc, 8, 5)
      test.equal(inside.first.kind, "parameter")
      test.equal(inside.second.line, 7)
      test.equal(inside.inner.line, 5)
      test.equal(scopes.visible(file, doc, 10, 3).second.line, 1)
      local outside = scopes.visible(file, doc, 12, 1)
      test.equal(outside.first.line, 1)
      test.equal(outside.second.line, 1)
      test.is_nil(outside.inner)
      test.is_nil(outside.ignored)
      test.is_nil(outside.fake)
      test.is_nil(outside.later)
      doc:insert(1, 1, "-- ")
      test.is_nil(scopes.visible(file, doc, 12, 1).first)
    end
  )

  test.test(
    "tracks lexical blocks without replacing explicit JavaScript tags",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "blocks.js"
      write(
        path,
        [[const apiName = 42;
function own(input) {
  let value = input;
  {
    let value = 1;
    use(value);
  }
  return value;
}
use(apiName);
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      await(
        function()
          return not workspace.scan
            and workspace.index.files[path]
            and workspace.index.files[path].buffer
        end
      )
      local file = workspace.index.files[path]
      local scopes = require "plugins.slp.analysis.locals"
      test.equal(scopes.visible(file, doc, 6, 5).value.line, 5)
      test.equal(scopes.visible(file, doc, 8, 3).value.line, 3)
      local outside = scopes.visible(file, doc, 10, 1)
      test.is_nil(outside.value)
      test.is_nil(outside.input)
      test.is_nil(outside.apiName)
      test.equal(
        workspace.index:complete("apiN", path).apiName.tag.kind,
        "constant"
      )
    end
  )

  test.test(
    "restores enclosing parameters after a nested function closes",
    function(ctx)
      local scopes = require "plugins.slp.analysis.locals"
      for ext, body in pairs {
        lua = [[local function outer(outerArg)
  local captured = outerArg
  local function inner(innerArg)
    return captured
  end
  return outerArg
end
]],
        py = [[def outer(outerArg):
    captured = outerArg
    def inner(innerArg):
        return captured

    return outerArg
]],
      } do
        local path = ctx.root .. PATHSEP .. "nested." .. ext
        write(path, body)
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        await(
          function()
            return not workspace.scan
              and workspace.index.files[path]
              and workspace.index.files[path].buffer
          end
        )
        local file = workspace.index.files[path]
        local nested = scopes.visible(file, doc, 4, 5)
        test.ok(nested.outerArg and nested.innerArg and nested.captured, ext)
        local outer = scopes.visible(file, doc, 6, 5)
        test.ok(outer.outerArg and outer.captured, ext)
        test.is_nil(outer.innerArg, ext)
      end
    end
  )

  test.test(
    "keeps C++ blocks and inherited members in their original namespace",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "render.cpp"
      write(
        path,
        [[namespace client {
struct Base { void display(); };
struct Panel : Base { void view(); };
}
namespace server {
struct Base { void listen(); };
struct Panel : Base { void save(); };
}
void render(client::Panel arg) {
  int n = 0;
  {
    int inner = n;
    client::Panel *panel = &arg;
    panel->display();
  }
  n++;
}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      await(
        function()
          return not workspace.scan
            and workspace.index.files[path]
            and workspace.index.files[path].buffer
        end
      )
      local scopes, file =
        require "plugins.slp.analysis.locals", workspace.index.files[path]
      local inside = scopes.visible(file, doc, 14, 12)
      test.ok(inside.inner and inside.panel and inside.n and inside.arg)
      local outside = scopes.visible(file, doc, 16, 3)
      test.ok(outside.n and outside.arg)
      test.is_nil(outside.inner)
      test.is_nil(outside.panel)
      doc:set_selection(14, 12)
      run("complete")
      local names = {}
      for _, item in ipairs(slp.hints.autocomplete.map_manually.slp.items) do
        names[item.text] = true
      end
      test.ok(names.display and names.view)
      test.is_nil(names.save)
      test.is_nil(names.listen)
      slp.hints.autocomplete.close()
      doc:set_selection(14, 16)
      run("goto-definition")
      test.equal(doc:get_selection(), 2)
      run("go-back")
      doc:set_selection(14, 7)
      run("goto-type-definition")
      test.equal(doc:get_selection(), 3)
    end
  )

  -- Import navigation fixtures use the same spelling for a local and a path.
  for _, example in ipairs {
    { "lua", "init.lua", 'local core = require "core" -- core' },
    { "js", "index.js", "const core = require('core'); // core" },
    { "ts", "index.ts", 'import core from "core"; // core' },
    { "py", "__init__.py", "import core as alias  # core" },
  } do
    local extension, entry, line = table.unpack(example)
    test.test("jumps from the module path to " .. entry, function(ctx)
      local dir = ctx.root .. PATHSEP .. "core"
      assert(system.mkdir(dir))
      local module = dir .. PATHSEP .. entry
      local source = dir .. PATHSEP .. "example." .. extension
      local nested = dir .. PATHSEP .. "commands"
      local duplicate = nested .. PATHSEP .. "core." .. extension
      assert(system.mkdir(nested))
      write(duplicate, "\n")
      write(module, "\n")
      write(source, line .. "\n")
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      await(function()
        local file = workspace.index.files[source]
        return not workspace.scan
          and workspace.index.files[module]
          and workspace.index.files[duplicate]
          and file
          and file.buffer
          and file.imports[1]
      end)

      local caret = assert(line:find("[\"']core[\"']") or line:find(" core "))
        + 2
      doc:set_selection(1, caret)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, module)
      run("go-back")
      test.equal(core.active_view.doc, doc)
      local _, column = doc:get_selection()
      test.equal(column, caret)

      doc:set_selection(1, #line)
      run("goto-definition")
      test.equal(core.active_view.doc, doc)
      if extension == "lua" then
        doc:set_selection(1, 8)
        run("goto-definition")
        test.equal(core.active_view.doc, doc)
        local _, local_col = doc:get_selection()
        test.equal(local_col, 7)
      end
    end)
  end

  test.test(
    "uses the imported module for completion, signatures and navigation",
    function(ctx)
      local dir = ctx.root .. PATHSEP .. "tools"
      assert(system.mkdir(dir))
      local library = dir .. PATHSEP .. "math_utils.lua"
      write(
        library,
        "local M = {}\nfunction M.square(value) return value * value end\nreturn M\n"
      )
      write(
        ctx.other,
        "function M.square(unrelated) end\nfunction M.squander() end\n"
      )
      local doc = ctx.doc
      doc:insert(1, 1, 'local calc = require "tools.math_utils"\n\n')
      doc:set_selection(2, 1)
      workspace:rebuild()
      await(
        function() return not workspace.scan and workspace.index.files[library] end
      )
      core.root_view:on_text_input("calc.")
      local items = slp.hints.autocomplete.map_manually.slp.items
      test.equal(#items, 1)
      test.equal(items[1].text, "square")
      test.contains(items[1].desc, "math_utils.lua")
      test.ok(command.perform("autocomplete:complete"))
      core.root_view:on_text_input("(")
      test.contains(slp.hints.rows[1].text, "square(value)")
      doc:set_selection(2, 7)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, library)
      test.equal(core.active_view.doc:get_selection(), 2)
      run("go-back")
      doc:remove(1, 1, 2, 1)
      doc:insert(1, 1, 'local calc = require "library file"\n')
      doc:set_selection(2, 6)
      run("complete")
      local names = {}
      for _, item in ipairs(slp.hints.autocomplete.map_manually.slp.items) do
        names[item.text] = true
      end
      test.ok(names.squander)
    end
  )

  test.test(
    "ignores imports in comments, shadowed bindings and closed blocks",
    function(ctx)
      local Context = require "plugins.slp.analysis.context"
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [=[--[[
local commented = require "library file"
]]
do
  local tools = require "library file"
  do
    local tools = {}
    tools.run()
  end
  tools.run()
end
tools.run()
]=]
      )
      ---Query the binding at the fixture's reference column.
      ---@param line integer
      local function at(line) return Context.at(workspace.index, doc, line, 4) end
      test.is_nil(at(8).imports.tools)
      test.ok(at(10).imports.tools.paths[ctx.other])
      local outside = at(12)
      test.is_nil(outside.imports.tools)
      test.is_nil(outside.imports.commented)
      test.is_nil(outside.preferred[ctx.other])
    end
  )

  test.test(
    "resolves constructor aliases and inherited members across imports",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "view.py"
      local lib = ctx.root .. PATHSEP .. "widgets.py"
      write(
        lib,
        [[class Base:
    def display(self, title): pass
class Viewer(Base):
    pass
]]
      )
      write(
        ctx.root .. PATHSEP .. "elsewhere.py",
        [[class Viewer:
    def discard(self): pass
    def display(self, wrong): pass
]]
      )
      write(
        path,
        [[from widgets import Viewer as Screen
def render():
    panel = Screen()
    copy = panel
    copy.
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      await(
        function()
          return not workspace.scan
            and workspace.index.files[path]
            and workspace.index.files[path].locals
        end
      )
      doc:set_selection(5, #doc.lines[5])
      run("complete")
      local source = slp.hints.autocomplete.map_manually.slp
      test.equal(#source.items, 1)
      test.equal(source.items[1].text, "display")
      test.ok(command.perform("autocomplete:complete"))
      run("show-symbol-info")
      test.contains(slp.hints.rows[1].text, "display(title)")
      core.root_view:on_text_input("(")
      test.equal(slp.hints.rows[1].parameter, "title")
      doc:set_selection(5, #doc.lines[5] - 1)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, lib)
      test.equal(core.active_view.doc:get_selection(), 2)
      run("go-back")
      doc:set_selection(4, 7)
      run("goto-type-definition")
      test.equal(core.active_view.doc.abs_filename, lib)
      test.equal(core.active_view.doc:get_selection(), 3)
    end
  )

  test.test(
    "ranks imported names before unrelated shorter completions in the popup",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "app.js"
      local lib = ctx.root .. PATHSEP .. "geometry.js"
      write(
        lib,
        "export function measureLength(value) { return value.length; }\n"
      )
      write(
        ctx.root .. PATHSEP .. "other.js",
        "function measure() {}\nfunction measureLength(other) {}\n"
      )
      write(
        path,
        "import { measureLength, measureLength as lengthOf } from './geometry.js';\n\n\n"
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      await(
        function() return not workspace.scan and workspace.index.files[lib] end
      )
      doc:set_selection(2, 1)
      config.plugins.autocomplete.max_suggestions = 1
      core.root_view:on_text_input("measu")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "measureLength\n")
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, lib)
      run("go-back")
      doc:set_selection(3, 1)
      core.root_view:on_text_input("lengthO")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], "lengthOf\n")
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, lib)
    end
  )

  test.test(
    "follows renamed default exports through constructors and implementations",
    function(ctx)
      local path, lib =
        ctx.root .. PATHSEP .. "main.js", ctx.root .. PATHSEP .. "viewer.js"
      write(
        lib,
        [[export default class Viewer {
  display(title) {}
}
export class Preview extends Viewer {}
]]
      )
      write(
        ctx.root .. PATHSEP .. "other.js",
        "class Viewer { discard() {} }\n"
      )
      write(
        path,
        [[import Screen from './viewer';
const panel = new Screen();
panel.display();
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      await(
        function() return not workspace.scan and workspace.index.files[lib] end
      )
      doc:set_selection(3, 7)
      run("complete")
      local source = slp.hints.autocomplete.map_manually.slp
      test.equal(#source.items, 1)
      test.equal(source.items[1].text, "display")
      slp.hints.autocomplete.close()
      doc:set_selection(2, 21)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, lib)
      test.equal(core.active_view.doc:get_selection(), 1)
      run("go-back")
      run("goto-implementation")
      test.equal(core.active_view.doc.abs_filename, lib)
      test.equal(core.active_view.doc:get_selection(), 4)
    end
  )

  test.test(
    "follows imported parameter, local and return types in PHP and TypeScript",
    function(ctx)
      local dir = ctx.root .. PATHSEP .. "Data"
      assert(system.mkdir(dir))
      for ext, body in pairs {
        ts = [[import { Page as Screen } from "./Data/Page";
function create(): Screen { return new Screen(); }
function render(arg: Screen) {
    const widget = new Screen();
    arg.display();
    widget.display();
    create().display();
}
]],
        php = [[<?php
use Data\Page as Screen;
function create(): Screen { return new Screen(); }
function render(Screen $arg) {
    $widget = new Screen();
    $arg->display();
    $widget->display();
    create()->display();
}
]],
      } do
        local path = ctx.root .. PATHSEP .. "render." .. ext
        local lib = dir .. PATHSEP .. "Page." .. ext
        local declaration = ext == "php"
            and "class Page { public function display() {} }"
          or "export class Page { display() {} }"
        write(path, body)
        write(
          lib,
          (ext == "php" and "<?php namespace Data;\n" or "")
            .. declaration
            .. "\n"
        )
        write(
          ctx.root .. PATHSEP .. "Other." .. ext,
          (ext == "php" and "<?php namespace Other;\n" or "")
            .. declaration
            .. "\n"
        )
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        workspace:rebuild()
        await(
          function()
            return not workspace.scan
              and workspace.index.files[path]
              and workspace.index.files[path].locals
          end
        )
        test.is_nil(workspace.index.names.widget)
        for n, line in ipairs(doc.lines) do
          local pos = line:find("display", 1, true)
          if pos then
            doc:set_selection(n, pos)
            run("goto-definition")
            test.equal(
              core.active_view.doc and core.active_view.doc.abs_filename,
              lib,
              ext .. " " .. line
            )
            run("go-back")
          end
        end
      end
    end
  )

  test.test(
    "completes PHP parameters and locals only within the declaring function",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "local.php"
      write(
        path,
        [[<?php
function oldTask($unused) {
    $otherValue = 12;
}
function currentTask(string $inputValue) {
    $localValue = 42;
    // closing braces here } are comments
    $loc
    $laterValue = 2;
}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      await(
        function()
          return not workspace.scan
            and workspace.index.files[path]
            and workspace.index.files[path].buffer
        end
      )
      local file = workspace.index.files[path]
      local visible =
        require("plugins.slp.analysis.locals").visible(file, doc, 8, 9)
      test.ok(visible.localValue)
      test.ok(visible.inputValue)
      test.is_nil(visible.otherValue)
      test.is_nil(visible.laterValue)
      test.is_nil(workspace.index.names.localValue)
      doc:set_selection(8, 9)
      run("complete")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[8], "    $localValue\n")
      run("goto-definition")
      local line = doc:get_selection()
      test.equal(line, 6)
    end
  )

  test.test(
    "downloads only selected tags, refreshes them and reuses them offline",
    function(ctx)
      local libraries = workspace.libraries
      local offer = core.status_view:get_item("slp:library")
      ---Check that catalog loading and tag downloads have both finished.
      local function ready()
        local db = libraries:get(ctx.doc)
        return db and not libraries.busy.Lua and not db.loading
      end
      await(ready)
      test.not_ok(offer:predicate())
      local symbol = "firstLibraryMethod"
      local requests = {}
      ---@param url string
      ---@param options table
      http.get = function(url, _, options)
        requests[#requests + 1] = url
        if url == "https://devdocs.io/docs.json" then
          options.on_chunk('[{"name":"Lua","slug":"lua~5.4","version":"5.4"}]')
        elseif url == "https://wiki.geany.org/tags/start" then
          options.on_chunk('<a href="/_media/tags/example.lua.tags">')
        else
          options.on_chunk('{"entries":[{"name":"table.' .. symbol .. '()"}]}')
        end
        options.on_done(true, nil, nil, { status = 200 })
      end
      run("update-language-tags")
      test.equal(#requests, 0)
      run("get-tags")
      test.ok(core.command_view:is_open())
      test.equal(#requests, 2)
      core.command_view:exit()
      test.equal(#requests, 2)
      run("get-tags")
      test.equal(#requests, 4)
      core.command_view:update_suggestions("Lua 5.4")
      core.command_view:submit()
      await(ready)
      test.equal(requests[5], "https://documents.devdocs.io/lua~5.4/index.json")
      test.not_ok(offer:predicate())
      test.ok(libraries:get(ctx.doc).index.names.firstLibraryMethod)
      test.is_nil(workspace.index.names.firstLibraryMethod)
      local filename = libraries:directory("Lua") .. PATHSEP .. "lua~5.4.tags"
      test.ok(system.get_file_info(filename))
      symbol = "secondLibraryMethod"
      run("update-language-tags")
      await(ready)
      test.is_nil(libraries:get(ctx.doc).index.names.firstLibraryMethod)
      test.ok(libraries:get(ctx.doc).index.names.secondLibraryMethod)
      test.equal(#requests, 7)
      symbol = "invalid name with spaces"
      run("update-language-tags")
      await(ready)
      ---Fail if an invalid name reaches the download step.
      http.get = function() error("Unexpected network access") end
      workspace:rebuild()
      await(ready)
      test.ok(libraries:get(ctx.doc).index.names.secondLibraryMethod)
      ctx.doc:set_selection(1, 1)
      core.root_view:on_text_input("table.secondLibrary")
      run("complete")
      test.ok(command.perform("autocomplete:complete"))
      test.match(ctx.doc.lines[1], "^table%.secondLibraryMethod")
      run("remove-library")
      core.command_view:submit()
      test.is_nil(system.get_file_info(filename))
      test.not_ok(offer:predicate())
    end
  )

  test.test(
    "offers standard headers only inside includes and completes typed library members",
    function(ctx)
      local lib = ctx.root .. PATHSEP .. "cpp.tags"
      write(
        lib,
        'push_back\t/unknown\t1;"\tkind:method\tclass:std::vector\tsignature:(const T &item)\n'
      )
      workspace.options.libraries["C++"] = { lib }
      local source = ctx.root .. PATHSEP .. "example.cpp"
      write(
        source,
        "#include <iostre>\nvoid draw() { std::vector<int> values;\nvalues.push_b\n}\n"
      )
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      await(function()
        local db = workspace.libraries:get(doc)
        local file = workspace.index.files[source]
        return db and db.index.names.push_back and file and file.locals
      end)
      test.is_nil(workspace.libraries:get(doc).index.names.iostream)
      doc:set_selection(1, #doc.lines[1] - 1)
      run("complete")
      test.equal(
        slp.hints.autocomplete.map_manually.slp.items[1].info,
        "Header"
      )
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "#include <iostream>\n")
      run("complete")
      test.equal(
        slp.hints.autocomplete.map_manually.slp.items[1].text,
        "iostream"
      )
      slp.hints.autocomplete.close()
      doc:set_selection(3, #doc.lines[3])
      run("complete")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], "values.push_back\n")
      run("complete")
      test.equal(
        slp.hints.autocomplete.map_manually.slp.items[1].text,
        "push_back"
      )
      slp.hints.autocomplete.close()
      core.root_view:on_text_input("(")
      test.ok(slp.hints.floating_visible)
      test.contains(
        slp.hints.rows[1].text,
        "std::vector::push_back(const T &item)"
      )
    end
  )

  test.test(
    "chooses optional Geany tags when the other catalog is unavailable",
    function(ctx)
      local libraries = workspace.libraries
      local downloads = 0
      ---@param url string
      ---@param options table
      http.get = function(url, _, options)
        if url == "https://devdocs.io/docs.json" then
          test.equal(downloads, 0)
          return options.on_done(false, "offline")
        elseif url == "https://wiki.geany.org/tags/start" then
          options.on_chunk(
            '<a href="/_media/tags/example.lua.tags"><a href="/_media/tags/unrelated.php.tags">'
          )
        else
          test.equal(url, "https://wiki.geany.org/_media/tags/example.lua.tags")
          downloads = downloads + 1
          options.on_chunk("# format=pipe\nextraExample|number|(value)\n")
        end
        options.on_done(true, nil, nil, { status = 200 })
      end
      run("get-tags")
      test.equal(downloads, 0)
      test.equal(#core.command_view.suggestions, 1)
      test.contains(core.command_view.suggestions[1].text, "example.lua.tags")
      core.command_view:submit()
      ---Check for an idle library before testing the picker.
      local function ready()
        local db = libraries:get(ctx.doc)
        return db and not libraries.busy.Lua and not db.loading
      end
      await(ready)
      test.ok(libraries:get(ctx.doc).index.names.extraExample)
      run("update-language-tags")
      await(ready)
      test.equal(downloads, 2)
    end
  )

  test.test(
    "pins a version chosen in the picker and converts a large response in a worker",
    function(ctx)
      local libraries = workspace.libraries
      local downloads = {}
      ---@param url string
      ---@param options table
      http.get = function(url, _, options)
        if url == "https://devdocs.io/docs.json" then
          options.on_chunk(
            '[{"name":"Lua","slug":"lua~5.5","version":"5.5"},'
              .. '{"name":"Lua","slug":"lua~5.2","version":"5.2"}]'
          )
        elseif url == "https://wiki.geany.org/tags/start" then
          options.on_chunk("")
        else
          downloads[#downloads + 1] = url
          options.on_chunk('{"entries":[{"name":"package.pinnedExample()"}],')
          options.on_chunk('"padding":"' .. ("a"):rep(270000) .. '"}')
        end
        options.on_done(true, nil, nil, { status = 200 })
      end
      ---Wait for asynchronous library operations to finish.
      local function ready()
        local db = libraries:get(ctx.doc)
        return db and not libraries.busy.Lua and not db.loading
      end
      await(ready)
      run("get-tags")
      core.command_view:update_suggestions("Lua 5.2")
      core.command_view:submit()
      await(ready)
      test.ok(libraries:get(ctx.doc).installed["lua~5.2"])
      test.ok(libraries:get(ctx.doc).index.names.pinnedExample)
      run("update-language-tags")
      await(ready)
      test.equal(#downloads, 2)
      test.equal(
        downloads[1],
        "https://documents.devdocs.io/lua~5.2/index.json"
      )
      test.equal(downloads[2], downloads[1])
    end
  )

  test.test(
    "opens a header using the complete include path recorded by the scanner",
    function(ctx)
      local dir = ctx.root .. PATHSEP .. "include"
      assert(system.mkdir(dir))
      local header = dir .. PATHSEP .. "math.h"
      local source = ctx.root .. PATHSEP .. "app.c"
      write(header, "/* empty header */\n")
      write(source, '#include "include/math.h"\n')
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      doc:set_selection(1, 20)
      workspace:rebuild()
      await(function() return not workspace.scan and workspace.language end)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, header)
      run("go-back")
      test.equal(core.active_view.doc.abs_filename, source)
    end
  )

  test.test(
    "replacing a large workspace query cancels its old results",
    function(ctx)
      local index = workspace.index
      local tags = {}
      for i = 1, 16000 do
        tags[i] = {
          path = ctx.path,
          name = "tempName" .. i,
          kind = "function",
          line = i,
        }
      end
      index:replace(ctx.path, { tags = tags, references = {}, languages = {} })
      run("find-workspace-symbol")
      local prompt = core.command_view
      prompt:update_suggestions("tempName")
      prompt:update_suggestions("calculateArea")
      await(function() return #prompt.suggestions > 0 end)
      test.equal(#prompt.suggestions, 1)
      test.equal(prompt.suggestions[1].tag.name, "calculateArea")
    end
  )

  test.test(
    "filters the workspace picker and opens the symbol tree from a result",
    function(ctx)
      run("find-workspace-symbol")
      local prompt = core.command_view
      prompt:update_suggestions("calculateArea")
      test.equal(prompt.suggestions[1].tag.path, ctx.other)
      prompt:submit()
      run("focus-symbols-tree")
      local panel = slp.outline
      test.ok(panel:is_visible())
      test.equal(panel.tree.items[1].name, "Tools")
      test.equal(panel.tree.items[1].childs[1].data.name, "calculateArea")
      test.ok(command.perform("slp-tree:cycle-focus"))
      test.ok(core.active_view == panel.filter.textview)
      test.ok(command.perform("slp-tree:unfocus"))
      test.equal(core.active_view.doc.abs_filename, ctx.other)
    end
  )

  local Database = require "plugins.slp.index.database"

  ---Count stored records independently of the live overlay.
  ---@param ctx table
  ---@param language string
  local function records(ctx, language)
    local conn =
      assert(Database.connect(ctx.root, false, nil, workspace.libraries.root))
    local files = {}
    for row in
      assert(
        conn:query("SELECT id,path FROM files WHERE language=?", { language })
      )
    do
      local path = ctx.root .. PATHSEP .. row.path:gsub("/", PATHSEP)
      local file = workspace.sessions[language].disk[path]
      test.equal(file.id, row.id)
      files[row.path] = file
    end
    conn:close()
    return files
  end

  test.test(
    "reads tiny and empty files when the editor permits multi-gigabyte files",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "empty.css"
      local other = ctx.root .. PATHSEP .. "theme.css"
      write(path, "")
      -- Put the second declaration past a chunk boundary.
      write(
        other,
        ".example { color: blue }\n"
          .. string.rep("/* gap */\n", 6600)
          .. ".second {}\n"
      )
      local doc = core.open_doc(path)
      local limit = config.file_size_limit
      config.file_size_limit = 4000
      local ok, err = pcall(function()
        core.root_view:open_doc(doc)
        await(
          function() return not workspace.scan and workspace.language == "CSS" end
        )
        local stats = workspace:stats()
        test.equal(stats.failed, 0)
        test.equal(stats.files, 2)
        test.ok(workspace.index.names.example)
        test.ok(workspace.index.names.second)
        test.ok(records(ctx, "CSS")["empty.css"])
      end)
      config.file_size_limit = limit
      if not ok then error(err) end
    end
  )

  test.test(
    "reports loading a saved index separately from parsing a changed file",
    function(ctx)
      ---Rebuild and wait for the worker to publish its results.
      local function scan()
        workspace:rebuild()
        workspace:step()
        local job = workspace.worker
        local channel, phases = job.out, {}
        -- Observe the worker events directly. Small projects can finish
        -- several phases between consecutive editor frames.
        job.out = {
          first = function()
            local message = channel:first()
            if message and message.phase then
              phases[message.phase] = message
            end
            return message
          end,
          pop = function() channel:pop() end,
        }
        await(function() return not workspace.scan end)
        test.equal(workspace:phase(), "Ready")
        test.ok(phases["Loading index"])
        return phases, workspace:stats()
      end
      local phases, first = scan()
      test.not_ok(phases["Parsing files"])
      test.not_ok(phases["Saving index"])
      test.equal(first.cached, first.files)
      write(ctx.other, "function changedSource() end\n")
      local updated, second = scan()
      test.ok(updated["Parsing files"])
      test.equal(updated["Parsing files"].processed, 0)
      test.equal(updated["Parsing files"].total, 1)
      test.ok(updated["Saving index"])
      test.equal(second.cached, second.files - 1)
      test.ok(workspace.index.names.changedSource)
    end
  )

  test.test(
    "waits for a cold region scan before rebuilding the requested language",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "cold.html"
      write(path, "<script>\nfunction target() {}\n</script>\n")
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      doc:set_selection(2, 10)
      -- End the first query before the caret without relying on CPU speed.
      local map = workspace:regions(doc, "HTML")
      ---Simulate a cold region lookup for one request.
      function map:at()
        self.at = nil
        return self.base
      end
      run("rebuild-index")
      local item = core.status_view:get_item("slp:index")
      test.contains(item:get_item()[2], "Detecting language")
      doc:set_selection(1, 1)
      core.root_view:open_doc(ctx.doc)
      workspace:step()
      test.equal(workspace.rebuilding.language, "JavaScript")
      await(function() return not workspace.rebuilding end)
      test.ok(workspace.sessions.JavaScript.disk[path])

      core.set_active_view(view)
      doc:set_selection(2, 10)
      workspace.maps[doc] = nil
      map = workspace:regions(doc, "HTML")
      ---Hold the query open until an edit cancels it.
      function map:at() return self.base end
      run("rebuild-index")
      test.ok(workspace.rebuild_request)
      doc:insert(1, 1, " ")
      workspace:step()
      test.is_nil(workspace.rebuild_request)
      test.is_nil(workspace.rebuilding)
      doc:undo()
    end
  )

  test.test(
    "keeps a requested rebuild visible across language switches",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "theme.css"
      write(path, ".banner { color: blue; }\n")
      local css = core.open_doc(path)
      core.root_view:open_doc(css)
      await(
        function() return workspace.language == "CSS" and not workspace.scan end
      )
      local saved = records(ctx, "CSS")["theme.css"].id
      core.root_view:open_doc(ctx.doc)
      run("rebuild-index")
      -- Change tabs before the worker starts. The command still targets Lua.
      core.root_view:open_doc(css)
      workspace:step()
      test.equal(workspace.language, "CSS")
      test.equal(workspace.worker.language, "Lua")
      local item = core.status_view:get_item("slp:index")
      test.contains(item:get_item()[2], "Rebuilding Lua")
      run("status")
      test.contains(core.log_items[#core.log_items].text, "Rebuilding Lua")
      local conn =
        assert(Database.connect(ctx.root, false, nil, workspace.libraries.root))
      test.equal(
        conn:query_single(
          "SELECT id FROM files WHERE language='CSS' AND path='theme.css'"
        ),
        saved
      )
      conn:close()
      await(
        function() return not workspace.rebuilding and not workspace.scan end
      )
      test.ok(workspace.sessions.Lua.disk[ctx.other])
      test.ok(workspace.index.files[path])
      test.not_ok(item:predicate())
    end
  )

  test.test(
    "reports a failed rebuild without replacing the project database",
    function(ctx)
      -- Simulate an incompatible development database in this disposable project.
      local conn =
        assert(Database.connect(ctx.root, true, nil, workspace.libraries.root))
      assert(conn:exec("ALTER TABLE symbols DROP COLUMN extra"))
      conn:close()
      write(ctx.other, "---@class ui.metadata\n---@field family string\n")
      run("rebuild-index")
      local start = system.get_time()
      while workspace.rebuilding do
        test.ok(system.get_time() - start < 5, "rebuild did not finish")
        coroutine.yield(0.02)
      end
      test.contains(workspace.error, "extra")
      local item = core.status_view:get_item("slp:index")
      test.ok(item:predicate())
      test.contains(item:get_item()[2], "error")
      local warning = core.log_items[#core.log_items]
      test.equal(warning.level, "WARN")
      test.contains(warning.text, "Lua rebuild failed")
      test.contains(warning.text, "extra")
      test.contains(warning.text, ctx.root)
      conn =
        assert(Database.connect(ctx.root, false, nil, workspace.libraries.root))
      test.equal(
        conn:query_single(
          "SELECT count(*) FROM symbols WHERE name='calculateArea'"
        ),
        1
      )
      conn:close()
    end
  )

  test.test(
    "indexes on demand and resolves imported return and base aliases again after reopening",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "main.ts"
      local api = ctx.root .. PATHSEP .. "factory.ts"
      local base = ctx.root .. PATHSEP .. "base.ts"
      write(
        path,
        [[import * as factory from "./factory";
factory.make().display();
]]
      )
      write(
        api,
        [[import { Window as Screen } from "./window";
export function make(): Screen { return new Screen(); }
]]
      )
      write(
        ctx.root .. PATHSEP .. "window.ts",
        [[import { View as Parent } from "./base";
export class Window extends Parent {
  private dispose() {}
  render() {}
}
]]
      )
      write(
        base,
        [[export class View {
  display(title: string) {}
  private cleanup() {}
}
]]
      )
      write(
        ctx.root .. PATHSEP .. "other.ts",
        [[class Window { wrong() {} }
class View { display(count: number) {} other() {} }
]]
      )
      test.ok(
        system.get_file_info(
          Database.path(ctx.root, false, workspace.libraries.root)
        )
      )
      test.is_nil(next(records(ctx, "TypeScript")))
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      for pass = 1, 2 do
        if pass == 2 then workspace:rebuild() end
        await(
          function()
            return not workspace.scan
              and workspace.language == "TypeScript"
              and workspace.index.files[api]
          end
        )
        test.equal(workspace:stats().cached, pass == 1 and 0 or 5)
        local rows = records(ctx, "TypeScript")
        test.equal(rows["factory.ts"].tags[1].typeref, "Screen")
        test.equal(rows["factory.ts"].imports[1].name, "Window")
        test.equal(rows["factory.ts"].imports[1].alias, "Screen")
        test.equal(rows["base.ts"].tags[2].parameters[1].typeref, "string")
        test.equal(rows["base.ts"].locals[1].name, "title")
        test.equal(rows["window.ts"].tags[1].inherits, "Parent")
        test.equal(rows["main.ts"].references[1].receiver, "factory")
        doc:set_selection(2, 16)
        run("complete")
        local names = {}
        for _, item in ipairs(slp.hints.autocomplete.map_manually.slp.items) do
          names[item.text] = true
        end
        test.ok(names.display and names.render)
        test.is_nil(names.dispose)
        test.is_nil(names.cleanup)
        test.is_nil(names.wrong)
        test.is_nil(names.other)
        slp.hints.autocomplete.close()
        doc:set_selection(2, 19)
        run("goto-definition")
        test.equal(core.active_view.doc.abs_filename, base)
        test.equal(core.active_view.doc:get_selection(), 2)
        run("go-back")
      end
    end
  )

  test.test(
    "refreshes changed rows, drops stale paths and never executes source",
    function(ctx)
      local other = ctx.root .. PATHSEP .. "café file.lua"
      write(
        other,
        '\239\187\191error("must not run")\r\nfunction cold() end\r\n'
      )
      ---Rebuild and wait for the new workspace state.
      local function reload()
        workspace:rebuild()
        await(
          function()
            return workspace.language == "Lua"
              and not workspace.scan
              and workspace.index.files[other]
          end
        )
      end
      reload()
      test.equal(records(ctx, "Lua")["café file.lua"].tags[1].line, 2)
      test.ok(workspace.index.names.cold)
      test.equal(records(ctx, "Lua")["café file.lua"].tags[1].name, "cold")
      write(other, "function replacedSymbol() end\n")
      assert(os.remove(ctx.other))
      reload()
      test.ok(workspace.index.names.replacedSymbol)
      test.is_nil(workspace.index.names.cold)
      test.is_nil(workspace.index.names.calculateArea)
      test.is_nil(records(ctx, "Lua")["library file.lua"])
      test.is_nil(workspace:stats().cache_error)
    end
  )

  test.test(
    "confirms deletion, waits for the worker and leaves other projects and user files intact",
    function(ctx)
      local cache = workspace.libraries.root
      local path = assert(Database.path(ctx.root, false, cache))
      local interface = assert(Database.interface_path(cache, "bundled"))
      test.ok(system.get_file_info(path))
      test.ok(system.get_file_info(interface))
      test.is_nil(system.get_file_info(ctx.root .. PATHSEP .. ".pragtical"))
      local other = ctx.root .. PATHSEP .. "closed"
      local other_path = Database.path(other, false, cache)
      local writer = assert(Database.open(other, "Lua", 1, nil, cache))
      writer:close()
      local keep = common.dirname(path) .. PATHSEP .. "notes.db"
      write(keep, "unrelated")
      local tags = cache .. PATHSEP .. "sample.tags"
      write(tags, "download")
      run("status")
      test.contains(core.log_items[#core.log_items].text, path)
      run("delete-current-project-symbol-database")
      test.ok(core.nag_view.visible)
      test.contains(core.nag_view.message, ctx.root)
      test.ok(command.perform("dialog:select-no"))
      test.ok(system.get_file_info(path))
      test.is_nil(workspace.deletion)

      run("rebuild-index")
      workspace:step()
      test.ok(workspace.worker)
      run("delete-current-project-symbol-database")
      core.nag_view:change_hovered(1)
      test.ok(command.perform("dialog:select"))
      await(
        function()
          return not workspace.deletion
            and not workspace.scan
            and workspace.open[ctx.doc]
        end
      )
      test.is_nil(system.get_file_info(path))
      test.is_nil(system.get_file_info(path .. "-wal"))
      test.is_nil(system.get_file_info(path .. "-shm"))
      test.ok(system.get_file_info(other_path))
      test.ok(system.get_file_info(interface))
      test.is_nil(workspace.index.names.calculateArea)
      run("rebuild-index")
      await(
        function()
          return not workspace.scan and workspace.index.names.calculateArea
        end
      )
      test.ok(system.get_file_info(path))

      run("delete-all-symbol-databases")
      test.ok(core.nag_view.visible)
      test.ok(command.perform("dialog:select-no"))
      test.ok(system.get_file_info(path))
      test.ok(system.get_file_info(other_path))
      run("delete-all-symbol-databases")
      core.nag_view:change_hovered(1)
      test.ok(command.perform("dialog:select"))
      await(
        function() return not workspace.deletion and workspace.open[ctx.doc] end
      )
      test.is_nil(system.get_file_info(path))
      test.is_nil(system.get_file_info(other_path))
      test.is_nil(system.get_file_info(interface))
      test.equal(read(keep), "unrelated")
      test.equal(read(tags), "download")
      test.ok(system.get_file_info(ctx.other))
      run("rebuild-index")
      await(
        function()
          return not workspace.scan and workspace.index.names.calculateArea
        end
      )
      test.ok(system.get_file_info(interface))
    end
  )

  test.test(
    "uses temporary SQLite storage when the profile database path is blocked",
    function(ctx)
      local root = ctx.root .. PATHSEP .. "blocked"
      assert(system.mkdir(root))
      local block = Database.path(root, false, workspace.libraries.root)
      write(block, "unrelated file")
      local path = root .. PATHSEP .. "temp.lua"
      write(path, "function fromTemporaryIndex() end\n")
      local project = core.add_project(root)
      workspace:rebuild()
      await(
        function()
          return not workspace.scan and workspace.index.names.fromTemporaryIndex
        end
      )
      test.ok(workspace:stats().cache_error)
      local session = workspace.sessions.Lua
      local temp = session.scratch[#core.projects]
      test.ok(system.get_file_info(temp))
      test.equal(read(block), "unrelated file")
      core.remove_project(project)
      workspace:rebuild()
      test.is_nil(system.get_file_info(temp))
    end
  )

  test.test(
    "keeps overlays in memory and publishes a saved file while retaining its neighbors",
    function(ctx)
      ---Check the persisted declaration after a save.
      ---@param name string
      local function saved(name)
        local conn = assert(
          Database.connect(ctx.root, false, nil, workspace.libraries.root)
        )
        local count = assert(
          conn:query_single(
            "SELECT count(*) FROM symbols WHERE name=?",
            { name }
          )
        )
        conn:close()
        return count
      end
      ctx.doc:insert(1, 1, "function bufferOnly() end\n")
      await(function() return workspace.index.names.bufferOnly end)
      test.equal(saved("bufferOnly"), 0)
      run("rebuild-index")
      await(
        function()
          return workspace.index.names.bufferOnly and not workspace.scan
        end
      )
      test.equal(saved("bufferOnly"), 0)
      local neighbor = records(ctx, "Lua")["library file.lua"].id
      ctx.doc:save()
      await(
        function() return not workspace.scan and saved("bufferOnly") == 1 end
      )
      test.equal(
        records(ctx, "Lua")["library file.lua"].tags[1].name,
        "calculateArea"
      )
      workspace.options.project_index = false
      test.equal(records(ctx, "Lua")["library file.lua"].id, neighbor)
      ctx.doc:insert(1, 1, "function noWrites() end\n")
      ctx.doc:save()
      await(
        function()
          return workspace.save == false
            and not workspace.scan
            and workspace.index.names.noWrites
        end
      )
      test.equal(saved("noWrites"), 0)
      test.ok(workspace.sessions.Lua.disk[ctx.doc.abs_filename].reader)
    end
  )
  test.test(
    "resolves annotations through inherited methods and fields in unopened Lua modules",
    function(ctx)
      local editor = ctx.root .. PATHSEP .. "editor.lua"
      write(
        editor,
        [[---@class ui.base
local Base = {}
function Base:focus() end
---@class ui.document
local Document = {}
function Document:save() end
---@class ui.editor : ui.base
---@field doc ui.document
local Editor = Base:extend()
function Editor:show() end
---@return ui.editor
function makeEditor() end
]]
      )
      ctx.doc:insert(
        1,
        1,
        [[---@param view ui.editor
local function display(view)
  view:focus()
  view.doc:save()
  makeEditor():show()
end
]]
      )
      workspace:rebuild()
      await(
        function() return not workspace.scan and workspace.index.files[editor] end
      )
      for n, target in ipairs { 3, 6, 10 } do
        local line = n + 2
        ctx.doc:set_selection(line, ctx.doc.lines[line]:find(":", 1, true) + 2)
        run("goto-definition")
        test.equal(core.active_view.doc.abs_filename, editor)
        test.equal(core.active_view.doc:get_selection(), target)
        run("go-back")
      end
    end
  )
  ---Wait for the requested file to enter the live index.
  ---@param path string
  ---@param timeout? number
  local function ready_file(path, timeout)
    await(
      function()
        return not workspace.scan
          and workspace.index.files[path]
          and workspace.index.files[path].buffer
      end,
      timeout
    )
  end

  ---Close the tab through its owning node.
  ---@param tab table
  local function close_tab(tab)
    local root = core.root_view.root_node
    root:get_node_for_view(tab):remove_view(root, tab)
  end

  test.test("keeps Markdown help in a reusable symbol tab", function(ctx)
    local path = ctx.root .. PATHSEP .. "help.lua"
    write(
      path,
      [[---Add **one**.
---@param n number The starting number.
function increment(n) return n+1 end
increment(5)
]]
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    doc:set_selection(4, 3)
    ready_file(path)
    run("show-symbol-info-in-tab")
    local tab = core.active_view
    test.contains(tab:get_name(), "increment")
    test.contains(tab:get_text(), "Add **one**")
    test.contains(tab:get_text(), "starting number")
    test.contains(tab:get_text(), "```lua")
    core.root_view:open_doc(doc)
    run("show-symbol-info-in-tab")
    test.equal(core.active_view, tab)
    close_tab(tab)
  end)

  ---Wait for any asynchronous lookup started by the command.
  ---@param name string
  local function project_command(name)
    run(name)
    await(function() return not slp.navigation.request end)
  end

  test.test(
    "pairs a parenthesized API name with its C implementation",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "lua.h"
      local source = ctx.root .. PATHSEP .. "lj_api.c"
      write(
        header,
        "LUA_API void  (lua_createtable) (lua_State *L, int narr, int nrec);\n"
      )
      write(
        ctx.root .. PATHSEP .. "private.c",
        [[
static void lua_createtable(lua_State *L, int narr, int nrec);
static void lua_createtable(lua_State *L, int narray, int nrec) {}
]]
      )
      write(
        source,
        [[#include "lua.h"
LUA_API void lua_createtable(lua_State *L, int narray, int nrec)
{
  reserve(L, narray, nrec);
}
]]
      )
      local doc = core.open_doc(header)
      core.root_view:open_doc(doc)
      doc:set_selection(1, 19)
      ready_file(header)
      project_command("goto-implementation")
      test.equal(core.active_view.doc.abs_filename, source)
      local line, col = core.active_view.doc:get_selection()
      test.equal(line, 2)
      test.equal(col, 14)
      ready_file(source)
      project_command("toggle-declaration-implementation")
      test.equal(core.active_view.doc, doc)
      line, col = doc:get_selection()
      test.equal(line, 1)
      test.equal(col, 16)
      ready_file(header)
      project_command("toggle-declaration-implementation")
      test.equal(core.active_view.doc.abs_filename, source)
    end
  )

  test.test(
    "jumps from a qualified method body to its private header overload",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "panel.h"
      local source = ctx.root .. PATHSEP .. "panel.cpp"
      write(
        header,
        [[class Panel {
private:
  Text render(int id);
  Text render(const Buffer &input);
};
class Other {
  Text render(const Buffer &input);
};
]]
      )
      write(
        source,
        [[#include "panel.h"
Text Panel::render(const Buffer& values)
{
  return Text();
}
Text Panel::render(int number) { return Text(); }
void outside() { Panel::render(1); }
]]
      )
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      ready_file(source)
      test.ok(workspace.index.files[header].reader)
      doc:set_selection(2, 16)
      run("show-symbol-info")
      test.ok(slp.hints.floating_visible)
      test.equal(slp.hints.rows[1].text, "Panel::render(const Buffer& values)")
      slp.hints:hide_floating()
      ---Verify the declaration location and optional jump back to the body.
      ---@param expected integer
      ---@param body? integer
      local function jump(expected, body)
        project_command("goto-definition")
        test.equal(core.active_view.doc.abs_filename, header)
        local line, col = core.active_view.doc:get_selection()
        test.equal(line, expected)
        test.equal(col, 8)
        ready_file(header)
        if body then
          project_command("goto-implementation")
          test.equal(core.active_view.doc:get_selection(), body)
        else
          run("go-back")
        end
        test.equal(core.active_view.doc.abs_filename, source)
        ready_file(source)
      end
      jump(4, 2)
      doc:set_selection(6, 13, 6, 19)
      jump(3)
      -- Use the live signature even before the background scan catches up.
      doc:insert(2, 1, "  ")
      doc:set_selection(2, 18)
      jump(4)
      doc:set_selection(7, 28)
      run("show-symbol-info")
      test.not_ok(slp.hints.floating_visible)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, source)
      test.equal(doc:get_selection(), 7)
      test.not_ok(core.command_view:is_open())
    end
  )

  test.test(
    "pairs explicit implementations with their own interface across files",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "Interfaces.cs"
      local source = ctx.root .. PATHSEP .. "Panel.cs"
      write(
        header,
        [[namespace UI {
  interface IPanel { void Draw(int id); }
  interface IIcon { void Draw(int id); }
}
]]
      )
      write(
        source,
        [[namespace UI {
  class Panel : IPanel, IIcon {
    void IIcon.Draw(int index) => Paint(index);
    void IPanel.Draw(int index) {}
  }
}
]]
      )
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      ready_file(source, 30)
      test.ok(workspace.index.files[header].reader)
      for _, pair in ipairs { { 3, 3 }, { 4, 2 } } do
        local line, expected = pair[1], pair[2]
        local col = doc.lines[line]:find("Draw")
        doc:set_selection(line, col + 2)
        project_command("goto-definition")
        local declaration = core.active_view.doc
        test.equal(declaration.abs_filename, header)
        test.equal(declaration:get_selection(), expected)
        ready_file(header)
        project_command("goto-implementation")
        test.equal(core.active_view.doc, doc)
        local row, column = doc:get_selection()
        test.equal(row, line)
        test.equal(column, col)
        ready_file(source)
      end
    end
  )

  test.test(
    "pairs constructors and destructors with identical argument lists",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "panel.hpp"
      local source = ctx.root .. PATHSEP .. "panel.cpp"
      write(
        header,
        [[namespace ui {
struct Panel {
  Panel();
  virtual ~Panel();
};
struct Derived : public Panel {};
}
]]
      )
      write(
        source,
        [[#include "panel.hpp"
ui::Panel::Panel() {}
ui::Panel::~Panel() {}
]]
      )
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      ready_file(source)
      for _, line in ipairs { 3, 2 } do
        doc:set_selection(line, 15)
        project_command("goto-definition")
        test.equal(core.active_view.doc.abs_filename, header)
        local row, col = core.active_view.doc:get_selection()
        test.equal(row, line + 1)
        test.equal(col, line == 3 and 11 or 3)
        ready_file(header)
        project_command("goto-implementation")
        test.equal(core.active_view.doc.abs_filename, source)
        row, col = doc:get_selection()
        test.equal(row, line)
        test.equal(col, 12)
        ready_file(source)
      end
    end
  )

  test.test(
    "toggles scoped overloads and switches header and source away from symbols",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "device.hpp"
      local source = ctx.root .. PATHSEP .. "device.cpp"
      write(
        header,
        [[class Device {
public:
  void set(int value);
  void set(double value);
};
]]
      )
      write(
        source,
        [[#include "device.hpp"
void Device::set(double level) {}
void Device::set(int level) {}
void set(int level) {}
]]
      )
      local doc = core.open_doc(header)
      core.root_view:open_doc(doc)
      doc:set_selection(3, 9)
      ready_file(header)
      project_command("toggle-declaration-implementation")
      test.equal(core.active_view.doc.abs_filename, source)
      test.equal(core.active_view.doc:get_selection(), 3)
      ready_file(source)
      project_command("toggle-declaration-implementation")
      test.equal(core.active_view.doc, doc)
      test.equal(doc:get_selection(), 3)
      doc:set_selection(5, 1)
      project_command("switch-header-source")
      test.equal(core.active_view.doc.abs_filename, source)
      test.equal(core.active_view.doc:get_selection(), 3)
      project_command("switch-header-source")
      test.equal(core.active_view.doc.abs_filename, header)
      test.equal(doc:get_selection(), 5)
    end
  )

  test.test(
    "offers all conditional implementations without guessing a build target",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "platform.h"
      write(header, "void sleep_for(int duration);\n")
      write(
        ctx.root .. PATHSEP .. "platform.c",
        [[#include "platform.h"
#if defined(_WIN32)
void sleep_for(int ticks) {}
#else
void sleep_for(int ticks) {}
#endif
]]
      )
      write(ctx.root .. PATHSEP .. "other.c", "void sleep_for(int ticks) {}\n")
      local doc = core.open_doc(header)
      core.root_view:open_doc(doc)
      doc:set_selection(1, 8)
      ready_file(header)
      project_command("toggle-declaration-implementation")
      local prompt = core.command_view
      test.ok(prompt:is_open())
      test.equal(#prompt.suggestions, 3)
      local labels = {}
      for _, suggestion in ipairs(prompt.suggestions) do
        labels[#labels + 1] = suggestion.info
      end
      test.contains(table.concat(labels), "_WIN32")
      test.contains(table.concat(labels), "else")
      prompt:exit()
    end
  )

  test.test(
    "groups incoming and outgoing project calls and expands deeper levels",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "graph.lua"
      write(
        path,
        [[function leaf() end
function visit()
  leaf()
  leaf()
  visit()
  -- leaf()
  local text = "leaf()"
end
]]
      )
      write(
        ctx.root .. PATHSEP .. "client.lua",
        [[function caller()
  visit()
  visit()
end
caller()
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(2, 12)
      workspace:rebuild()
      ready_file(path)
      project_command("view-call-hierarchy")
      local tab = core.root_view:get_primary_node().active_view
      test.ok(tab.pending)
      await(function() return tab.pending == 0 end)
      local incoming, outgoing = table.unpack(tab.tree.items)
      test.equal(#incoming.childs, 2)
      test.equal(#outgoing.childs, 2)
      test.contains(incoming.childs[1].label, "caller")
      test.contains(incoming.childs[2].label, "recursive")
      test.contains(outgoing.childs[1].label, "leaf")
      test.contains(outgoing.childs[1].label, "2×")
      test.contains(outgoing.childs[2].label, "recursive")
      test.equal(#outgoing.childs[2].childs, 1)
      test.contains(outgoing.childs[1].childs[1].label, "graph.lua:3:3")
      local caller = incoming.childs[1]
      local more = caller.childs[3]
      tab.tree:toggle_expand(true, more)
      await(function() return tab.pending == 0 end)
      test.contains(more.childs[1].label, "Top level")
      tab.tree:on_item_click(caller.childs[2], "left")
      test.contains(core.active_view.doc.abs_filename, "client.lua")
      local line, col = core.active_view.doc:get_selection()
      test.equal(line, 3)
      test.equal(col, 3)
      close_tab(tab)
    end
  )

  test.test(
    "opens floating document symbols with the filter focused and jumps from it",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "symbols.lua"
      write(
        path,
        [[local Widget = {}
function Widget:alpha() end
function Widget:alpine() end
function Widget:other() end
]]
      )
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      ready_file(path)
      local panel = slp.outline
      test.not_ok(panel:is_visible())
      local modifier = PLATFORM == "Mac OS X" and "left option" or "left alt"
      keymap.on_key_pressed(modifier)
      local opened = keymap.on_key_pressed("s")
      keymap.on_key_released(modifier)
      test.ok(opened)
      test.ok(panel.floating_visible)
      test.equal(panel.floating_options.owner, view)
      test.equal(core.active_view, panel.filter.textview)
      test.not_ok(core.command_view:is_open())
      panel:update()
      test.equal(panel.filter:get_bottom(), panel.kinds:get_position().y)
      doc:set_selection(4, 6)
      core.root_view:on_text_input("alp")
      test.equal(panel.tree.selected_item.name, "alpha")
      test.equal(doc:get_selection(), 4)
      test.ok(keymap.on_key_pressed("up"))
      test.equal(panel.tree.selected_item.name, "alpine")
      test.equal(doc:get_selection(), 3)
      test.equal(doc:get_selection_text(), "alpine")
      test.ok(keymap.on_key_pressed("down"))
      test.equal(panel.tree.selected_item.name, "alpha")
      test.equal(doc:get_selection(), 2)
      test.ok(keymap.on_key_pressed("down"))
      test.equal(panel.tree.selected_item.name, "alpine")
      test.equal(#slp.navigation.history, 0)
      test.equal(panel.filter:get_text(), "alp")
      test.equal(core.active_view, panel.filter.textview)
      test.ok(keymap.on_key_pressed("return"))
      test.not_ok(panel:is_visible())
      test.equal(core.active_view, view)
      local line, col = doc:get_selection()
      test.equal(line, 3)
      test.equal(col, 17)
      test.not_ok(doc:has_selection())
      test.equal(#slp.navigation.history, 1)
      test.equal(slp.navigation.history[1].line, 4)
      test.equal(slp.navigation.history[1].col, 6)
      run("view-document-symbols")
      test.equal(panel.filter:get_text(), "alp")
      core.root_view:on_text_input("Widget:other")
      test.equal(panel.filter:get_text(), "Widget:other")
      test.equal(panel.tree.selected_item.name, "other")
      core.root_view:on_text_input("Missing")
      test.ok(keymap.on_key_pressed("down"))
      test.is_nil(panel.tree.selected_item)
      test.ok(keymap.on_key_pressed("return"))
      test.equal(core.active_view, panel.filter.textview)
      test.ok(keymap.on_key_pressed("escape"))
      test.not_ok(panel.floating_visible)
      test.equal(core.active_view, view)
      test.equal(doc:get_selection(), 3)
    end
  )

  test.test(
    "starts floating symbols at the top even when the caret is at the end",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "long.lua"
      local rows = {}
      for i = 1, 80 do
        rows[i] = "function item" .. i .. "() end\n"
      end
      write(path, table.concat(rows))
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(2, 3, 2, 7)
      doc:add_selection(80, 11)
      local selections = doc.selections
      view:scroll_to_line(80, false, true)
      local original_y = view.scroll.y
      run("view-document-symbols")
      local panel, tree = slp.outline, slp.outline.tree
      panel:update()
      test.equal(tree.selected_item.name, "item1")
      test.equal(tree.scroll.y, 0)
      test.equal(tree.scroll.to.y, 0)
      test.ok(keymap.on_key_pressed("up"))
      test.equal(tree.selected_item.name, "item80")
      test.equal(doc:get_selection_text(), "item80")
      local _, y = view:get_line_screen_position(80, 10)
      if panel.position.y - view.position.y >= view:get_line_height() then
        test.ok(
          y >= view.position.y
            and y + view:get_line_height() <= panel.position.y
        )
      end
      test.ok(tree.scroll.y > 0)
      test.ok(keymap.on_key_pressed("down"))
      test.equal(tree.selected_item.name, "item1")
      test.equal(doc:get_selection(), 1)
      test.equal(view.scroll.y, 0)
      test.ok(keymap.on_key_pressed("escape"))
      test.equal(doc:get_selection(), 80)
      test.same(doc.selections, selections)
      test.equal(doc.last_selection, 2)
      test.equal(view.scroll.y, original_y)
      test.equal(#slp.navigation.history, 0)
      panel:set_docked(true)
      panel:update()
      test.equal(tree.selected_item.name, "item80")
      panel:set_docked(false)
      run("view-document-symbols")
      test.equal(tree.selected_item.name, "item1")
      test.equal(tree.scroll.to.y, 0)
    end
  )

  test.test(
    "previews symbols from the docked tree without losing keyboard focus",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "arrows.lua"
      write(path, "function first() end\nfunction second() end\n")
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(1, 3)
      local panel = slp.outline
      panel:set_docked(true)
      run("focus-symbols-tree")
      test.ok(keymap.on_key_pressed("down"))
      test.equal(doc:get_selection(), 2)
      test.equal(doc:get_selection_text(), "second")
      test.equal(core.active_view, panel.tree)
      test.ok(keymap.on_key_pressed("escape"))
      test.equal(core.active_view, view)
      test.equal(doc:get_selection(), 1)
      test.ok(panel:is_visible())
      run("view-document-symbols")
      core.root_view:on_text_input("second")
      test.ok(keymap.on_key_pressed("down"))
      test.equal(doc:get_selection(), 2)
      core.root_view:on_text_input("missing")
      test.equal(doc:get_selection(), 1)
      test.is_nil(panel.tree.selected_item)
      test.equal(#slp.navigation.history, 0)
    end
  )

  test.test(
    "shows the current document symbols binding on the status icon",
    function(ctx)
      local item = core.status_view:get_item("slp:symbols")
      test.ok(item:predicate())
      test.equal(item.command, "slp:view-document-symbols")
      local binding = keymap.get_binding(item.command)
      local styled = item:get_item()
      test.ok(#styled > 0)
      test.contains(item.tooltip, binding)
      keymap.unbind(binding, item.command)
      item:get_item()
      local unbound = item.tooltip
      keymap.add { ["shift+f9"] = item.command }
      item:get_item()
      local remapped = item.tooltip
      keymap.unbind("shift+f9", item.command)
      keymap.add { [binding] = item.command }
      test.equal(unbound, "Document Symbols")
      test.contains(remapped, "shift+f9")
      test.ok(command.perform(item.command))
      local panel = slp.outline
      test.equal(core.active_view, panel.filter.textview)
      test.ok(panel.floating_visible)
      panel:update()
      local x, y, w, h = panel:get_floating_bounds()
      test.ok(w > 0 and h > 0)
      core.root_view:dismiss_floating_outside("press", "left", x - 2, y)
      test.not_ok(panel:is_visible())
      test.equal(core.active_view, ctx.view)
    end
  )

  test.test(
    "clicks the status icon, opens the kind dropdown and selects a symbol",
    function(ctx)
      local root, bar, panel = core.root_view, core.status_view, slp.outline
      ---@param x number
      ---@param y number
      local function click(x, y)
        root:on_mouse_moved(x, y, 0, 0)
        root:on_mouse_pressed("left", x, y, 1)
        root:on_mouse_released("left", x, y)
      end
      local view = root:open_doc(core.open_doc(ctx.other))
      ready_file(ctx.other)
      -- Expire any inline log message so the next click hits the icon.
      bar.message, bar.message_timeout = nil, 0
      root.root_node:update_layout()
      bar:update_active_items()
      local x, width = bar:get_item_visible_area(bar:get_item("slp:symbols"))
      test.ok(width > 0)
      click(x + width / 2, bar.position.y + bar.size.y / 2)
      test.equal(core.active_view, panel.filter.textview)
      panel:update()
      local kinds = panel.kinds
      test.equal(kinds:get_bottom(), panel.size.y)
      click(kinds.position.x + 10, kinds.position.y + 5)
      test.ok(kinds.list_container:is_visible())
      test.ok(keymap.on_key_pressed("escape"))
      test.not_ok(kinds.list_container:is_visible())
      test.ok(panel.floating_visible)
      for item, left, top, w, h in panel.tree:each_item() do
        if item.name == "calculateArea" then
          click(left + w / 2, top + h / 2)
          break
        end
      end
      test.equal(core.active_view, view)
      test.equal(view.doc:get_selection(), 2)
      test.not_ok(panel.floating_visible)
    end
  )

  test.test(
    "keeps typed filters while waiting for a floating document outline",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "pending.lua"
      write(path, "function first() end\nfunction pendingResult() end\n")
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      run("view-document-symbols")
      core.root_view:on_text_input("pend")
      ready_file(path)
      local panel = slp.outline
      panel:refresh()
      test.equal(panel.filter:get_text(), "pend")
      test.equal(panel.tree.selected_item.name, "pendingResult")
      panel.tree:on_item_click(panel.tree.selected_item, "left")
      test.equal(core.active_view, view)
      test.equal(doc:get_selection(), 2)
      test.not_ok(panel.floating_visible)
    end
  )

  test.test(
    "keeps both symbol filters below the tree when the panel resizes",
    function()
      local panel = slp.outline
      panel:set_docked(true)
      local height = panel:get_height()
      for _, rows in ipairs { 12, 5 } do
        panel:set_size(nil, rows * panel.tree:get_item_height())
        panel:update()
        test.equal(panel.tree:get_position().y, 0)
        test.ok(panel.tree:get_height() > 0)
        test.equal(panel.tree:get_bottom(), panel.filter:get_position().y)
        test.equal(panel.filter:get_bottom(), panel.kinds:get_position().y)
        test.equal(panel.kinds:get_bottom(), panel:get_height())
      end
      panel:set_size(nil, height)
      panel:update()
    end
  )

  test.test(
    "keeps sorted symbols, kind filtering and state scoped to each document",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "ui.lua"
      write(
        path,
        [[local Widget = {}
function Widget:zebra() end
function Widget:alpha() end
local other = 12
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(2, 19)
      ready_file(path)
      local panel = slp.outline
      panel:set_docked(true)
      panel:refresh()
      local tree = panel.tree
      local widget = tree:query_item("Widget")
      test.equal(widget.childs[1].name, "zebra")
      workspace.options.symbols_order = "name"
      panel:refresh()
      test.equal(widget.childs[1].name, "alpha")
      test.equal(tree.selected_item.name, "zebra")
      run("view-document-symbols")
      test.equal(core.active_view, panel.filter.textview)
      test.equal(widget.childs[2].name, "zebra")
      panel:unfocus()
      tree:toggle_expand(false, widget)
      run("focus-symbols-tree")
      test.ok(command.perform("slp-tree:cycle-focus"))
      test.ok(command.perform("slp-tree:cycle-focus"))
      test.equal(core.active_view, panel.kinds)
      test.ok(command.perform("slp-tree:cycle-back"))
      test.equal(core.active_view, panel.filter.textview)
      test.ok(command.perform("slp-tree:unfocus"))
      local choice
      for i = 2, #panel.kinds.list.rows do
        if panel.kinds.list:get_row_data(i) == "method" then choice = i - 1 end
      end
      test.ok(choice)
      panel.kinds:set_selected(choice)
      test.ok(widget.visible and widget.expanded)
      test.not_ok(tree:query_item("other").visible)
      panel.filter:set_text("zebra")
      test.not_ok(widget.childs[1].visible)
      tree:set_selection(widget.childs[2])
      core.root_view:open_doc(ctx.doc)
      panel:refresh()
      test.equal(panel.filter:get_text(), "")
      test.is_nil(panel.kinds:get_selected_data())
      core.root_view:open_doc(doc)
      panel:refresh()
      test.equal(panel.filter:get_text(), "zebra")
      test.equal(panel.kinds:get_selected_data(), "method")
      test.equal(tree.selected_item.name, "zebra")
      panel.filter:set_text("")
      panel.kinds:set_selected(1)
      widget = tree:query_item("Widget")
      test.not_ok(widget.expanded)
      workspace.options.symbols_order = "fuzzy"
      panel:refresh()
      panel.filter:set_text("a")
      test.equal(widget.childs[1].name, "alpha")
      panel.filter:set_text("")
      test.equal(widget.childs[1].name, "zebra")
      panel:toggle()
      panel:toggle()
      test.not_ok(tree:query_item("Widget").expanded)
    end
  )

  test.test(
    "pairs shared headers by declaration and cancels a stale switch",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "api.h"
      local source = ctx.root .. PATHSEP .. "backend.cpp"
      write(
        header,
        [[struct Task;
void launch(struct Task *);
]]
      )
      write(
        source,
        [[#include "api.h"
struct Task { int state; };
void launch(struct Task *task) {}
]]
      )
      local doc = core.open_doc(header)
      core.root_view:open_doc(doc)
      doc:set_selection(2, 8)
      ready_file(header)
      run("toggle-declaration-implementation")
      doc:set_selection(1, 9)
      await(function() return not slp.navigation.request end)
      test.equal(core.active_view.doc, doc)
      project_command("toggle-declaration-implementation")
      test.equal(core.active_view.doc.abs_filename, source)
      test.equal(core.active_view.doc:get_selection(), 2)
      ready_file(source)
      project_command("toggle-declaration-implementation")
      test.equal(core.active_view.doc, doc)
      test.equal(doc:get_selection(), 1)
      doc:set_selection(2, 8)
      project_command("toggle-declaration-implementation")
      test.equal(core.active_view.doc.abs_filename, source)
      test.equal(core.active_view.doc:get_selection(), 3)
      project_command("switch-header-source")
      test.equal(core.active_view.doc, doc)
    end
  )

  test.test(
    "deduplicates implementations from overlapping project paths",
    function(ctx)
      local folder = ctx.root .. PATHSEP .. "source"
      assert(system.mkdir(folder))
      local header = ctx.root .. PATHSEP .. "device.h"
      local source = folder .. PATHSEP .. "device.c"
      write(header, "int measure(int input);\n")
      write(source, "int measure(int x) { return x; }\n")
      ctx.nested = core.add_project(ctx.root .. PATHSEP .. PATHSEP .. "source")
      local doc = core.open_doc(header)
      core.root_view:open_doc(doc)
      doc:set_selection(1, 6)
      workspace:rebuild()
      ready_file(header)
      project_command("toggle-declaration-implementation")
      test.equal(core.active_view.doc.abs_filename, source)
      test.not_ok(core.command_view:is_open())
    end
  )

  ---Index the displayed suggestions by their insertion text.
  local function suggestions()
    local names = {}
    for _, item in ipairs(slp.hints.autocomplete.map_manually.slp.items) do
      names[item.text] = item
    end
    return names
  end

  test.test("completes literal results in Lua comparisons", function(ctx)
    write(
      ctx.other,
      [=[---@alias Side
---| '"left"' # Left edge
---| '"right"' # Right edge
---@return Side
function currentSide() end
---@return "ready" | "busy", "unrelated"
function status() end
---@enum(key) Mode
Mode = { FIXED = 1, FLEXIBLE = 2 }
---@return Mode
function currentMode() end
]=]
    )
    local doc = ctx.doc
    doc:insert(
      1,
      1,
      [=[if type(options) == "" then end
if type(options)~='ta' then end
if math.type(coerce(")")) == "" then end
if io.type(handle) == "cl" then end
if coroutine.status(co) ~= "" then end
if currentSide() == "" then end
if status() == "" then end
---@type Side
local side
if side ~= "" then end
local kind = type(options)
if kind == "" then end
if type(options) ==
local unrelated = ""
if tostring(options) == "" then end
-- type(options) == ""
local function type(v) end
if type(options) == "" then end
if currentMode() == "" then end
local prose = 'type(options) == "'
if math.type(value) ==
if io.type(file) == "closed file" then end
]=]
    )
    workspace:rebuild()
    await(
      function()
        return not workspace.scan
          and workspace.index.files[ctx.other]
          and workspace.index.files[ctx.path].buffer
          and workspace.libraries:get(doc)
      end
    )
    local ac = slp.hints.autocomplete
    ---Open the native menu inside a string or at an unquoted comparison.
    ---@param line integer
    local function complete(line)
      ac.close()
      local caret = doc.lines[line]:find("[\"'] then")
        or doc.lines[line]:find("[\"']%s*$")
        or #doc.lines[line]
      doc:set_selection(line, caret)
      run("complete")
      if ac.map_manually.slp then return suggestions() end
      return {}
    end
    local choices = complete(1)
    for _, name in ipairs {
      "nil",
      "number",
      "string",
      "boolean",
      "table",
      "function",
      "thread",
      "userdata",
    } do
      test.ok(choices[name], name)
    end
    test.is_nil(choices.leaf)
    test.is_nil(choices.widget)
    test.is_nil(choices.float)
    test.is_nil(choices.file)
    test.ok(complete(2)["table"])
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[2], "if type(options)~='table' then end\n")
    choices = complete(3)
    test.ok(choices.integer and choices.float)
    test.is_nil(choices["table"])
    test.ok(complete(4)["closed file"])
    test.ok(complete(5).suspended)
    test.contains(complete(6).left.desc, "Left edge")
    test.ok(complete(7).ready)
    test.is_nil(suggestions().unrelated)
    test.ok(complete(10).right)
    test.ok(complete(12).number)
    test.ok(complete(13)['"number"'])
    for _, row in ipairs { 14, 15, 16, 18 } do
      test.is_nil(complete(row).number)
    end
    test.ok(complete(19).FIXED)
    test.is_nil(complete(20).number)
    test.ok(complete(21)["nil"])
    ac.close()
    doc:set_selection(22, assert(doc.lines[22]:match("()osed file")))
    run("complete")
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[22], 'if io.type(file) == "closed file" then end\n')
    local first = assert(doc.lines[1]:find('""'))
    doc:remove(1, first, 1, first + 2)
    doc:set_selection(1, first)
    core.root_view:on_text_input('"')
    test.ok(suggestions().table)
  end)

  test.test("keeps table members out of Lua global call hints", function(ctx)
    write(
      ctx.other,
      [=[---@alias core.node.type "leaf" | "hsplit" | "vsplit"
DiffView = {}
---@enum plugins.diffview.view.type
DiffView.type = { TEXT = "text", BINARY = "binary" }
]=]
    )
    local doc = ctx.doc
    doc:insert(
      1,
      1,
      [[local options = {
  type = true,
}
local Widget = {}
function Widget.type(widget) end
local name = type
local kind = Widget.type
local function type(custom) end
local shadow = type
local mode = DiffView.type
---@type core.node.type
local node
]]
    )
    workspace:rebuild()
    await(
      function()
        return not workspace.scan
          and workspace.index.files[ctx.other]
          and workspace.index.files[ctx.path].change_id == doc:get_change_id()
          and workspace.libraries:get(doc)
      end
    )
    doc:set_selection(6, #doc.lines[6] - 2)
    run("show-symbol-info")
    local rows = slp.hints.rows
    test.equal(rows[1].text, "type(v: any)")
    test.contains(rows[2].text, '"nil"')
    local text = {}
    for _, row in ipairs(rows) do
      text[#text + 1] = row.text
    end
    local popup = table.concat(text, " ")
    test.contains(popup, '"userdata"')
    test.contains(popup, "Lua type name")
    test.contains(rows[#rows].text, "Built-ins")
    ctx.view:invalidate_visual_lines(1)
    local x, y = ctx.view:get_line_screen_position(6, #doc.lines[6] - 2)
    slp.hints:info(ctx.view, { x = x, y = y + 1 })
    test.equal(slp.hints.mode, "hover")
    test.equal(slp.hints.rows[2].text, rows[2].text)
    run("show-symbol-info-in-tab")
    local tab = core.active_view
    test.contains(tab:get_text(), '"userdata"')
    test.contains(tab:get_text(), "Lua type name")
    core.root_view:open_doc(doc)
    close_tab(tab)
    doc:set_selection(6, #doc.lines[6] - 4, 6, #doc.lines[6])
    run("show-symbol-info")
    test.equal(slp.hints.rows[1].text, "type(v: any)")
    doc:set_selection(6, #doc.lines[6])
    core.root_view:on_text_input("(")
    test.equal(slp.hints.mode, "signature")
    test.ok(slp.hints.floating_visible)
    test.equal(slp.hints.rows[1].parameter, "v: any")
    core.root_view:on_text_input("options)")
    doc:set_selection(2, 4)
    run("show-symbol-info")
    test.equal(slp.hints.rows[1].text, "options.type")
    doc:set_selection(7, #doc.lines[7])
    core.root_view:on_text_input("(")
    test.equal(slp.hints.rows[1].parameter, "widget")
    core.root_view:on_text_input("options)")
    doc:set_selection(9, #doc.lines[9])
    core.root_view:on_text_input("(")
    test.equal(slp.hints.rows[1].parameter, "custom")
    doc:set_selection(10, #doc.lines[10] - 1)
    run("show-symbol-info")
    test.equal(slp.hints.rows[1].text, "DiffView.type")
    doc:set_selection(11, #doc.lines[11] - 2)
    run("show-symbol-info")
    test.equal(slp.hints.rows[1].text, "core.node.type")
  end)

  test.test(
    "indexes a Maven source JAR and jumps to a clean buffer",
    function(ctx)
      local cache = ctx.cache .. PATHSEP .. "maven"
      local dir = cache .. ("/org/acme/sdk/1.0"):gsub("/", PATHSEP)
      assert(common.mkdirp(dir))
      write(
        ctx.root .. PATHSEP .. "pom.xml",
        "<dependency><groupId>org.acme</groupId><artifactId>sdk</artifactId><version>1.0</version></dependency>"
      )
      -- ZIP32, with a deflated slp/Widget.java member.
      local hex = "504b030414000000080000002100ebc3f69834000000370000000f000000736c"
        .. "702f5769646765742e6a6176612b484cce4e4c4f5528ce29b0e62a284dcac94c"
        .. "5648ce492c2e5608cf4c494f2d51a856808a66e6952824e797e695582bd47201"
        .. "00504b0102140314000000080000002100ebc3f69834000000370000000f0000"
        .. "000000000000000000800100000000736c702f5769646765742e6a617661504b"
        .. "050600000000010001003d000000610000000000"
      local jar = dir .. PATHSEP .. "sdk-1.0-sources.jar"
      write(
        jar,
        (
          hex:gsub(
            "%x%x",
            function(pair) return string.char(tonumber(pair, 16)) end
          )
        )
      )
      local source = ctx.root .. PATHSEP .. "App.java"
      write(source, "import slp.Widget;\nclass App {}\n")
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      ctx.maven = os.getenv("MAVEN_REPO_LOCAL")
      ctx.restore_maven = true
      system.setenv("MAVEN_REPO_LOCAL", cache)
      workspace:rebuild()
      ready_file(source, 20)
      local library = workspace.libraries:get(doc).index
      test.ok(library.names.Widget)
      doc:set_selection(1, 14)
      run("goto-definition")
      local view = core.active_view
      test.equal(view.doc:get_name(), "slp/Widget.java")
      test.contains(view.doc.lines[2], "public class Widget")
      test.is_nil(view.doc.abs_filename)
      test.not_ok(view.doc:is_dirty())
      run("go-back")
      test.equal(core.active_view.doc, doc)
      close(view)
    end
  )

  test.test(
    "keeps extensionless SDK headers distinct from nested .h files",
    function(ctx)
      local sdk = ctx.cache .. PATHSEP .. "include"
      local nested = sdk .. PATHSEP .. "wx"
      assert(common.mkdirp(nested))
      write(nested .. PATHSEP .. "vector.h", "struct WidgetVector {};\n")
      local target = sdk .. PATHSEP .. "vector"
      write(target, "struct SdkVector {};\n")
      workspace.options.import_paths = { ["C++"] = { sdk } }
      local path = ctx.root .. PATHSEP .. "scanner.cpp"
      write(path, "#include <wx/vector.h>\n#include <vector>\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(path, 20)
      local library = workspace.libraries:get(doc).index
      test.ok(
        library.files[target]
          and library.names.SdkVector
          and library.names.WidgetVector
      )
      doc:set_selection(2, 13)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, target)
      run("go-back")
    end
  )

  test.test(
    "prefers installed V interfaces and retains bundled members",
    function(ctx)
      local sdk = ctx.cache .. PATHSEP .. "vlib"
      local dir = sdk .. PATHSEP .. "runtime"
      assert(common.mkdirp(dir))
      local target = dir .. PATHSEP .. "runtime.vh"
      write(
        target,
        [[module runtime
// Read with the SDK.
pub fn nr_cpus(installed string) string
pub fn sdk_only() string
fn hidden() string
]]
      )
      write(
        dir .. PATHSEP .. "runtime.v",
        "module runtime\npub fn source_only() string {}\n"
      )
      workspace.options.import_paths = { V = { sdk } }
      local path = ctx.root .. PATHSEP .. "main.v"
      write(path, "import runtime\nfn main() {\n  runtime.\n}\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(path, 30)
      local library = workspace.libraries:get(doc).index
      test.ok(library.files[target] and library.names.sdk_only)
      doc:set_selection(3, 11)
      run("complete")
      local items = suggestions()
      test.ok(items.sdk_only and items.nr_cpus and items.nr_jobs)
      test.is_nil(items.hidden)
      test.is_nil(items.source_only)
      test.ok(
        items.nr_cpus.desc:find("installed string", 1, true),
        items.nr_cpus.desc
      )
      slp.hints.autocomplete.close()
      doc:set_selection(1, 9)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, target)
      run("go-back")
    end
  )

  for _, package in ipairs {
    {
      "Composer",
      "php",
      "vendor/acme/sdk/lib/Widget.php",
      "<?php\nnamespace Example;\nclass Widget {}\n",
      "<?php\nuse Example\\Widget;\n",
      "vendor/composer/installed.json",
      [[{"packages":[{"name":"acme/sdk","autoload":{"psr-4":{"Example\\":"lib/"}}}]}]],
    },
    {
      "Cargo",
      "rs",
      "vendor/slp-sdk/src/lib.rs",
      "pub struct Widget {}\n",
      "use slp_sdk::Widget;\n",
      "Cargo.lock",
      '[[package]]\nname = "slp-sdk"\nversion = "1.0.1"\nsource = "registry+https://github.com/rust-lang/crates.io-index"\n',
    },
  } do
    test.test("reuses indexed project files for " .. package[1], function(ctx)
      local target = ctx.root .. PATHSEP .. package[3]:gsub("/", PATHSEP)
      local manifest = ctx.root .. PATHSEP .. package[6]:gsub("/", PATHSEP)
      assert(common.mkdirp(common.dirname(target)))
      if not system.get_file_info(common.dirname(manifest)) then
        assert(common.mkdirp(common.dirname(manifest)))
      end
      write(target, package[4])
      write(manifest, package[7])
      local path = ctx.root .. PATHSEP .. "client." .. package[2]
      write(path, package[5])
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(path, 30)
      test.ok(workspace.index.files[target])
      test.is_nil(workspace.libraries:get(doc).index.files[target])
      local line = #doc.lines
      doc:set_selection(line, (doc.lines[line]:find("Widget", 1, true)))
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, target)
      run("go-back")
    end)
  end

  test.test(
    "uses a local npm package without scanning all of node_modules",
    function(ctx)
      local dir = ctx.root
        .. PATHSEP
        .. "node_modules"
        .. PATHSEP
        .. "slp_fixture"
      assert(common.mkdirp(dir))
      write(dir .. PATHSEP .. "package.json", [[{"main":"./api.js"}]])
      local target = dir .. PATHSEP .. "api.js"
      write(target, "export function fetch() {}\n")
      write(
        dir .. PATHSEP .. "unrelated.js",
        "export function unrelated() {}\n"
      )
      local path = ctx.root .. PATHSEP .. "imports.js"
      write(path, "const mod = require('slp_fixture')\nmod.\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(path, 30)
      local library = workspace.libraries:get(doc).index
      test.ok(library.files[target] and library.names.fetch)
      test.is_nil(library.names.unrelated)
      test.is_nil(workspace.index.files[target])
      doc:set_selection(2, 5)
      run("complete")
      test.ok(suggestions().fetch)
      slp.hints.autocomplete.close()
      doc:set_selection(1, 25)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, target)
      run("go-back")
    end
  )

  test.test(
    "follows versioned SDK headers without indexing the include tree",
    function(ctx)
      local root = ctx.cache .. PATHSEP .. "sdk"
      local dir = root .. PATHSEP .. "kit-3.4" .. PATHSEP .. "slpkit"
      assert(common.mkdirp(dir))
      local app, base = dir .. PATHSEP .. "app.h", dir .. PATHSEP .. "base.h"
      write(
        app,
        [[#include "base.h"
class KIT_IMPEXP_CORE KIT_WARN_UNUSED InstalledApp final : public InstalledBase {
public:
  InstalledApp();
  int launch();
};
]]
      )
      write(
        base,
        [[#include "app.h"
class KIT_API InstalledApp;
class KIT_EXPORT InstalledBase {
public:
  void setup();
};
]]
      )
      write(dir .. PATHSEP .. "unused.h", "void installedUnused();\n")
      write(dir .. PATHSEP .. "project.h", "void installedShadow();\n")
      local local_dir = ctx.root .. PATHSEP .. "slpkit"
      assert(system.mkdir(local_dir))
      write(local_dir .. PATHSEP .. "project.h", "void projectOnly();\n")
      local path = ctx.root .. PATHSEP .. "app.cpp"
      write(
        path,
        [[#include <slpkit/app.h>
#include <slpkit/project.h>
void start(InstalledApp *instance) {
  instance->
}
]]
      )
      workspace.options.import_paths = { ["C++"] = { root } }
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(path, 20)
      local library = workspace.libraries:get(doc).index
      test.ok(library.files[app].external and library.files[base].external)
      test.is_nil(workspace.index.files[app])
      test.ok(workspace.index.names.projectOnly)
      test.is_nil(library.names.installedShadow)
      test.is_nil(library.names.installedUnused)
      test.equal(workspace:stats().external.files, 2)
      doc:set_selection(4, #doc.lines[4])
      run("complete")
      test.ok(suggestions().launch and suggestions().setup)
      slp.hints.autocomplete.close()
      doc:set_selection(1, 18)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, app)
      run("go-back")
      doc:set_selection(4, 6)
      run("goto-type-definition")
      test.equal(core.active_view.doc.abs_filename, app)
      test.equal(core.active_view.doc:get_selection(), 2)
      run("go-back")
      doc:set_selection(3, 18)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, app)
      test.equal(core.active_view.doc:get_selection(), 2)
      run("go-back")
      workspace:rebuild()
      ready_file(path, 20)
      test.equal(workspace:stats().external.cached, 2)
      test.is_nil(workspace.index.files[app])
      write(base, "class InstalledBase { public: void changedMember(); };\n")
      workspace:rebuild()
      ready_file(path, 20)
      library = workspace.libraries:get(doc).index
      test.equal(workspace:stats().external.cached, 1)
      test.ok(library.names.changedMember)
      test.is_nil(library.names.setup)
      doc:remove(1, 1, 2, 1)
      doc:save()
      await(
        function() return not workspace.scan and not library.files[app] end,
        10
      )
      test.is_nil(library.files[base])
      test.is_nil(library.names.InstalledApp)
    end
  )

  test.test(
    "indexes an unsaved include only after the path closes",
    function(ctx)
      local root = ctx.cache .. PATHSEP .. "headers"
      assert(common.mkdirp(root))
      local target = root .. PATHSEP .. "slp_live.h"
      write(target, "void slpLiveOnly(void);\n")
      workspace.options.import_paths = { C = { root } }
      local path = ctx.root .. PATHSEP .. "main.c"
      write(path, "\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path, 20)
      local library = workspace.libraries:get(doc).index
      doc:insert(1, 1, "#include <slp_live.h")
      await(
        function()
          return workspace.index.files[path].change_id == doc:get_change_id()
        end
      )
      test.is_nil(library.files[target])
      doc:insert(1, #doc.lines[1], ">")
      await(function() return library.files[target] and not workspace.scan end)
      test.ok(library.names.slpLiveOnly)
      test.is_nil(workspace.index.names.slpLiveOnly)
      test.equal(read(path), "\n")
      doc:remove(1, 1, 1, #doc.lines[1])
      await(
        function() return not library.files[target] and not workspace.scan end
      )
    end
  )

  test.test("retains both imports of a shared installed class", function(ctx)
    local root = ctx.cache .. PATHSEP .. "packages"
    local dir = root .. PATHSEP .. "slp"
    assert(common.mkdirp(dir))
    local target = dir .. PATHSEP .. "Tools.java"
    write(
      target,
      [[package slp;
public class Tools {
  public static void first() {}
  public static void second() {}
}
]]
    )
    workspace.options.import_paths = { Java = { root } }
    local path = ctx.root .. PATHSEP .. "slp" .. PATHSEP .. "Main.java"
    assert(system.mkdir(common.dirname(path)))
    write(
      path,
      [[import static slp.Tools.first;
import static slp.Tools.second;
class Main {}
]]
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    workspace:rebuild()
    ready_file(path, 30)
    test.equal(workspace:stats().external.files, 1)
    for line = 1, 2 do
      doc:set_selection(line, 26)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, target)
      run("go-back")
    end
  end)

  test.test("indexes each source in an installed Go package", function(ctx)
    local root = ctx.cache .. PATHSEP .. "packages"
    local dir = root .. PATHSEP .. "slp" .. PATHSEP .. "tools"
    assert(common.mkdirp(dir))
    write(dir .. PATHSEP .. "tools.go", "package tools\nfunc First() {}\n")
    write(dir .. PATHSEP .. "extra.go", "package tools\nfunc Second() {}\n")
    write(
      dir .. PATHSEP .. "tools_test.go",
      "package tools\nfunc Hidden() {}\n"
    )
    workspace.options.import_paths = { Go = { root } }
    local path = ctx.root .. PATHSEP .. "main.go"
    write(
      path,
      'package main\nimport "slp/tools"\nfunc main() {\n  tools.\n}\n'
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    workspace:rebuild()
    ready_file(path, 30)
    local library = workspace.libraries:get(doc).index
    test.ok(library.names.First and library.names.Second)
    test.is_nil(library.names.Hidden)
    test.equal(workspace:stats().external.files, 2)
    doc:set_selection(4, 9)
    run("complete")
    test.ok(suggestions().First and suggestions().Second)
    slp.hints.autocomplete.close()
    workspace:rebuild()
    ready_file(path, 30)
    test.equal(workspace:stats().external.cached, 2)
  end)

  for _, case in ipairs {
    {
      "Lua",
      "lua",
      'local mod = require "slpdemo.tools"',
      "init.lua",
      "local M = {}\nfunction M.fetch() end\nreturn M\n",
    },
    {
      "JavaScript",
      "js",
      'const mod = require("slpdemo/tools")',
      "main.js",
      "const peer = require('./peer')\nexport function fetch() {}\n",
      {
        ["package.json"] = '{"main":"./main.js"}',
        ["peer.js"] = "export function slpPeer() {}\n",
      },
    },
    {
      "TypeScript",
      "ts",
      'import * as mod from "slpdemo/tools"',
      "index.d.ts",
      "export function fetch(): void;\n",
    },
    {
      "Python",
      "py",
      "import slpdemo.tools as mod",
      "__init__.py",
      "def fetch():\n    pass\n",
    },
  } do
    test.test("resolves external packages in " .. case[1], function(ctx)
      local root = ctx.cache .. PATHSEP .. "packages"
      local folder = root .. PATHSEP .. "slpdemo" .. PATHSEP .. "tools"
      assert(common.mkdirp(folder))
      local target = folder .. PATHSEP .. case[4]
      write(target, case[5])
      for name, source in pairs(case[6] or {}) do
        write(folder .. PATHSEP .. name, source)
      end
      workspace.options.import_paths = { [case[1]] = { root } }
      local path = ctx.root .. PATHSEP .. "imports." .. case[2]
      write(path, case[3] .. "\nmod.\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(path, 30)
      local library = workspace.libraries:get(doc).index
      test.ok(library.files[target] and library.names.fetch)
      if case[6] then test.ok(library.names.slpPeer) end
      doc:set_selection(2, 5)
      run("complete")
      test.ok(suggestions().fetch)
      slp.hints.autocomplete.close()
      doc:set_selection(1, (case[3]:find("tools")))
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, target)
      run("go-back")
    end)
  end

  test.test("reflows symbol and argument help on window resize", function(ctx)
    local style = require "core.style"
    local panel, root = slp.hints, core.root_view
    local saved_x, saved_y = root.size.x, root.size.y
    local align = 'align: string | "left" | "center" | "right"'
    local args = "(font: renderer.font, color: renderer.color, text: string, "
      .. align
      .. ", x: number, y: number, w: number, h: number)"
    local tag = {
      language = "Lua",
      kind = "method",
      name = "draw_text",
      scope = "common",
      signature = args,
      typeref = "number",
      path = ctx.path,
      line = 1,
      documentation = "Draw text. " .. ("界é"):rep(96),
      parameters = { { name = "align", documentation = "Align the text." } },
    }
    ---Check physical lines, including words wider than the viewport.
    local function bounds()
      local x, y, w, h = panel:get_floating_bounds()
      test.ok(x >= root.position.x and y >= root.position.y)
      test.ok(x + w <= root.position.x + root.size.x + 1)
      test.ok(y + h <= root.position.y + root.size.y + 1)
      local lines = {}
      for _, row in ipairs(panel.lines) do
        local text = row.text .. (row.result or "")
        test.ok(row.font:get_width(text) <= w - 2 * style.padding.x + 1, text)
        test.ok(text:uisvalid(), text)
        lines[#lines + 1] = text
      end
      return table.concat(lines, " ")
    end
    local ok, err = pcall(function()
      root.size.x, root.size.y = 420, 214
      panel:display(ctx.view, 1, 1, { tag }, "info")
      local body = bounds()
      test.contains(body, "common.draw_text")
      test.contains(body, "h: number)")
      test.contains(body, "Align the text.")
      test.contains(body:gsub(" +", ""), ("界é"):rep(96))
      test.ok(panel.scrollable)
      panel:on_mouse_wheel(-1)
      test.ok(panel.scroll.to.y > 0)
      local narrow = #panel.lines
      root.size.x, root.size.y = 1500, 900
      panel:update()
      bounds()
      test.ok(#panel.lines < narrow)
      test.equal(panel.scroll.to.y, 0)
      root.size.x, root.size.y = 380, 180
      local active = { text = align, start = assert(args:find(align, 1, true)) }
      panel:display(ctx.view, 1, 1, { tag }, "signature", 4, { [tag] = active })
      test.contains(bounds(), "argument 4")
      local pieces = {}
      for _, row in ipairs(panel.lines) do
        if row.parameter then
          pieces[#pieces + 1] = row.parameter
          test.ok(
            row.offset + row.font:get_width(row.parameter) <= panel.size.x
          )
        end
      end
      test.ok(#pieces > 1)
      test.equal(table.concat(pieces, " "), align)
      test.ok(panel.scroll.y > 0)
    end)
    root.size.x, root.size.y = saved_x, saved_y
    panel:hide_floating()
    test.ok(ok, err)
  end)

  test.test("shows parameter and result help in symbol popups", function(ctx)
    for ext, source in pairs {
      php = [[<?php
class Forms {
  /**
   * Get matching fields.
   * @param string $type The field type.
   * @param array $fieldset Reference to the fieldsets array.
   * @return array|false List of field references.
   */
  static function getFieldsByType(string $type, array &$fieldset): array|false {}
}
]],
      lua = [[---Get matching fields.
---@param kind string The field type.
---@param fields table Reference to the fieldsets array.
---@return table # List of field references.
function getFieldsByType(kind, fields) end
]],
      js = [[/**
 * Get matching fields.
 * @param {string} kind - The field type.
 * @param {object} fields - Reference to the fieldsets array.
 * @returns {Array} List of field references.
 */
function getFieldsByType(kind, fields) {}
]],
      c = [[/**
 * Get matching fields.
 * @param kind The field type.
 * @param fields Reference to the fieldsets array.
 * @return List of field references.
 */
int getFieldsByType(int kind, int *fields) { return 0; }
]],
    } do
      local path = ctx.root .. PATHSEP .. "fields." .. ext
      write(path, source)
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      ready_file(path)
      local _, newlines = source:match("^(.-)getFieldsByType"):gsub("\n", "")
      local line = newlines + 1
      local col = assert(doc.lines[line]:find("getFieldsByType", 1, true)) + 3
      doc:set_selection(line, col)
      run("show-symbol-info")
      ---Read the popup independently of the theme's wrap width.
      local function popup()
        local lines = {}
        for _, row in ipairs(slp.hints.rows) do
          lines[#lines + 1] = row.text
        end
        return table.concat(lines, " ")
      end
      local body = popup()
      test.contains(body, "Get matching fields.")
      test.contains(body, "@param")
      test.contains(body, "The field type.")
      test.contains(body, "Reference to the fieldsets array.")
      test.contains(body, "@return")
      test.contains(body, "List of field references.")
      if ext == "php" then
        test.contains(body, "@param string $type")
        test.contains(body, "@param array $fieldset")
        test.contains(body, "@return array|false")
      end
      local x, y = view:get_line_screen_position(line, col)
      slp.hints:info(view, { x = x, y = y + 1 })
      test.equal(slp.hints.mode, "hover")
      test.equal(popup(), body)
      run("show-symbol-info-in-tab")
      local tab = core.active_view
      test.contains(tab:get_text(), "The field type.")
      test.contains(tab:get_text(), "Reference to the fieldsets array.")
      test.contains(tab:get_text(), "List of field references.")
      if ext == "php" then test.contains(tab:get_text(), "array|false") end
      close_tab(tab)
    end
  end)

  test.test(
    "highlights standalone signatures using the package code fence",
    function(ctx)
      local syntax = require "core.syntax"
      -- Simulate an editor that starts in markup, with a separate code syntax.
      syntax.add {
        name = "Standalone test",
        files = { "%.phps$" },
        patterns = {
          { pattern = "%$[%w_]+", type = "variable" },
          { pattern = "[%w_]+%f[(]", type = "function" },
          { pattern = "[%w_]+", type = "symbol" },
        },
      }
      local rows
      local ok, err = pcall(function()
        slp.hints:display(ctx.view, 1, 1, {
          {
            language = "PHP",
            kind = "method",
            name = "printStats",
            scope = "Jaris.Site",
            signature = '(string $from="")',
            typeref = "void",
            path = "Site.php",
            line = 852,
          },
        }, "hover")
        rows = slp.hints.rows
      end)
      table.remove(syntax.items)
      test.ok(ok, err)
      test.equal(rows[1].text, [[Jaris\Site::printStats(string $from="")]])
      test.contains(rows[1].result, "void")
      local colors = {}
      for _, kind, token in require("core.tokenizer").each_token(rows[1].tokens) do
        colors[token:match("%S+")] = kind
      end
      test.equal(colors.printStats, "function")
      test.equal(colors["$from"], "variable")
    end
  )

  test.test(
    "uses namespace and member operators consistently in PHP help",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "caller.php"
      local other = ctx.root .. PATHSEP .. "View.php"
      write(
        other,
        [[<?php
namespace Demo\UI;
class View {
    public static function addStyle(string $path) {}
    public function show(string $path, int $count) {}
}
]]
      )
      write(
        path,
        [[<?php
namespace Demo\UI;
View::addStyle("test");
$view = new View();
$view?->show("test", 1);
View::add
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      test.ok(workspace.index.files[other].reader)
      local name = [[Demo\UI\View::addStyle]]
      doc:set_selection(3, 10)
      run("show-symbol-info")
      test.equal(slp.hints.rows[1].text, name .. "(string $path)")
      run("show-symbol-info-in-tab")
      local tab = core.active_view
      test.equal(tab:get_name(), "Help · " .. name)
      test.contains(tab:get_text(), "# " .. name)
      test.contains(tab:get_text(), [[Demo\UI\View · PHP method]])
      close_tab(tab)
      doc:set_selection(5, (doc.lines[5]:find("1")))
      run("show-signature")
      local row = slp.hints.rows[1]
      local prefix = [[Demo\UI\View?->show(string $path, ]]
      test.contains(row.text, prefix .. "int $count)")
      test.equal(row.parameter, "int $count")
      test.equal(row.offset, require("core.style").code_font:get_width(prefix))
      doc:set_selection(6, #doc.lines[6])
      run("complete")
      test.contains(suggestions().addStyle.desc, [[Demo\UI\View · PHP method]])
      slp.hints.autocomplete.close()
      ---Check the workspace result and its canonical owner.
      local function search()
        local results = workspace.index:search(name)
        test.equal(results[1].text, name .. "(string $path)")
        test.equal(results[1].tag.scope, "Demo.UI.View")
        test.equal(
          workspace.index:search([[Demo\UI\View->show]])[1].text,
          [[Demo\UI\View->show(string $path, int $count)]]
        )
      end
      search()
      doc:set_selection(3, 10)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, other)
      test.equal(core.active_view.doc:get_selection(), 4)
      ready_file(other)
      search()
    end
  )

  ---Check the ordering of the two descriptions.
  ---@param text string
  ---@param library string
  ---@param project string
  local function library_first(text, library, project)
    local first = text:find(library, 1, true)
    local second = text:find(project, 1, true)
    test.ok(first and second and first < second, text)
  end

  test.test("keeps a library function ahead of a project stub", function(ctx)
    local stub = ctx.root .. PATHSEP .. "vendor.phpstub"
    local path = ctx.root .. PATHSEP .. "caller.php"
    write(
      stub,
      [=[<?php
/** Project analysis stub. */
function str_replace($search, $replace, $subject, &$count = null) {}
]=]
    )
    write(path, "<?php\nnamespace Example;\n\n")
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    local ac = slp.hints.autocomplete
    ---@param items table[]
    local function check(items)
      local count = 0
      for _, item in ipairs(items) do
        if item.text == "str_replace" then
          count = count + 1
          if item.onhover then item.onhover(1, item) end
          library_first(item.desc, "array|string $search", "vendor.phpstub:3")
          test.contains(item.desc, "Replace all occurrences")
          test.contains(item.desc, "Project analysis stub.")
        end
      end
      test.equal(count, 1)
    end
    doc:set_selection(3, 1)
    core.root_view:on_text_input("str_")
    check(ac.map.slp.items)
    core.root_view:on_text_input("repl")
    check(ac.map.slp.items)
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[3], "str_replace\n")
    run("complete")
    check(ac.map_manually.slp.items)
    ac.close()
    core.root_view:on_text_input("(")
    local rows = slp.hints.rows
    test.contains(rows[1].parameter, "array|string $search")
    test.contains(rows[2].text, "The value being searched for")
    test.contains(rows[#rows].text, "vendor.phpstub:3")
    doc:set_selection(3, 5)
    run("show-symbol-info")
    test.contains(slp.hints.rows[1].text, "array|string $search")
    run("show-symbol-info-in-tab")
    local tab = core.active_view
    library_first(tab:get_text(), "array|string $search", "vendor.phpstub:3")
    close_tab(tab)
    run("goto-definition")
    test.equal(core.active_view.doc.abs_filename, stub)
    test.equal(core.active_view.doc:get_selection(), 3)
  end)

  test.test(
    "combines matching members and respects local shadowing",
    function(ctx)
      ctx.doc:insert(
        1,
        1,
        [=[function math.abs(custom) end
math.ab
local function print(private) end
pri
]=]
      )
      ready_file(ctx.path)
      await(
        function()
          return workspace.index.files[ctx.path].change_id
            == ctx.doc:get_change_id()
        end
      )
      ctx.doc:set_selection(2, #ctx.doc.lines[2])
      run("complete")
      library_first(suggestions().abs.desc, "Get the absolute value.", "custom")
      ctx.doc:set_selection(4, #ctx.doc.lines[4])
      run("complete")
      local desc = suggestions().print.desc
      test.contains(desc, "private")
      test.is_nil(desc:find("standard output", 1, true))
    end
  )

  test.test("keeps unrelated namespaced functions separate", function(ctx)
    local path = ctx.root .. PATHSEP .. "namespaced.php"
    write(
      path,
      [=[<?php
namespace Demo;
function str_replace($custom) {}
str_repl
]=]
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    doc:set_selection(4, #doc.lines[4])
    run("complete")
    local desc = suggestions().str_replace.desc
    test.contains(desc, "$custom")
    test.is_nil(desc:find("Built-ins", 1, true))
  end)

  test.test(
    "keeps PHP date() separate from $date as the prefix grows",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "caller.php"
      local other = ctx.root .. PATHSEP .. "calendar.php"
      write(
        other,
        [=[<?php
namespace Calendar;
$date = 1;
$databaseSecret = 2;
function date($custom) {}
class Entry {
    public $date;
    function date() {}
}
]=]
      )
      write(
        path,
        [=[<?php
namespace App;
da
function render($date) {
    date
    $da
}
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      test.ok(workspace.index.files[other].reader)
      local ac = slp.hints.autocomplete
      ---Reject inaccessible symbols in the current completion list.
      local function check()
        local items = suggestions()
        test.is_nil(items.databaseSecret)
        local item = items.date
        if item.onhover then item.onhover(1, item) end
        test.contains(item.desc, "Format a Unix timestamp")
        test.is_nil(item.desc:find("calendar.php", 1, true))
      end
      doc:set_selection(3, 3)
      run("complete")
      check()
      core.root_view:on_text_input("te")
      check()
      ac.close()
      doc:set_selection(5, #doc.lines[5])
      run("complete")
      check()
      ac.close()
      core.root_view:on_text_input("(")
      test.contains(slp.hints.rows[1].text, "string $format")
      doc:set_selection(5, 7)
      run("show-symbol-info")
      test.contains(slp.hints.rows[1].text, "string $format")
      run("goto-definition")
      test.contains(
        core.active_view.doc.abs_filename,
        "stdlib" .. PATHSEP .. "date.php"
      )
      run("go-back")
      doc:set_selection(6, #doc.lines[6])
      run("complete")
      local item = suggestions().date
      test.equal(item.info, "Parameter")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[6], "    $date\n")
      doc:set_selection(6, 8)
      run("goto-definition")
      test.equal(doc:get_selection(), 4)
    end
  )

  test.test(
    "honors an explicit PHP function import over a global builtin",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "caller.php"
      local other = ctx.root .. PATHSEP .. "calendar.php"
      write(other, "<?php\nnamespace Calendar;\nfunction date($custom) {}\n")
      write(
        path,
        [=[<?php
namespace App;
use function Calendar\date;
use function Calendar\date as calDate;
date
calDate
\date
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      for line, name in ipairs { "date", "calDate" } do
        doc:set_selection(line + 4, #doc.lines[line + 4])
        run("complete")
        local desc = suggestions()[name].desc
        test.contains(desc, "$custom")
        test.is_nil(desc:find("Format a Unix timestamp", 1, true))
        slp.hints.autocomplete.close()
        run("goto-definition")
        test.equal(core.active_view.doc.abs_filename, other)
        test.equal(core.active_view.doc:get_selection(), 3)
        run("go-back")
      end
      doc:set_selection(7, #doc.lines[7])
      run("complete")
      test.contains(suggestions().date.desc, "Format a Unix timestamp")
    end
  )

  for _, case in ipairs {
    { "pl", "my $value = 1;\nsub validate {}" },
    { "ps1", "$value = 1\nfunction validate() {}" },
    { "scss", "$value: 1px;\n$validate: 2px;" },
  } do
    test.test(
      "keeps sigiled variables out of bare " .. case[1] .. " names",
      function(ctx)
        local path = ctx.root .. PATHSEP .. "variables." .. case[1]
        write(path, case[2] .. "\n$val\nva\n")
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        ready_file(path)
        doc:set_selection(3, #doc.lines[3])
        run("complete")
        test.ok(suggestions().value)
        slp.hints.autocomplete.close()
        doc:set_selection(4, #doc.lines[4])
        run("complete")
        local matches = slp.hints.autocomplete.map_manually.slp
            and suggestions()
          or {}
        test.is_nil(matches.value)
        if case[1] ~= "scss" then test.ok(matches.validate) end
      end
    )
  end

  test.test(
    "jumps from a read after conditional writes to a static local",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "Site.php"
      write(
        path,
        [[<?php
class Site {
    static $site;
    static function current(): string {
        static $site;
        if (!$site) {
            $site = "default";
        }
        return $site;
    }
    function another() {
        static $first = [1, 2], $site = 3;
        $site = $first;
        return $site;
    }
}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path, 20)
      for _, pair in ipairs { { 9, 5 }, { 14, 12 } } do
        doc:set_selection(pair[1], 19)
        run("goto-definition")
        local line, col = doc:get_selection()
        test.equal(line, pair[2])
        test.equal(col, (doc.lines[line]:find("site")))
      end
    end
  )

  for _, case in ipairs {
    { "sh", "cp ", "--ar", "--archive", "gnu", "-P" },
    { "sh", "cd ", "-", "-P", "symbolic", "/d" },
    { "sh", "cd ", "--", "--help", "help", "-L" },
    { "sh", "echo 'a | b' && read ", "-r", "-r", "backslash", "-L" },
    { "fish", "cd ", "--", "--dereference", "symbolic", "-@" },
    { "zsh", "cd ", "-", "-q", "hooks", "-@" },
    { "sh", "#!/bin/sh\ncd ", "-", "-L", "logical", "--help" },
    { "bat", "@CD ", "/", "/d", "drive", "-P" },
    { "ps1", "Get-ChildItem ", "-rec", "-Recurse", "child items", "-Raw" },
    { "tcl", "puts ", "-no", "-nonewline", "newline", "-nocase" },
  } do
    test.test(
      "offers command arguments for " .. case[2] .. case[3] .. " in " .. case[1],
      function(ctx)
        local path = ctx.root .. PATHSEP .. "script." .. case[1]
        write(path, case[2] .. "\n")
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        ready_file(path, 20)
        local row = #doc.lines
        doc:set_selection(row, #doc.lines[row])
        core.root_view:on_text_input(case[3])
        local choices = suggestions()
        test.ok(choices[case[4]], case[4])
        test.is_nil(choices[case[6]])
        test.ok(
          choices[case[4]].desc:lower():find(case[5], 1, true),
          choices[case[4]].desc
        )
        if case[3] == "-no" or case[3] == "-rec" then
          test.ok(command.perform("autocomplete:complete"))
          test.equal(doc.lines[1], case[2] .. case[4] .. "\n")
        end
      end
    )
  end

  test.test("shows command usage without call parentheses", function(ctx)
    local path = ctx.root .. PATHSEP .. "usage.sh"
    write(path, 'cd\ncd -L -\ncd -- -\n# cd -\ncd "-\n')
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    doc:set_selection(1, 3)
    run("complete")
    local cd = suggestions().cd
    test.ok(cd.desc:find("cd [-L", 1, true), cd.desc)
    test.equal(cd.info, "Command")
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[1], "cd\n")
    doc:set_selection(2, #doc.lines[2])
    run("show-signature")
    test.contains(slp.hints.rows[1].text, "cd [-L")
    slp.hints:hide_floating()
    doc:set_selection(2, #doc.lines[2])
    run("complete")
    test.is_nil(suggestions()["-L"])
    test.ok(suggestions()["-P"])
    for i = 3, 5 do
      slp.hints.autocomplete.close()
      doc:set_selection(i, #doc.lines[i])
      run("complete")
      local active = slp.hints.autocomplete.map_manually.slp
      test.not_ok(active and suggestions()["-P"])
    end
  end)

  for _, ext in ipairs { "sh", "bat", "ps1" } do
    test.test(
      "learns CLI spelling from project scripts in " .. ext,
      function(ctx)
        local path = ctx.root .. PATHSEP .. "commands." .. ext
        local flag = ext == "bat" and "/" or "--"
        write(
          ctx.root .. PATHSEP .. "other." .. ext,
          "sampletool setup "
            .. flag
            .. "prefix=dir\nsampletool run "
            .. flag
            .. "verbose\n"
        )
        write(path, "sampletool \nsampletool \n")
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        ready_file(path)
        doc:set_selection(1, #doc.lines[1])
        core.root_view:on_text_input("s")
        test.ok(suggestions().setup.desc:find("other.", 1, true))
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[1], "sampletool setup\n")
        doc:set_selection(2, #doc.lines[2])
        core.root_view:on_text_input("setup " .. flag)
        test.ok(suggestions()[flag .. "prefix"])
        test.is_nil(suggestions()[flag .. "verbose"])
        test.is_nil(suggestions()[flag .. "prefix=dir"])
      end
    )
  end

  test.test(
    "completes personal command groups with scoped flags and replaces suffixes",
    function(ctx)
      local dir = workspace.libraries.interface_root
        .. PATHSEP
        .. "sh"
        .. PATHSEP
        .. "build"
      assert(common.mkdirp(dir))
      write(
        dir .. PATHSEP .. "tool.api",
        [[--- Build the project.
---@function sampletool
---@syntax sampletool command [options]
---@option --help Show usage.
---@subcommand setup Configure the build.
---@option --prefix Choose an installation directory.
---@subcommand compile Build targets.
---@option --verbose Show compiler invocations.
]]
      )
      local path = ctx.root .. PATHSEP .. "usage.sh"
      write(path, "sampletool setup --preBAD=value\nsampletool s\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(2, #doc.lines[2])
      run("complete")
      test.contains(suggestions().setup.desc, "Configure the build.")
      test.is_nil(suggestions().compile)
      slp.hints.autocomplete.close()
      doc:set_selection(1, (doc.lines[1]:find("BAD")))
      run("complete")
      test.contains(suggestions()["--prefix"].desc, "installation directory")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "sampletool setup --prefix=value\n")
      doc:set_selection(1, (doc.lines[1]:find("prefix")))
      run("complete")
      test.ok(suggestions()["--help"])
      test.is_nil(suggestions()["--verbose"])
    end
  )

  test.test(
    "completes commands and their options inside substitutions",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "loop.sh"
      write(
        path,
        [=[
SYSTEM_OS=linux
for test in $(BAD) ; do
  echo "$(cp )"
  echo "$(printf x | )"
  echo "$(())"
  echo '$(unfinished'
done
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local executable = ctx.root .. PATHSEP .. "systemctl"
      workspace.commands = {
        names = { s = { systemctl = executable } },
        next_check = math.huge,
      }
      doc:set_selection(2, (doc.lines[2]:find("BAD")))
      core.root_view:on_text_input("system")
      local names = suggestions()
      test.contains(names.systemctl.desc, executable)
      test.equal(names.systemctl.info, "Command")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "for test in $(systemctl) ; do\n")
      doc:set_selection(3, (doc.lines[3]:find(")", 1, true)))
      core.root_view:on_text_input("--arc")
      test.contains(suggestions()["--archive"].desc, "GNU")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], '  echo "$(cp --archive)"\n')
      run("show-signature")
      test.contains(slp.hints.rows[1].text, "cp [-fip]")
      slp.hints:hide_floating()
      doc:set_selection(4, (doc.lines[4]:find(")", 1, true)))
      core.root_view:on_text_input("s")
      test.ok(suggestions().systemctl)
      slp.hints.autocomplete.close()
      doc:set_selection(5, (doc.lines[5]:find(")", 1, true)))
      core.root_view:on_text_input("system")
      local active = slp.hints.autocomplete.map_manually.slp
      test.not_ok(active and suggestions().systemctl)
    end
  )

  for _, case in ipairs {
    { "ps1", 'Write-Host "$(Get-ChildItem ', "-rec", "-Recurse", ')"' },
    { "tcl", 'puts "[puts ', "-no", "-nonewline", ']"' },
    { "sh", "echo `cp ", "--arc", "--archive", "`" },
  } do
    test.test(
      "keeps delimiters around an embedded command in " .. case[1],
      function(ctx)
        local path = ctx.root .. PATHSEP .. "nested." .. case[1]
        write(path, case[2] .. case[5] .. "\n")
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        ready_file(path, 20)
        doc:set_selection(1, #case[2] + 1)
        core.root_view:on_text_input(case[3])
        test.ok(suggestions()[case[4]])
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[1], case[2] .. case[4] .. case[5] .. "\n")
      end
    )
  end

  test.test(
    "mixes PATH commands with declarations at the start of a command",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "names.sh"
      write(path, "mylocal() { echo ok; }\nmyvar=42\ntrue && \n\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local bin = ctx.root .. PATHSEP .. "bin" .. PATHSEP
      workspace.commands = {
        names = { m = { mylocal = bin .. "mylocal", mytool = bin .. "mytool" } },
        next_check = math.huge,
      }
      doc:set_selection(3, #doc.lines[3])
      core.root_view:on_text_input("m")
      local items = suggestions()
      test.ok(items.myvar)
      test.ok(items.mylocal)
      test.not_ok(items.mylocal.desc:find("PATH", 1, true))
      test.contains(items.mytool.desc, bin .. "mytool")
      test.equal(items.mytool.info, "Command")
      core.root_view:on_text_input("yt")
      run("complete")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], "true && mytool\n")
      doc:set_selection(4, 1)
      core.root_view:on_text_input("cp")
      run("complete")
      test.contains(suggestions().cp.desc, "cp [-fip]")
      test.contains(suggestions().cp.desc, "Copy a file")
      test.equal(suggestions().cp.info, "Command")
    end
  )

  test.test(
    "discovers installed completions lazily and scopes their switches",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "tool.sh"
      local prefix = ctx.root .. PATHSEP
      local dest = prefix
        .. table.concat({ "share", "zsh", "site-functions" }, PATHSEP)
      assert(common.mkdirp(dest))
      write(
        dest .. PATHSEP .. "_mockslptool",
        [[
_mockslptool-launch () {
  '--dry-run[Print the plan]'
}
_mockslptool-report () {
  '--json[Use structured output]'
}
main_commands=(
  launch:'Start a task'
  report:'Show results'
)
]]
      )
      write(
        path,
        "mockslptool \nmockslptool -C dir launch \nmockslptool report \n"
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      workspace.commands = {
        names = {
          m = {
            mockslptool = prefix .. "bin" .. PATHSEP .. "mockslptool",
          },
        },
        next_check = math.huge,
      }
      doc:set_selection(1, #doc.lines[1])
      core.root_view:on_text_input("l")
      await(
        function()
          return slp.hints.autocomplete.map_manually.slp
            and suggestions().launch
            and suggestions().launch.desc:find("Start a task", 1, true)
        end
      )
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "mockslptool launch\n")
      for i, flag in ipairs { "--dry-run", "--json" } do
        doc:set_selection(i + 1, #doc.lines[i + 1])
        core.root_view:on_text_input("--")
        test.ok(suggestions()[flag])
        test.is_nil(suggestions()[i == 1 and "--json" or "--dry-run"])
        slp.hints.autocomplete.close()
      end
    end
  )

  test.test(
    "uses static completion data without evaluating expressions",
    function()
      local parser = require "plugins.slp.languages.sh.completions"
      local groups = parser.parse(
        [[
subcommands=(
  setup
  $(do_something)
)
_tool-setup() {
  longopts=(
    prefix
    $expansion
  )
}
]],
        "tool"
      )
      test.ok(groups.setup.options["--prefix"])
      test.is_nil(groups.setup.options["--expansion"])
      test.is_nil(groups.do_something)
    end
  )

  test.test(
    "reports a rebuild and completes a typed method on an imported module field",
    function(ctx)
      local folder = ctx.root .. PATHSEP .. "core"
      assert(system.mkdir(folder))
      local style = folder .. PATHSEP .. "style.lua"
      local api = ctx.root .. PATHSEP .. "renderer.lua"
      write(
        style,
        [[local style = {}
style.font = renderer.font.load("font.ttf", 15)
style.big_font = style.font:copy(46)
return style
]]
      )
      write(
        api,
        [[renderer = {}
---@class renderer.font
renderer.font = {}
---@return renderer.font
function renderer.font.load(path, size) end
---@return renderer.font
function renderer.font:copy(size) end
---Measure the text in pixels.
---@return number
function renderer.font:get_width(text) end
]]
      )
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [[local style = require "core.style"
style.font
style.big_font
style.font:get_width("abc")
]]
      )
      run("rebuild-index")
      local item = core.status_view:get_item("slp:index")
      test.ok(item:predicate())
      test.contains(item:get_item()[2], "Rebuilding Lua")
      test.contains(item:get_item()[2], "Queued")
      await(function() return not workspace.rebuilding end)
      test.not_ok(item:predicate())
      local stats = workspace:stats()
      test.equal(stats.cached, 0)
      local message = core.log_items[#core.log_items].text
      test.contains(message, "Rebuilt Lua")
      test.contains(message, stats.files .. " files")
      test.contains(message, "0 failed")
      test.ok(workspace.index.files[style].reader)
      test.ok(workspace.index.files[api].reader)
      for line = 2, 3 do
        doc:set_selection(line, #doc.lines[line])
        core.root_view:on_text_input(":")
        local items = suggestions()
        test.ok(items.copy)
        test.contains(items.get_width.desc, "Measure the text in pixels.")
        slp.hints.autocomplete.close()
      end
      doc:set_selection(4, 17)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, api)
      test.equal(core.active_view.doc:get_selection(), 10)
      run("go-back")
    end
  )

  test.test(
    "completes annotation-only Lua classes through indexed union results",
    function(ctx)
      local api = ctx.root .. PATHSEP .. "renderer.lua"
      write(
        api,
        [[renderer = {}
renderer.font = {}
---Metadata returned by the reader.
---@class renderer.font.metadata
---@field public family string?
---@field public id string?
---The flag can be missing.
---@field public monospace boolean
---@field private internals number

---@class other.metadata
---@field wrong string

---@param font_or_path renderer.font | string
---@return renderer.font.metadata | renderer.font.metadata[] | nil
---@return string? errmsg
function renderer.font.get_metadata(font_or_path) end
]]
      )
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [[local renderer = require "renderer"
local meta, err = renderer.font.get_metadata(path)
meta.
renderer.font.get_metadata(path).
local group = renderer.font.get_metadata(fonts) or {}
group[1].
meta.monospace
err.
---@type renderer.font.metadata
local selected
selected.
]]
      )
      workspace:rebuild()
      await(
        function() return not workspace.scan and workspace.index.files[api] end
      )
      test.ok(workspace.index.files[api].reader)
      local ac = slp.hints.autocomplete
      for _, line in ipairs { 3, 4, 6, 11 } do
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        local items = suggestions()
        test.ok(items.id and items.family and items.monospace)
        test.is_nil(items.public)
        test.is_nil(items.wrong)
        test.is_nil(items.internals)
        test.contains(items.monospace.desc, "The flag can be missing.")
        test.contains(items.family.desc, "string?")
        ac.close()
      end
      doc:set_selection(8, #doc.lines[8])
      run("complete")
      if ac.map_manually.slp then test.is_nil(suggestions().monospace) end
      ac.close()
      doc:set_selection(7, 8)
      run("goto-definition")
      local target = core.active_view.doc
      test.equal(target.abs_filename, api)
      local line, col = target:get_selection()
      test.equal(line, 8)
      test.equal(col, target.lines[line]:find("monospace"))
      run("go-back")
      doc:set_selection(9, 28)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, api)
      test.equal(core.active_view.doc:get_selection(), 4)
    end
  )

  test.test(
    "offers documented Lua literal choices only in the matching argument",
    function(ctx)
      local api = ctx.root .. PATHSEP .. "choices.lua"
      write(
        api,
        [=[---@alias Side
---| '"left"' # Left edge
---| '"right"' # Right edge

---@enum (key) Mode
local modes = { OPEN = 1, CLOSED = 2 }

---@param side Side
---@param mode Mode
function align(side,mode) end
]=]
      )
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [=[align("le")
align("right", "OP")
local word="le"
-- align("le")
]=]
      )
      workspace:rebuild()
      await(
        function() return not workspace.scan and workspace.index.files[api] end
      )
      local ac = slp.hints.autocomplete
      doc:set_selection(1, 10)
      run("complete")
      test.contains(suggestions().left.desc, "Left edge")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], 'align("left")\n')
      ac.close()
      doc:set_selection(2, 19)
      run("complete")
      test.ok(suggestions().OPEN)
      test.is_nil(suggestions().left)
      ac.close()
      for _, line in ipairs { 3, 4 } do
        doc:set_selection(line, doc.lines[line]:find('le"') + 2)
        run("complete")
        test.is_nil(ac.map_manually.slp)
      end
    end
  )

  -- Type into unsaved comments before the live index has caught up.
  test.test(
    "completes a Lua annotation, live parameter and type in sequence",
    function(ctx)
      local doc = ctx.doc
      ---@param value string
      local function type_text(value)
        for ch in value:gmatch(".") do
          core.root_view:on_text_input(ch)
        end
      end
      doc:insert(1, 1, "---\nlocal function split_lines(text, width) end\n")
      doc:set_selection(1, 4)
      type_text("@")
      local desc = suggestions().param.desc
      test.contains(desc, "```lua")
      test.contains(desc, "---@param text string")
      test.contains(desc, "function split_lines(text)")
      type_text("par")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "---@param\n")
      type_text(" ")
      local items = suggestions()
      test.ok(items.text and items.width)
      test.ok(items.text.data.rank > items.width.data.rank)
      test.is_nil(items.calculateArea)
      type_text("te")
      test.is_nil(suggestions().width)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "---@param text\n")
      type_text(" str")
      test.ok(suggestions().string)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "---@param text string\n")
      doc:insert(2, 1, "---@param \n")
      doc:set_selection(2, #doc.lines[2])
      run("complete")
      test.is_nil(suggestions().text)
      test.ok(suggestions().width)
    end
  )

  test.test(
    "accepts a PHPDoc variable without duplicating its sigil or suffix",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "example.php"
      write(
        path,
        [[<?php
/**
 * @param string $tXX Text to split.
 */
function split(string $text): int {}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(3, (doc.lines[3]:find("XX")))
      ready_file(path)
      core.root_view:on_text_input("e")
      local items = suggestions()
      test.ok(items["$text"])
      test.contains(items["$text"].desc, "function split")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], " * @param string $text Text to split.\n")
      local _, col = doc:get_selection()
      test.equal(col, (doc.lines[3]:find(" Text to split")))
    end
  )

  test.test(
    "resolves named meta imports, completes types and follows source locations",
    function(ctx)
      local api = ctx.root .. PATHSEP .. "interface.lua"
      local impl = ctx.root .. PATHSEP .. "impl.lua"
      write(impl, "-- Actual implementation\nlocal function open() end\n")
      write(
        api,
        [[---@meta example.io

---@class example.File
---@field public filename string

local ops = {}
---@source impl.lua:2:16
---@return example.File
function ops.open() end
return ops
]]
      )
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [[---@module "example.io"
local fs
fs.open().
---@type example.Fi
---@field public file example.Fi
---@param v example.File example.Fi
fs.open()
--- ordinary example.Fi
---@par
]]
      )
      workspace:rebuild()
      await(
        function() return not workspace.scan and workspace.index.files[api] end
      )
      local ac = slp.hints.autocomplete
      ---@param line integer
      local function at(line)
        ac.close()
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        return ac.map_manually.slp and suggestions() or {}
      end
      test.ok(at(3).filename)
      test.ok(at(4)["example.File"])
      test.ok(at(5)["example.File"])
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[5], "---@field public file example.File\n")
      test.is_nil(at(6)["example.File"])
      test.is_nil(at(8)["example.File"])
      test.ok(at(9).param)
      ac.close()
      doc:set_selection(7, 5)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, impl)
      local line, col = core.active_view.doc:get_selection()
      test.equal(line, 2)
      test.equal(col, 16)
    end
  )

  test.test(
    "completes an imported table from local writes and other modules",
    function(ctx)
      local base = ctx.root .. PATHSEP .. "options.lua"
      write(
        base,
        [[local options = {}
---@type table
options.plugins = {}
return options
]]
      )
      local extension = ctx.root .. PATHSEP .. "extension.lua"
      write(
        extension,
        [[local options = require "options"
---@class options.plugins.files
---Default width in pixels.
---@field width number
---@field side "left"|"right" Dock location.
options.plugins.files = merge({ width = 300 }, options.plugins.files)
other.plugins.intruder = {}
other.plugins.files.wrong = true
local files = {}
function files.refresh() end
return files
]]
      )
      local path = ctx.root .. PATHSEP .. "settings.lua"
      write(
        path,
        [[local options = require "options"
---@class options.plugins.updater
---@field enabled boolean Install updates.
options.plugins.updater = merge({enabled = true, panel = {caption = "Options"}}, options.plugins.updater)
options.plugins.
options.plugins.updater.
options.plugins.files.
local prefs = require "options"
local addons = prefs.plugins
addons.
---@type options.plugins.files
local dock
dock.
options.plugins.files.width
options.plugins.updater.panel.
---@class options.plugins.report
---@field summary string Report title.
options.plugins.report = build({source = "data"})
options.plugins.report.
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(path)
      local ac = slp.hints.autocomplete
      ---@param line integer
      local function at(line)
        ac.close()
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        return suggestions()
      end
      for _, line in ipairs { 5, 10 } do
        local items = at(line)
        test.ok(items.updater and items.files)
        test.is_nil(items.insert)
        test.is_nil(items.sort)
        test.is_nil(items.intruder)
      end
      local updater = at(6)
      test.ok(updater.enabled)
      test.is_nil(updater.width)
      test.ok(updater.panel)
      test.ok(at(15).caption)
      local report = at(19)
      test.ok(report.summary)
      test.is_nil(report.source)
      for _, line in ipairs { 7, 13 } do
        local files = at(line)
        test.contains(files.width.desc, "Default width in pixels.")
        test.contains(files.side.desc, "Dock location.")
        test.is_nil(files.refresh)
        test.is_nil(files.wrong)
      end
      ac.close()
      doc:set_selection(14, #doc.lines[14] - 2)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, extension)
      test.equal(core.active_view.doc:get_selection(), 4)
    end
  )

  test.test(
    "keeps table values distinct from the Lua table library",
    function(ctx)
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [[---@type table
local items = { title = "Menu", nested = { size = 2 } }
items.
items.nested.
---@type table
local empty = {}
empty.
table.
---@type table
local table = { rows = 2 }
table.
]]
      )
      await(
        function()
          return workspace.index.files[ctx.path].change_id
            == doc:get_change_id()
        end
      )
      local ac = slp.hints.autocomplete
      ---@param line integer
      local function at(line)
        ac.close()
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        return ac.map_manually.slp and suggestions() or {}
      end
      local items = at(3)
      test.ok(items.title and items.nested)
      test.is_nil(items.move)
      test.ok(at(4).size)
      test.is_nil(at(7).sort)
      test.ok(at(8).sort)
      local shadow = at(11)
      test.ok(shadow.rows)
      test.is_nil(shadow.sort)
    end
  )

  test.test(
    "uses the full path for additions to an external table",
    function(ctx)
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [[local cfg = require "external.settings"
cfg.views.localView = { active = true }
another.views.foreignView = {}
cfg.views.
cfg.views.localView.
]]
      )
      await(
        function()
          return workspace.index.files[ctx.path].change_id
            == doc:get_change_id()
        end
      )
      doc:set_selection(4, #doc.lines[4])
      run("complete")
      test.ok(suggestions().localView)
      test.is_nil(suggestions().foreignView)
      slp.hints.autocomplete.close()
      doc:set_selection(5, #doc.lines[5])
      run("complete")
      test.ok(suggestions().active)
    end
  )

  test.test(
    "typing an imported alias queries both project and library indexes safely",
    function(ctx)
      local source = ctx.root .. PATHSEP .. "helper.lua"
      write(source, "local M = {}\nfunction M.transform() end\nreturn M\n")
      write(
        ctx.root .. PATHSEP .. "client.lua",
        'local helperAlias = require "helper"\n\n'
      )
      local doc = core.open_doc(ctx.root .. PATHSEP .. "client.lua")
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(doc.abs_filename)
      doc:set_selection(2, 1)
      core.root_view:on_text_input("helperAl")
      local ac = slp.hints.autocomplete
      test.ok(suggestions().helperAlias)
      ac.close()
      run("complete")
      test.ok(suggestions().helperAlias)
      ac.close()
      core.root_view:on_text_input("ias.")
      run("complete")
      test.ok(suggestions().transform)
    end
  )

  test.test(
    "lists file locals in source order without exporting them",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "generator.lua"
      write(
        path,
        [[local core = require "core"
local common = require "core.common"
local process = require "process"
local Interfaces = require "plugins.slp.libraries.interfaces"
local Scanner = require "plugins.slp.scanners.scanner"
local tools = common.dirname("tools/generator.lua")
local root = common.dirname(tools)
local storage = dofile(root .. "/index/storage.lua")
local generator = { tools = tools, languages = root .. "/languages" }
function generator.main(fn)
  local nested = fn()
end
do
  local inside = true
end
local left, right = 1, 2
local function identity(entry) return entry end
do
  local unfinished = true
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      local panel = slp.outline
      panel:set_docked(true)
      ---@param rows table[]
      local function check(rows)
        local names = {}
        for _, row in ipairs(rows) do
          names[#names + 1] = row.name
        end
        test.equal(
          table.concat(names, " "),
          "core common process Interfaces Scanner tools root storage generator left right identity"
        )
        test.equal(rows[9].data.line, 9)
        test.equal(#rows[9].childs, 3)
        test.equal(rows[9].childs[3].name, "main")
        test.equal(rows[6].data.kind, "local")
        test.is_nil(workspace.index.names.storage)
      end
      workspace:rebuild()
      ready_file(path)
      panel:refresh()
      check(panel.tree.items)
      local disk = workspace.sessions.Lua.disk[path]
      check(panel.items(disk.tags, disk.locals))
      panel.tree:on_item_click(panel.tree.items[8], "left")
      local line, col = doc:get_selection()
      test.equal(line, 8)
      test.equal(col, 7)
      workspace.options.symbols_order = "fuzzy"
      run("view-document-symbols")
      core.root_view:on_text_input("Interfaces")
      test.equal(panel.tree.selected_item.data.line, 4)
      test.ok(keymap.on_key_pressed("return"))
      test.equal(doc:get_selection(), 4)
    end
  )

  test.test(
    "resolves a qualified documented type to its differently named Lua binding",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "ui.lua"
      write(
        path,
        [[---@class app.Widget
local WidgetImpl = {}
---@param element app.Widget WidgetImpl is the local binding
local function render(element) end
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(3, 25)
      run("show-symbol-info")
      test.ok(slp.hints.floating_visible)
      test.contains(slp.hints.rows[1].text, "WidgetImpl")
      slp.hints:hide_floating()
      run("goto-definition")
      test.equal(doc:get_selection(), 2)
      doc:set_selection(3, 36)
      run("show-symbol-info")
      test.not_ok(slp.hints.floating_visible)
    end
  )

  test.test(
    "lists both AngelScript exception functions and jumps to throw",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "exception.as"
      write(
        path,
        [[/// Raise an exception.
void throw(const string &in exception);
/// Return the last error.
string getExceptionInfo();
void run() { throw("invalid input"); }
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local panel = slp.outline
      panel:set_docked(true)
      panel:refresh()
      ---@param rows table[]
      local function check(rows)
        test.equal(#rows, 3)
        test.equal(rows[1].name, "throw")
        test.equal(rows[1].data.signature, "(const string &in exception)")
        test.contains(rows[1].data.documentation, "Raise an exception.")
        test.equal(rows[2].name, "getExceptionInfo")
        test.equal(rows[3].name, "run")
      end
      check(panel.tree.items)
      check(panel.items(workspace.sessions.AngelScript.disk[path].tags))
      panel.tree:on_item_click(panel.tree.items[1], "left")
      local line, col = doc:get_selection()
      test.equal(line, 2)
      test.equal(col, 6)
      doc:set_selection(5, 15)
      run("goto-definition")
      test.equal(core.active_view.doc, doc)
      test.equal(doc:get_selection(), 2)
    end
  )

  test.test(
    "hover ignores comment prose and recognizes AngelScript handle returns",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "socket.as"
      write(
        path,
        [[
/// A socket for network connections.
class socket {
  /// Close the socket.
  int close();
  socket@ accept(int64 timeout = 0);
  /* socket
     socket */ socket@ peer;
}
]]
      )
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      ready_file(path)
      local tags = {}
      for _, tag in ipairs(workspace.index.files[path].tags) do
        tags[tag.name] = tag
      end
      test.equal(tags.accept.kind, "prototype")
      test.equal(tags.accept.typeref, "socket")
      test.equal(tags.peer.typeref, "socket")
      test.equal(tags.accept.scope, "socket")
      test.is_nil(tags.timeout)

      local hints = slp.hints
      ---Check tooltip visibility at an editor position.
      ---@param line integer
      ---@param col integer
      ---@param visible boolean
      local function hover(line, col, visible)
        hints:hide_floating()
        local x, y = view:get_line_screen_position(line, col)
        hints:info(view, { x = x, y = y + 1 })
        test.equal(hints.floating_visible, visible)
      end
      hover(2, 9, true)
      hover(1, 8, false)
      hover(3, 19, false)
      hover(6, 8, false)
      hover(7, 7, false)
      hover(7, 18, true)
      hints:hide_floating()
      doc:set_selection(3, 17, 3, 23)
      run("show-symbol-info")
      test.not_ok(hints.floating_visible)
    end
  )

  test.test(
    "symbol info accepts only the type spans of documentation comments",
    function(ctx)
      for _, spec in ipairs {
        {
          "lua",
          "Widget = {}",
          "---@param item table<string, Widget[]> Widget example",
          "-- Widget",
        },
        {
          "php",
          "<?php class Widget {}",
          "/** @param ?Widget|int $item Widget example */",
          "// Widget",
        },
        {
          "js",
          "class Widget {}",
          "/** @param {Widget[]} items Widget example */",
          "// Widget",
        },
        {
          "ts",
          "class Widget {}",
          "/** @return {Widget} Widget example */",
          "// Widget",
        },
      } do
        local path = ctx.root .. PATHSEP .. "comments." .. spec[1]
        write(path, spec[2] .. "\n" .. spec[3] .. "\n" .. spec[4] .. "\n")
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        ready_file(path)
        ---@param line integer
        ---@param start integer
        local function info(line, start)
          slp.hints:hide_floating()
          doc:set_selection(
            line,
            doc.lines[line]:find("Widget", start, true) + 2
          )
          run("show-symbol-info")
          return slp.hints.floating_visible
        end
        test.ok(info(2, 1), spec[1])
        test.not_ok(info(2, spec[3]:find("Widget") + 1), spec[1])
        test.not_ok(info(3, 1), spec[1])
      end
    end
  )

  test.test(
    "completes documented instructions including dotted mnemonic suffixes",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "vector.riscv.s"
      write(path, "  vadd\n  amoadd.d.aqrl a0, a2, (a1)\n  # vadd.v\nloop: l\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local ac = slp.hints.autocomplete
      doc:set_selection(1, 7)
      core.root_view:on_text_input(".")
      local items = suggestions()
      test.ok(items["vadd.vv"])
      test.ok(items["vadd.vi"])
      test.is_nil(items["fadd.s"])
      core.root_view:on_text_input("v")
      core.root_view:on_text_input("v")
      local exact = suggestions()["vadd.vv"]
      test.contains(exact.desc, "vadd.vv vd, vs2, vs1")
      test.contains(exact.desc, "vadd.vv v8, v24, v16")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "  vadd.vv\n")
      for _, col in ipairs { 9, 13, 16 } do
        doc:set_selection(2, col)
        run("complete")
        local choice = suggestions()["amoadd.d.aqrl"]
        test.contains(choice.desc, "acquire-release")
        test.ok(choice.onselect())
        test.equal(doc.lines[2], "  amoadd.d.aqrl a0, a2, (a1)\n")
        test.equal(select(2, doc:get_selection()), 16)
        ac.close()
      end
      doc:set_selection(3, #doc.lines[3])
      run("complete")
      test.is_nil(ac.map_manually.slp)
      doc:set_selection(4, #doc.lines[4])
      core.root_view:on_text_input("w")
      test.contains(suggestions().lw.desc, "lw a0, 0(a1)")
    end
  )

  test.test(
    "x86 instruction cards include syntax, examples and operand alternatives",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "vector.asm"
      write(path, "mov\n  VADDP\n  vaddps\n  ; mov\n  j\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local ac = slp.hints.autocomplete
      doc:set_selection(1, 4)
      run("complete")
      local item = suggestions().mov
      test.contains(item.desc, "mov r/m32, r32")
      test.contains(item.desc, "mov eax, ecx")
      test.ok(
        item.desc:find("mov eax, ecx", 1, true)
          < item.desc:find("Other operand forms", 1, true)
      )
      test.contains(item.desc, "source into the destination")
      ac.close()
      for _, line in ipairs { 2, 3 } do
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        local items = suggestions()
        test.contains(items.vaddps.desc, "vaddps xmm0, xmm1, xmm2")
        test.contains(items.vaddps.desc, "ymm")
        test.is_nil(items["vadd.vv"])
        ac.close()
      end
      doc:set_selection(4, #doc.lines[4])
      run("complete")
      test.is_nil(ac.map_manually.slp)
      doc:set_selection(5, #doc.lines[5])
      core.root_view:on_text_input("e")
      test.contains(suggestions().je.desc, "equal")
    end
  )

  test.test("V finds module calls and built-in string methods", function(ctx)
    local path = ctx.root .. PATHSEP .. "main.v"
    write(
      path,
      "module main\nimport os\nimport math\nfn run(name string) {\n  os.read_f\n  math.sq\n  name.trim_s\n}\n"
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    for i, word in ipairs { "read_file", "sqrt", "trim_space" } do
      doc:set_selection(i + 4, #doc.lines[i + 4])
      run("complete")
      local item = suggestions()[word]
      test.ok(item, word)
      test.contains(item.desc, word .. "(")
    end
  end)

  -- Variable completion after a sigil must respect the active callable.
  test.test("completes and jumps to PHP foreach keys and values", function(ctx)
    local path = ctx.root .. PATHSEP .. "render.php"
    write(
      path,
      [=[<?php
function render(array $fieldsets) {
    foreach ($fieldsets as $fieldset) {
        echo ;
        foreach ($fieldset as $index => &$val) {
            echo ;
            echo ;
        }
    }
}
]=]
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    for _, case in ipairs {
      { 4, "$fie", "fieldset", 3 },
      { 6, "$in", "index", 5 },
      { 7, "$va", "val", 5 },
    } do
      local line, prefix, name, target = table.unpack(case)
      local col = doc.lines[line]:find(";", 1, true)
      doc:set_selection(line, col)
      core.root_view:on_text_input(prefix)
      local items = suggestions()
      test.ok(items[name], name)
      if line == 4 then test.ok(items.fieldsets) end
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[line]:sub(col), "$" .. name .. ";\n")
      doc:set_selection(line, col + 2)
      run("goto-definition")
      local row, start = doc:get_selection()
      test.equal(row, target)
      test.equal(start, doc.lines[target]:match("%$()" .. name .. "%f[^%w_]"))
    end
  end)

  test.test("limits PHP dollar completion to visible bindings", function(ctx)
    local path = ctx.root .. PATHSEP .. "Form.php"
    write(ctx.root .. PATHSEP .. "other.php", "<?php\n$foreign = 1;\n")
    write(
      path,
      [=[<?php
namespace App;
$outside = 1;
$shared = 2;
class Form {
    public static $count;
    static function generate(array $parameters, array $fieldsets) {
        global $shared, $argc;
        static $previous;
        $localValue = 1;
        echo OLD;
        $future = 2;
        Form::$
    }
    function show() {
        echo $th;
    }
}
echo $;
]=]
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    local ac = slp.hints.autocomplete
    ac.add { name = "slp_test_words", items = { paramExtra = "normal" } }
    doc:set_selection(11, (doc.lines[11]:find("OLD")))
    core.root_view:on_text_input("$")
    ---Verify that the variable prefix restricts the suggestions.
    local function check()
      local items = suggestions()
      test.ok(items.fieldsets and items.parameters and items.localValue)
      test.ok(items.previous and items.shared and items.argc)
      test.ok(items._SERVER and items._REQUEST and items.GLOBALS)
      for _, name in ipairs {
        "outside",
        "foreign",
        "future",
        "argv",
        "this",
        "count",
        "Form",
        "show",
        "generate",
        "echo",
        "STDIN",
        "array_map",
      } do
        test.is_nil(items[name], name)
      end
    end
    check()
    run("complete")
    check()
    core.root_view:on_text_input("param")
    test.ok(command.perform("autocomplete:next"))
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[11], "        echo $parameters;\n")
    doc:set_selection(13, #doc.lines[13])
    run("complete")
    test.ok(suggestions().count)
    test.is_nil(suggestions().parameters)
    doc:set_selection(16, #doc.lines[16] - 1)
    run("complete")
    test.ok(suggestions().this)
    doc:set_selection(19, #doc.lines[19] - 1)
    run("complete")
    local top = suggestions()
    test.ok(top.outside and top.argv)
    test.is_nil(top.this)
    test.is_nil(top.localValue)
    core.root_view:on_text_input("generate")
    test.not_ok(ac.is_open())
  end)

  for _, case in ipairs {
    { "pl", "my $value = 1;\nmy @values;\nmy %vars;", "$", "value", "values" },
    { "pl", "my $value = 1;\nmy @values;", "@", "values", "value" },
    { "pl", "my @values;\nmy %vars;", "%", "vars", "values" },
    { "ps1", "$value = 1\nfunction version() {}", "$", "value", "version" },
    { "scss", "$value: 1px;\n.variant {}", "$", "value", "variant" },
    { "sh", "value=1\nversion() { echo ok; }", "$", "value", "version" },
    { "tcl", "set value 1\nproc version {} {}", "$", "value", "version" },
  } do
    test.test("filters " .. case[3] .. " bindings in " .. case[1], function(ctx)
      local path = ctx.root .. PATHSEP .. "bindings." .. case[1]
      write(path, case[2] .. "\n\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path, 20)
      local line = #doc.lines
      doc:set_selection(line, 1)
      core.root_view:on_text_input(case[3] .. "v")
      local items = suggestions()
      test.ok(items[case[4]])
      test.is_nil(items[case[5]])
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[line], case[3] .. case[4] .. "\n")
    end)
  end

  test.test(
    "PHP global constants, superglobals and stream documentation",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "cli.php"
      write(
        path,
        "<?php\nSTD\nSTDIN\n$_SER\nJSON_THROW\nPHP_VER\n$_REQ\n$_COO\n$_GE\n$_PO\n$_FI\n$_SESS\n$_EN\n$GLOB\n"
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      for i, word in ipairs {
        "STDIN",
        "STDIN",
        "_SERVER",
        "JSON_THROW_ON_ERROR",
        "PHP_VERSION",
        "_REQUEST",
        "_COOKIE",
        "_GET",
        "_POST",
        "_FILES",
        "_SESSION",
        "_ENV",
        "GLOBALS",
      } do
        doc:set_selection(i + 1, #doc.lines[i + 1])
        run("complete")
        local items = suggestions()
        if i == 1 then
          test.ok(items.STDOUT)
          test.ok(items.STDERR)
          test.contains(items.STDIN.desc, "fgets(STDIN)")
          test.contains(items.STDIN.desc, "resource")
        end
        test.ok(items[word], word)
        if word == "_COOKIE" then
          test.ok(command.perform("autocomplete:complete"))
          test.equal(doc.lines[i + 1], "$_COOKIE\n")
        end
      end
    end
  )

  test.test("restricts key suggestions to the actual PHP array", function(ctx)
    local path = ctx.root .. PATHSEP .. "keys.php"
    write(
      path,
      [=[<?php
$method = $_SERVER['REQUEST_M'];
$name = $_SERVER["HTTP_US"];
echo "{$_SERVER['REMOTE_A']}";
echo "$_SERVER[SERVER_N]";
echo $_COOKIE['SERVER_N'];
$_SERVER = ['REPLACED' => true];
echo $_SERVER['RE'];
]=]
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    ---Complete immediately after the specified prefix.
    ---@param line integer
    ---@param prefix string
    local function at(line, prefix)
      local _, last = doc.lines[line]:find(prefix, 1, true)
      doc:set_selection(line, last + 1)
      run("complete")
      return slp.hints.autocomplete.map_manually.slp and suggestions() or {}
    end
    local items = at(2, "REQUEST_M")
    test.contains(items.REQUEST_METHOD.desc, "request method")
    test.is_nil(items.REQUEST_URI)
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[2], "$method = $_SERVER['REQUEST_METHOD'];\n")
    test.ok(at(3, "HTTP_US").HTTP_USER_AGENT)
    test.ok(at(4, "REMOTE_A").REMOTE_ADDR)
    test.ok(at(5, "SERVER_N").SERVER_NAME)
    at(6, "SERVER_N")
    test.ok(not slp.hints.autocomplete.is_open())
    items = at(8, "['RE")
    test.ok(items.REPLACED)
    test.is_nil(items.REQUEST_METHOD)
  end)

  test.test("C3 module and method completions", function(ctx)
    local path = ctx.root .. PATHSEP .. "test.c3"
    write(
      path,
      [[module sample;
import std::io, std::math;
fn void demo(File fileHandle, String input)
{
  math::sq
  file::op
  fileHandle.
  input.
  io::printfn
  std::collections::
  std::math::sq
  math.sq
  std.math::sq
  fileHandle::
}
]]
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    ---@param line integer
    local function at(line)
      doc:set_selection(line, #doc.lines[line])
      run("complete")
      return suggestions()
    end
    local math_items = at(5)
    test.contains(math_items.sqrt.desc, "math::sqrt(9.0)")
    test.contains(math_items.sqrt.desc, "included via")
    test.is_nil(math_items.open)
    local open = at(6).open
    test.contains(open.desc, "File?")
    test.contains(open.desc, "included via")
    local file = at(7)
    test.contains(file.close.desc, "File.close()")
    test.is_nil(file.sqrt)
    local trim = at(8).trim
    test.contains(trim.desc, "String to_trim")
    test.ok(not trim.desc:find("import std", 1, true))
    test.contains(at(9).printfn.desc, "sz?")
    test.ok(at(10).list)
    test.ok(at(11).sqrt)
    for line = 12, 14 do
      doc:set_selection(line, #doc.lines[line])
      run("complete")
      test.is_nil(slp.hints.autocomplete.map_manually.slp)
    end
  end)

  test.test("distinguishes Buzz module, type and factory result", function(ctx)
    local path = ctx.root .. PATHSEP .. "test.buzz"
    write(
      path,
      [[import "buzz:buffer";
buffer\
buffer\Buffer.
buffer\Buffer.init().
buffer.
buffer\Buffer\
buffer.Buffer.
]]
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    ---@param line integer
    local function at(line)
      doc:set_selection(line, #doc.lines[line])
      run("complete")
      if slp.hints.autocomplete.map_manually.slp then return suggestions() end
    end
    test.ok(at(2).Buffer)
    local class = at(3)
    test.ok(class.init and class.fromStr)
    test.is_nil(class.write)
    local value = at(4)
    test.ok(value.write and value.read)
    test.is_nil(value.fromStr)
    for line = 5, 7 do
      test.is_nil(at(line))
    end
  end)

  test.test(
    "offers PHP language constructs with and without a complete spelling",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "keywords.php"
      write(path, "<?php\npri\nprint\nisset\nempty\nunset\n__DIR__\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      for i, word in ipairs {
        "print",
        "print",
        "isset",
        "empty",
        "unset",
        "__DIR__",
      } do
        doc:set_selection(i + 1, #doc.lines[i + 1])
        run("complete")
        local item = suggestions()[word]
        test.ok(item, word)
        test.equal(item.info, i == 6 and "Constant" or "Keyword")
        if word == "print" then test.contains(item.desc, "print $message;") end
      end
    end
  )

  test.test(
    "retains Java overloads, parameter names and Javadoc from source",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "Demo.java"
      write(path, "class Demo { void show(String text) {\n  text.subst\n} }\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(2, #doc.lines[2])
      run("complete")
      local item = suggestions().substring
      test.contains(item.desc, "beginIndex")
      test.contains(item.desc, "IndexOutOfBoundsException")
      local tags = workspace.libraries
        :get(doc).index
        :definitions("substring", path, "String")
      test.equal(#tags, 2)
      for _, tag in ipairs(tags) do
        test.equal(tag.typeref, "String")
        test.equal(tag.parameters[1].name, "beginIndex")
        test.contains(tag.parameters[1].documentation, "inclusive")
      end
    end
  )

  test.test(
    "loads nested user interfaces, caches them and jumps only to source",
    function(ctx)
      local libraries = workspace.libraries
      local root = libraries.interface_root .. PATHSEP .. "lua"
      local first = root .. PATHSEP .. "network" .. PATHSEP .. "clients"
      local second = root .. PATHSEP .. "utils"
      assert(common.mkdirp(first))
      assert(common.mkdirp(second))
      local path = first .. PATHSEP .. "connect.lua"
      local util = second .. PATHSEP .. "tools.lua"
      write(root .. PATHSEP .. "orphan.lua", "function orphanInterface() end\n")
      write(
        first .. PATHSEP .. "README.txt",
        "function unrelatedExtension() end\n"
      )
      write(
        path,
        [[
---@class network.client
local Client = {}

---Send a **message**.
---@param body string Message to deliver.
---@return boolean
function Client:send(body) end

local Network = {}
---@return network.client
function Network.open() end
return Network
]]
      )
      write(
        util,
        [[
error("A library is never executed")
function extraUtility() end
function Tools:calculateArea(other) end
]]
      )
      ctx.doc:insert(
        1,
        1,
        'local api = require "clients.connect"\nlocal connection = api.open()\nconnection:\n'
      )
      run("reload-definitions")
      ready_file(ctx.path)
      local db = libraries:get(ctx.doc)
      test.ok(db.index.files[path].reader)
      test.ok(db.index.names.extraUtility)
      test.is_nil(db.index.names.orphanInterface)
      test.is_nil(db.index.names.unrelatedExtension)
      test.is_nil(workspace.index.names.extraUtility)
      test.is_nil(workspace.index.files[util])
      test.is_nil(system.get_file_info(first .. PATHSEP .. ".pragtical"))
      ctx.doc:set_selection(3, #ctx.doc.lines[3])
      run("complete")
      local item = suggestions().send
      test.ok(item)
      test.contains(item.desc, "Send a **message**")
      test.contains(item.desc, "Message to deliver")
      test.contains(item.desc, "network/clients/connect.lua:7")
      core.root_view:on_text_input("send")
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, path)
      test.equal(core.active_view.doc:get_selection(), 7)
      test.is_nil(workspace.index.files[path])
      run("go-back")
      ctx.doc:set_selection(4, 23)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, ctx.other)
      run("go-back")
      workspace:rebuild()
      ready_file(ctx.path)
      local stats = workspace:stats().interfaces
      test.equal(stats.cached, stats.files)
      test.ok(stats.files >= 2)
      assert(os.remove(util))
      write(path, "function changedInterface() end\n")
      run("reload-definitions")
      ready_file(ctx.path)
      db = libraries:get(ctx.doc)
      test.ok(db.index.names.changedInterface)
      test.is_nil(db.index.names.extraUtility)
      test.is_nil(db.index.names.send)
    end
  )

  test.test(
    "reads PHP stubs with attributes, parameter help and namespace boundaries",
    function(ctx)
      local dir = workspace.libraries.interface_root
        .. PATHSEP
        .. "php"
        .. PATHSEP
        .. "sdk"
      assert(common.mkdirp(dir))
      write(
        dir .. PATHSEP .. "api.php",
        [[<?php
namespace Tools;
class Factory {
    /**
     * Make a **new** value.
     * @param string $label <p>
     * Name to display.
     * </p>
     */
    #[Pure]
    public static function make(#[Example([1, 2])] string $label): string {}
    public function hidden() {}
}
]]
      )
      local path = ctx.root .. PATHSEP .. "try.php"
      write(path, "<?php\n\\Tools\\Factory::\n\\Tools\\\nstr_re\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      ---@param n integer
      local function at(n)
        doc:set_selection(n, #doc.lines[n])
        run("complete")
        return suggestions()
      end
      local items = at(2)
      test.ok(items.make)
      test.is_nil(items.hidden)
      test.contains(items.make.desc, "Make a **new** value.")
      test.contains(items.make.desc, "Name to display.")
      test.not_ok(items.make.desc:find("Example"))
      test.ok(at(3).Factory)
      local standard = at(4).str_repeat.desc
      test.contains(standard, "**Example**")
      test.contains(standard, "The string to be repeated.")
    end
  )

  test.test(
    "indexes the bundled runtime libraries with versioned Markdown",
    function(ctx)
      local db = workspace.libraries:get(ctx.doc)
      local sqrt = next(db.index.names.sqrt)
      test.ok(sqrt.interface)
      test.contains(sqrt.documentation, "**Lua 5.1")
      test.ok(db.index.names.create)
      local ffi = next(db.index.names.cdef)
      test.equal(ffi.library, "luajit")
      test.equal(ffi.provider, "LuaJIT built-ins")
      test.is_nil(workspace.index.names.cdef)
      test.is_nil(workspace.libraries.databases.PHP)
    end
  )

  test.test(
    "shows the Lua arguments needed at each call site for indexed methods",
    function(ctx)
      local ac = slp.hints.autocomplete
      for _, case in ipairs {
        { ".", "Tools.calculateArea(self, w,h)", "self", "w" },
        { ":", "Tools:calculateArea(w,h)", "w", "h" },
      } do
        local doc = ctx.doc
        doc:set_selection(1, 1)
        core.root_view:on_text_input("Tools" .. case[1])
        local item = suggestions().calculateArea
        test.contains(item.desc, "```lua\n" .. case[2] .. "\n```")
        test.ok(command.perform("autocomplete:complete"))
        core.root_view:on_text_input("(")
        test.contains(slp.hints.rows[1].text, case[2])
        test.equal(slp.hints.rows[1].parameter, case[3])
        core.root_view:on_text_input("element, ")
        test.equal(slp.hints.rows[1].parameter, case[4])
        ac.close()
        doc:insert(1, 1, "\n")
      end
    end
  )

  test.test(
    "shows multiline PHP method declarations in live and indexed completions",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "Form.php"
      local caller = ctx.root .. PATHSEP .. "caller.php"
      write(
        path,
        [[<?php
class Form {
  /**
   * Add a field.
   * @param array $field The new field.
   */
  static function addField(
    array $field, string $name,
    array &$fields, bool $before=false
  ): void
  {
    self::
  }
  function addOther() {}
}
]]
      )
      write(caller, "<?php\nForm::\n")
      local doc = core.open_doc(path)
      local view = core.root_view:open_doc(doc)
      ready_file(path)
      ---@param source core.doc
      ---@param line integer
      local function check(source, line)
        source:set_selection(line, #source.lines[line])
        core.root_view:on_text_input("add")
        local items = suggestions()
        test.is_nil(items.addOther)
        test.contains(
          items.addField.desc,
          [[```phps
static function addField(
  array $field, string $name,
  array &$fields, bool $before=false
): void
```]]
        )
        test.contains(items.addField.desc, "The new field.")
        test.ok(command.perform("autocomplete:complete"))
        core.root_view:on_text_input("(")
        test.equal(slp.hints.rows[1].parameter, "array $field")
        core.root_view:on_text_input("$field, ")
        test.equal(slp.hints.rows[1].parameter, "string $name")
        slp.hints.autocomplete.close()
      end
      check(doc, 12)
      close(view)
      local consumer = core.open_doc(caller)
      core.root_view:open_doc(consumer)
      workspace:rebuild()
      ready_file(caller)
      test.ok(workspace.index.files[path].reader)
      test.ok(workspace:stats().cached > 0)
      check(consumer, 2)
    end
  )

  test.test(
    "keeps PHP namespace, class and variable operators separate after indexing",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "consumer.php"
      write(
        ctx.root .. PATHSEP .. "Form.php",
        [[<?php
namespace Site;
class Form {
  public static function check() {}
  public static $count;
  public function render() {}
  public $title;
}
]]
      )
      write(
        ctx.root .. PATHSEP .. "Plugins.php",
        [[<?php
namespace Site\Form;
class Page {}
function utility() {}
const OtherValue = 1;
namespace Site\Plugins\Nested;
class Entry {}
]]
      )
      write(
        path,
        [[<?php
namespace Site;
Site\
Site\Form::
\Site\Form->
\Site\Form::
$form = new Form();
$form?->
Form::$
\Site\Plugins::
\Site\Plugins\
\Site\Form\
\Site\Form?->
function send(Form $current) {
    $Form
    $current::
    Si
    \Si
    Plu
}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(path)
      local ac = slp.hints.autocomplete
      for _, line in ipairs { 3, 4, 5, 10, 13 } do
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        test.is_nil(ac.map_manually.slp)
      end
      doc:set_selection(6, #doc.lines[6])
      run("complete")
      local class = suggestions()
      test.ok(class.check and class["$count"])
      test.contains(
        class.check.desc,
        "```phps\npublic static function check() {}\n```"
      )
      test.not_ok(class.check.desc:find("<?php", 1, true))
      test.is_nil(class.title)
      test.is_nil(class.render)
      test.is_nil(class.Page)
      test.is_nil(class.utility)
      test.is_nil(class.OtherValue)
      doc:set_selection(11, #doc.lines[11])
      run("complete")
      test.ok(suggestions().Nested)
      doc:set_selection(12, #doc.lines[12])
      run("complete")
      local namespace = suggestions()
      test.ok(namespace.Page and namespace.utility and namespace.OtherValue)
      test.is_nil(namespace.check)
      test.is_nil(namespace["$count"])
      test.is_nil(namespace.render)
      doc:set_selection(8, #doc.lines[8])
      run("complete")
      local value = suggestions()
      test.ok(value.render and value.title)
      test.is_nil(value.check)
      doc:set_selection(9, #doc.lines[9])
      run("complete")
      test.ok(suggestions().count)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[9], "Form::$count\n")
      doc:set_selection(15, #doc.lines[15])
      core.root_view:on_text_input(":")
      core.root_view:on_text_input(":")
      test.is_nil(ac.map_manually.slp)
      test.is_nil(ac.map.slp)
      run("complete")
      test.is_nil(ac.map_manually.slp)
      doc:set_selection(16, #doc.lines[16])
      run("complete")
      test.ok(suggestions().check)
      test.is_nil(suggestions().render)
      ---Check both automatic and manually requested candidates.
      ---@param name string
      local function offered(name)
        for _, map in ipairs { ac.map, ac.map_manually } do
          for _, item in ipairs(map.slp and map.slp.items or {}) do
            if item.text == name then return item end
          end
        end
      end
      ac.close()
      doc:set_selection(17, #doc.lines[17])
      for _, char in ipairs { "t", "e" } do
        core.root_view:on_text_input(char)
        test.is_nil(offered("Site"))
        run("complete")
        test.is_nil(offered("Site"))
        ac.close()
      end
      doc:set_selection(18, #doc.lines[18])
      core.root_view:on_text_input("t")
      test.ok(offered("Site"))
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[18], "    \\Site\n")
      doc:set_selection(19, #doc.lines[19])
      run("complete")
      test.ok(suggestions().Plugins)
    end
  )

  test.test(
    "follows V struct and string bindings inside interpolation and skips format text",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "format.v"
      write(
        path,
        [=[
struct User {
    name string
    age int
}
fn main() {
    user := User{name: 'Ada', age: 26}
    title := 'Welcome'
    width := 12
    println('Hello ${user}')
    println("${title.}")
    println('${user.age:03}')
    println('${user.age:(wi)}')
    println(r'Hello ${user.}')
}
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local ac = slp.hints.autocomplete
      doc:set_selection(9, (doc.lines[9]:find("}")))
      core.root_view:on_text_input(".")
      local properties = suggestions()
      test.ok(properties.name and properties.age)
      test.is_nil(properties.println)
      doc:set_selection(10, (doc.lines[10]:find("}")))
      run("complete")
      test.ok(suggestions().to_upper)
      doc:set_selection(11, (doc.lines[11]:find("}")))
      run("complete")
      test.not_ok(ac.is_open())
      doc:set_selection(12, doc.lines[12]:find("wi") + 2)
      run("complete")
      test.ok(suggestions().width)
      doc:set_selection(13, (doc.lines[13]:find("}")))
      run("complete")
      test.not_ok(ac.is_open())
    end
  )

  test.test(
    "limits PHP string interpolation to visible variables, members and known array keys",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "format.php"
      write(ctx.root .. PATHSEP .. "foreign.php", "<?php\n$arrForeign = 2;\n")
      write(
        path,
        [=[<?php
$arrGlobal = 1;
class Record { public string $title;
    public function display() {}
}
function describe(Record $record, $arrParam) {
    $arrLocal = 2;
    $row = [
        'name' => 'one', 'child' => array('nested' => 'two'),
    ];
    $row['number'] = 3;
    check("arr");
    echo "$arr";
    echo "{$record->}";
    echo "$record->";
    echo "{$row['']}";
    echo "{$row['child']['n']}";
    echo "$row[n]";
    echo "{$row["n"]}";
    echo "{$unknown->}";
    echo "prefix ";
    $arrLater = 3;
}
class Output {
    public function show() { echo "$th"; }
    public static function log() { echo "$th"; }
}
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local ac = slp.hints.autocomplete
      ---@param line integer
      ---@param prefix string
      local function at(line, prefix)
        doc:set_selection(
          line,
          assert(doc.lines[line]:find(prefix, 1, true)) + #prefix
        )
        run("complete")
        if ac.map_manually.slp then return suggestions() end
        return {}
      end
      local vars = at(13, "$arr")
      test.ok(vars.arrParam and vars.arrLocal)
      test.contains(vars.arrLocal.desc, "```phps\n")
      test.is_nil(vars.arrForeign)
      test.is_nil(vars.arrGlobal)
      test.is_nil(vars.arrLater)
      test.is_nil(vars.array_map)
      test.is_nil(next(at(12, "arr")))
      test.not_ok(ac.is_open())
      local members = at(14, "->")
      test.ok(members.title and members.display)
      members = at(15, "->")
      test.ok(members.title)
      test.is_nil(members.display)
      local keys = at(16, "['")
      test.ok(keys.name and keys.child and keys.number)
      test.is_nil(keys.nested)
      test.is_nil(keys.array_map)
      test.equal(
        at(17, "['n").nested.desc,
        "```phps\n$row['child']['nested']\n```"
      )
      test.ok(at(18, "[n").name)
      test.ok(at(19, '["n').number)
      test.is_nil(next(at(20, "->")))
      test.ok(at(25, "$th").this)
      test.is_nil(at(26, "$th").this)
      doc:set_selection(21, (doc.lines[21]:find('";')))
      core.root_view:on_text_input("arr")
      test.is_nil(ac.map.slp)
      test.is_nil(ac.map_manually.slp)
      core.root_view:on_text_input(" ")
      core.root_view:on_text_input("$")
      test.ok(suggestions().record)
      core.root_view:on_text_input("arr")
      test.ok(suggestions().arrParam)
      core.root_view:on_text_input(" ")
      test.is_nil(ac.map_manually.slp)
      local item = at(16, "['").name
      test.ok(item.onselect())
      test.ok(doc.lines[16]:find("{$row['name']}", 1, true))
      test.ok(at(13, "$ar").arrLocal.onselect())
      test.ok(doc.lines[13]:find('"$arrLocal"', 1, true))
    end
  )

  test.test(
    "completes expressions in templates and suppresses code in literal text",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "format.js"
      write(
        path,
        [=[
class User { display() {} }
const user = new User();
const text = `value: ${user.} plain`;
const other = "value: ${user.} plain";
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local ac = slp.hints.autocomplete
      doc:set_selection(3, (doc.lines[3]:find("}")))
      run("complete")
      test.ok(suggestions().display)
      doc:set_selection(3, assert(doc.lines[3]:find("plain")) + 5)
      run("complete")
      test.not_ok(ac.is_open())
      doc:set_selection(4, (doc.lines[4]:find("}")))
      run("complete")
      test.not_ok(ac.is_open())
    end
  )

  test.test(
    "labels LuaJIT extensions and follows both forms of require",
    function(ctx)
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [[local F = require("ffi")
local profiler = require "jit.profile"
local report = require("jit.p")
local bits = require "bit"
local new_tab = require("table.new")
F.
profiler.
report.
bits.
jit.opt.
require("jit.util").
string.
profiler.start("f",
new_tab(
string.dump(
]]
      )
      await(
        function()
          return workspace.index.files[ctx.path].change_id
            == doc:get_change_id()
        end
      )
      ---@param line integer
      local function complete(line)
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        local items = suggestions()
        slp.hints.autocomplete.close()
        return items
      end
      local ffi = complete(6)
      test.ok(ffi.C and ffi.cast and ffi.sizeof and ffi.cdef)
      test.contains(ffi.cdef.desc, "LuaJIT built-ins")
      test.contains(ffi.cdef.desc, "included via")
      test.is_nil(ffi.start)
      local profile = complete(7)
      test.ok(profile.dumpstack and profile.stop)
      test.contains(profile.start.desc, "callback: function")
      local report = complete(8)
      test.contains(report.start.desc, "outfile")
      test.is_nil(report.dumpstack)
      test.contains(complete(9).band.desc, "LuaJIT built-ins")
      test.contains(complete(10).start.desc, "LuaJIT built-ins")
      test.contains(complete(11).funcinfo.desc, "LuaJIT built-ins")
      local standard = complete(12)
      test.contains(standard.sub.desc, "Built-ins")
      test.not_ok(standard.sub.desc:find("LuaJIT", 1, true))
      test.contains(standard.dump.desc, "strip?: boolean")
      test.contains(standard.buffer.desc, "LuaJIT built-ins")
      doc:set_selection(13, #doc.lines[13])
      run("show-signature")
      local rows = slp.hints.rows
      test.contains(rows[1].text, "jit.profile.start")
      test.contains(rows[1].text, "argument 2")
      test.contains(rows[#rows].text, "LuaJIT built-ins")
      doc:set_selection(14, #doc.lines[14])
      run("show-signature")
      test.contains(slp.hints.rows[1].text, "table.new(narray")
      doc:set_selection(15, #doc.lines[15])
      run("show-signature")
      rows = slp.hints.rows
      test.contains(rows[1].text, "strip?: boolean")
      test.contains(rows[#rows].text, "LuaJIT built-ins")
    end
  )

  test.test(
    "prefers a project module over a matching built-in import",
    function(ctx)
      write(
        ctx.root .. PATHSEP .. "ffi.lua",
        "local custom = { projectOnly = true }\nreturn custom\n"
      )
      ctx.doc:insert(1, 1, 'local binding = require("ffi")\nbinding.\n')
      workspace:rebuild()
      ready_file(ctx.path)
      ctx.doc:set_selection(2, #ctx.doc.lines[2])
      run("complete")
      local items = suggestions()
      test.ok(items.projectOnly)
      test.is_nil(items.cdef)
    end
  )

  test.test(
    "distinguishes imported buffer constructors from instance methods",
    function(ctx)
      local doc = ctx.doc
      doc:insert(
        1,
        1,
        [[local bytes = require("string.buffer")
local buf = bytes.new(512)
bytes.
buf:
bytes.new():put("abc"):
local more = bytes.new():put("abc")
more:
]]
      )
      await(
        function()
          return workspace.index.files[ctx.path].change_id
            == doc:get_change_id()
        end
      )
      for _, line in ipairs { 3, 4, 5, 7 } do
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        local items = suggestions()
        if line == 3 then
          test.ok(items.new and items.encode and items.decode)
          test.is_nil(items.put)
        else
          test.ok(items.put and items.get and items.reserve)
          test.is_nil(items.new)
          test.contains(items.put.desc, "LuaJIT built-ins")
        end
        slp.hints.autocomplete.close()
      end
    end
  )

  test.test(
    "shows the table actually returned by a dotted Lua require",
    function(ctx)
      local dir = ctx.root .. PATHSEP .. "path" .. PATHSEP .. "to"
      assert(common.mkdirp(dir))
      local lib = dir .. PATHSEP .. "lib.lua"
      write(
        lib,
        [[local hidden = {}
function hidden.other() end
---Convert a count to display text.
---@param count number Number of visible entries.
---@return string
local function formatCount(count) return tostring(count) end
local api = {
  version = "1.0",
  format = formatCount,
  nested = { limit = 12 },
  run = function(task) return task() end
}
function api:reset() end
api.enabled = true
return api
]]
      )
      write(ctx.other, "function api.unrelated() end\n")
      ctx.doc:insert(1, 1, 'local common = require "path.to.lib"\n\n')
      workspace:rebuild()
      ready_file(ctx.path)
      ctx.doc:set_selection(2, 1)
      core.root_view:on_text_input("common.")
      local names = suggestions()
      test.ok(
        names.run
          and names.version
          and names.enabled
          and names.reset
          and names.nested
      )
      test.contains(names.version.desc, "string")
      test.contains(names.format.desc, "Convert a count")
      test.is_nil(names.unrelated)
      test.is_nil(names.other)
      test.is_nil(names.formatCount)
      test.is_nil(names.limit)
      slp.hints.autocomplete.close()
      core.root_view:on_text_input("nested.")
      test.ok(suggestions().limit)
      slp.hints.autocomplete.close()
      ctx.doc:set_selection(1, 29)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, lib)
      run("go-back")
      ctx.doc:insert(2, 1, "common.format(\n")
      ctx.doc:set_selection(2, 15)
      run("show-signature")
      test.contains(slp.hints.rows[2].text, "Number of visible entries")
    end
  )

  test.test(
    "uses typed C declarations and resolves transitive includes through a cycle",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "main.c"
      local lib = ctx.root .. PATHSEP .. "detail.h"
      write(
        path,
        '#include "api.h"\nvoid main_task(void) {\n  printf("x");\n  malloc(4);\n  calculate(1);\n}\n'
      )
      write(ctx.root .. PATHSEP .. "api.h", '#include "detail.h"\n')
      write(
        lib,
        '#include "api.h"\n#include <stdio.h>\n/** Compute the score. */\nint calculate(int value);\n'
      )
      write(
        ctx.root .. PATHSEP .. "unused.h",
        "float calculate(float unrelated);\n"
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(3, 7)
      run("complete")
      local item = suggestions().printf
      test.contains(item.desc, "included via\n\n```c\n#include <stdio.h>\n```")
      test.contains(item.desc, "const char *format")
      test.contains(item.desc, "int")
      slp.hints.autocomplete.close()
      doc:set_selection(4, 7)
      run("complete")
      item = suggestions().malloc
      test.contains(item.desc, "requires\n\n```c\n#include <stdlib.h>\n```")
      test.contains(item.desc, "size_t size")
      test.contains(item.desc, "void *")
      slp.hints.autocomplete.close()
      doc:set_selection(5, 7)
      run("show-symbol-info")
      test.contains(slp.hints.rows[2].text, "Compute the score.")
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, lib)
      test.equal(core.active_view.doc:get_selection(), 4)
    end
  )

  test.test(
    "keeps methods and constants out of PHP namespace completions across restarts",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "client.php"
      local source = ctx.root .. PATHSEP .. "log.php"
      write(
        source,
        [[<?php
Namespace Example;
const RootValue = 1;
function rootFunction() {}
Class LogBook
{
    CONST Priority = 3;
    Public Static Function RecordError(string $message): void {}
    Private Static Function Secret() {}
}
]]
      )
      write(
        path,
        [[<?php
namespace Example;
class Client {
    function run() {
        \Example
        \Example\LogBook
        \Example\LogBook::RecordError('test');
    }
}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(5, #doc.lines[5])
      core.root_view:on_text_input("\\")
      ---Check each candidate's role in the namespace.
      local function check_namespace()
        local items = suggestions()
        test.equal(items.LogBook.info, "Class")
        test.ok(items.rootFunction and items.RootValue and items.Client)
        test.is_nil(items.Priority)
        test.is_nil(items.RecordError)
        test.is_nil(items.Secret)
        slp.hints.autocomplete.close()
      end
      check_namespace()
      doc:set_selection(6, #doc.lines[6])
      core.root_view:on_text_input("::")
      local methods = suggestions()
      test.equal(methods.RecordError.info, "Method")
      test.ok(methods.Priority)
      test.is_nil(methods.Secret)
      test.is_nil(methods.rootFunction)
      slp.hints.autocomplete.close()
      workspace:rebuild()
      ready_file(path)
      test.ok(workspace:stats().cached > 0)
      doc:set_selection(5, #doc.lines[5])
      run("complete")
      check_namespace()
      doc:set_selection(7, doc.lines[7]:find("RecordError", 1, true) + 2)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, source)
      test.equal(core.active_view.doc:get_selection(), 8)
    end
  )

  test.test(
    "offers paths through constructor namespaces and separates duplicate short names",
    function(ctx)
      local ac = slp.hints.autocomplete
      local path = ctx.root .. PATHSEP .. "use.php"
      write(
        path,
        [[<?php
namespace Example;
class Modules {}
function ModuleHelper() {}
]]
      )
      write(
        ctx.root .. PATHSEP .. "nested.php",
        [[<?php namespace Example\Modules; class Extension {}]]
      )
      for _, area in ipairs { "Orders", "Billing" } do
        write(
          ctx.root .. PATHSEP .. area .. ".php",
          "<?php\nnamespace Example\\Module\\"
            .. area
            .. ";\nclass Payment { function __construct(string $"
            .. area:lower()
            .. ") {} }\n"
        )
      end
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      ---@param text string
      local function complete(text)
        ac.close()
        local line = #doc.lines
        doc:insert(line, #doc.lines[line], "\n")
        doc:set_selection(line + 1, 1)
        core.root_view:on_text_input("$obj = new " .. text)
        return suggestions()
      end
      for _, prefix in ipairs { "", [[\Example\]] } do
        local items = complete(prefix .. "Modu")
        test.equal(items.Modules.info, "Class")
        test.equal(items.Module.info, "Namespace")
        test.ok(complete(prefix .. [[Modules\Ex]]).Extension)
        test.contains(items.Module.desc, [[\Example\Module]])
        test.is_nil(items.ModuleHelper)
        test.is_nil(items.Payment)
        items = complete(prefix .. [[Module\]])
        test.ok(items.Orders and items.Billing)
        test.is_nil(items.Modules)
        test.ok(complete(prefix .. [[Module\Orders\Pay]]).Payment)
        test.ok(command.perform("autocomplete:complete"))
        core.root_view:on_text_input("(")
        test.equal(slp.hints.rows[1].parameter, "string $orders")
        core.root_view:on_text_input(");")
      end
      local items = complete("Payment")
      test.ok(items[ [[\Example\Module\Orders\Payment]] ])
      test.ok(items[ [[\Example\Module\Billing\Payment]] ])
      test.ok(command.perform("autocomplete:complete"))
      test.contains(doc.lines[#doc.lines], [[new \Example\Module\]])
    end
  )

  test.test(
    "uses indexed constructor overloads from standard libraries",
    function(ctx)
      local ac = slp.hints.autocomplete
      for _, example in ipairs {
        {
          "js",
          "new Da",
          "Date",
          "Date(2026, ",
          "monthIndex: number",
          "month as a number",
        },
        { "ts", "new UR", "URL", "URL(", "url: string | URL" },
        {
          "cpp",
          "new std::vec",
          "vector",
          "std::vector<int>(",
          "size_type count",
        },
        {
          "java",
          "new ArrayL",
          "ArrayList",
          "ArrayList<>(",
          "int initialCapacity",
          "initial capacity",
        },
        {
          "php",
          "<?php\nnew DateT",
          "DateTime",
          "DateTime(",
          "string $datetime",
        },
      } do
        local path = ctx.root .. PATHSEP .. "builtin." .. example[1]
        write(path, example[2] .. "\n")
        local doc = core.open_doc(path)
        local view = core.root_view:open_doc(doc)
        ready_file(path, 25)
        local line = #doc.lines
        if doc.lines[line] == "\n" then line = line - 1 end
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        test.ok(suggestions()[example[3]], example[3])
        ac.close()
        doc:remove(line, 5, line, #doc.lines[line])
        doc:set_selection(line, 5)
        core.root_view:on_text_input(example[4])
        local rows = slp.hints.rows
        test.contains(rows[1].parameter, example[5])
        if example[6] then test.contains(rows[2].text, example[6]) end
        ac.close()
        close(view)
      end
    end
  )

  test.test(
    "completes constructors and follows their arguments as text is entered",
    function(ctx)
      local ac = slp.hints.autocomplete
      for _, example in ipairs {
        {
          "php",
          "<?php\nclass TravelBox { public function __construct(int $width, string $color) {} }\nabstract class TravelBase {}\ninterface TravelContract {}\nfunction TravelTrip() {}\n$box = ",
          "int $width",
          "string $color",
        },
        {
          "js",
          "class TravelBox { constructor(width, color) {} }\nfunction TravelTrip() {}\nconst box = ",
          "width",
          "color",
        },
        {
          "cpp",
          "struct TravelBox { TravelBox(int width, Color color); };\nvoid TravelTrip();\nauto box = ",
          "int width",
          "Color color",
        },
      } do
        local path = ctx.root .. PATHSEP .. "client." .. example[1]
        write(path, example[2] .. "\n")
        local doc = core.open_doc(path)
        local view = core.root_view:open_doc(doc)
        ready_file(path)
        local line = #doc.lines
        if doc.lines[line] == "\n" then line = line - 1 end
        doc:set_selection(line, #doc.lines[line])
        core.root_view:on_text_input("new")
        core.root_view:on_text_input(" ")
        local items = suggestions()
        test.ok(items.TravelBox)
        test.is_nil(items.TravelTrip)
        test.is_nil(items.TravelBase)
        test.is_nil(items.TravelContract)
        core.root_view:on_text_input("Trave")
        test.ok(suggestions().TravelBox)
        test.ok(command.perform("autocomplete:complete"))
        test.contains(doc.lines[line], "new TravelBox")
        core.root_view:on_text_input("(")
        test.contains(slp.hints.rows[1].text, "TravelBox(")
        test.equal(slp.hints.rows[1].parameter, example[3])
        core.root_view:on_text_input("10, ")
        test.equal(slp.hints.rows[1].parameter, example[4])
        ac.close()
        for _, before in ipairs { "// new ", '"new ' } do
          doc:insert(line, 1, "\n")
          doc:set_selection(line, 1)
          core.root_view:on_text_input(before)
          test.is_nil(ac.map_manually.slp)
        end
        close(view)
      end
    end
  )

  test.test(
    "qualifies new PHP classes and preserves explicit namespaces and aliases",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "widget.php"
      write(
        ctx.root .. PATHSEP .. "package.php",
        [[<?php
namespace Vendor\UI;
class Checkbox {
  /**
   * Creates a checkbox.
   * @param string $name Label on the box.
   * @param bool $value Initial value.
   */
  public function __construct(string $name, bool $value) {}
}
function CheckFunction() {}
]]
      )
      write(
        path,
        [[<?php
namespace App;
use Vendor\UI\Checkbox as SelectionBox;
$first = new
$second = new
$third = new
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      for i, example in ipairs {
        { "Checkbo", [[\Vendor\UI\Checkbox]] },
        { [[\Vendor\UI\Check]], [[\Vendor\UI\Checkbox]] },
        { "SelectionBox", "SelectionBox" },
      } do
        local line = i + 3
        doc:set_selection(line, #doc.lines[line])
        core.root_view:on_text_input(" " .. example[1])
        test.is_nil(suggestions().CheckFunction)
        test.ok(command.perform("autocomplete:complete"))
        test.contains(doc.lines[line], "new " .. example[2])
        core.root_view:on_text_input("(")
        test.equal(slp.hints.rows[1].parameter, "string $name")
        test.contains(slp.hints.rows[2].text, "Label on the box.")
        slp.hints.autocomplete.close()
        core.root_view:on_text_input(");")
      end
    end
  )

  test.test(
    "keeps unimported PHP classes available and respects namespace aliases",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "index.php"
      local source = ctx.root .. PATHSEP .. "autoload.php"
      write(
        source,
        [[<?php
namespace Application\UI;
class Dashboard {
  /** Draw the summary. */
  public function display(): string { return ""; }
}
class ExtraController {}
]]
      )
      write(
        ctx.root .. PATHSEP .. "other.php",
        "<?php namespace Elsewhere; class Dashboard { function wrong() {} }\n"
      )
      write(
        path,
        [[<?php
use Application\UI\Dashboard as Panel;
function show(Panel $panel) {
    $panel->display();
}
new Extra
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(6, 10)
      run("complete")
      test.ok(suggestions().ExtraController)
      slp.hints.autocomplete.close()
      doc:set_selection(4, 13)
      run("complete")
      local items = suggestions()
      test.ok(items.display)
      test.is_nil(items.wrong)
      test.contains(items.display.desc, "Draw the summary.")
      slp.hints.autocomplete.close()
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, source)
    end
  )

  test.test("creates a valid personal vocabulary template", function(ctx)
    local Definitions = require "plugins.slp.protocol.definitions"
    run("edit-definitions")
    test.equal(
      core.active_view.doc.abs_filename,
      Definitions.path(ctx.cache, "Lua")
    )
    local catalog = assert(Definitions.load(ctx.cache))
    local entries = catalog.languages.Lua
    local entry = entries[#entries]
    test.ok(entry.user)
    test.equal(entry.spec.words.keyword, "")
    test.equal(entry.spec.words.literal, "")
  end)

  test.test(
    "loads definitions for a new language with no scanner and retains the last valid set",
    function(ctx)
      local Definitions = require "plugins.slp.protocol.definitions"
      local path = ctx.root .. PATHSEP .. "app.exlang"
      write(path, "mat\ntru\n")
      local spec = {
        version = 1,
        language = "Test Language",
        extensions = { "exlang" },
        words = { keyword = "match otherwise", literal = { "true", "false" } },
      }
      local file = assert(Definitions.save(workspace.libraries.root, spec))
      run("reload-definitions")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      await(function() return workspace.language == spec.language end)
      test.is_nil(workspace.scan)
      test.is_nil(workspace.index.names.match)
      doc:set_selection(1, 4)
      run("complete")
      test.ok(suggestions().match)
      slp.hints.autocomplete.close()
      doc:set_selection(2, 4)
      run("complete")
      test.ok(suggestions()["true"])
      slp.hints.autocomplete.close()

      write(
        file,
        'return { ["version"] = 1, ["language"] = "Test Language", ["words"] = "match" }'
      )
      test.not_ok(workspace.libraries:reload())
      test.ok(workspace.libraries:get(doc).index.names.match)
      assert(os.remove(file))
      run("reload-definitions")
    end
  )
  for _, extension in ipairs { "js", "ts" } do
    test.test("completes global objects in ." .. extension, function(ctx)
      workspace.options.external_imports = false
      local path = ctx.root .. PATHSEP .. "browser." .. extension
      local examples = {
        { "document?.getE", "getElementsByClassName" },
        { "window.document.getElementById", "getElementById" },
        { 'document.getElementById("item")?.cli', "click" },
        { "document.body.ap", "appendChild" },
        { "document.pr", "prepend", "prototype" },
        { "window.doc", "document" },
        { "location.rel", "reload" },
        { "navigator.ge", "getGamepads" },
        { "console.lo", "log" },
        { "Math.ab", "abs" },
        { "JSON.par", "parse" },
        { "Atomics.ad", "add" },
        { "Array.", "isArray", "map" },
        { "document.hasFocus().toS", "toString", "assign" },
        { "JSON.stringify({}).hasO", "hasOwnProperty", "keys" },
        { "Math.abs(-1).hasO", "hasOwnProperty", "assign" },
      }
      local lines = { "document." }
      for _, example in ipairs(examples) do
        lines[#lines + 1] = example[1]
      end
      lines[#lines + 1] = [[class Panel { getTitle() {} }
function show() {
  const document = new Panel();
  document.ge
}]]
      write(path, table.concat(lines, "\n") .. "\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path, 20)
      doc:set_selection(1, #doc.lines[1])
      core.root_view:on_text_input("ge")
      local items = suggestions()
      test.ok(items.getElementsByTagName)
      test.is_nil(items.get)
      test.contains(items.getElementById.desc, "elementId: string")
      test.contains(items.getElementById.desc, "HTMLElement | null")
      core.root_view:on_text_input("tElementByI")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "document.getElementById\n")
      core.root_view:on_text_input("(")
      test.equal(slp.hints.mode, "signature")
      test.contains(slp.hints.rows[1].parameter, "elementId")
      slp.hints:hide_floating()

      ---Assert that only the appropriate receiver contributes suggestions.
      ---@param line integer
      ---@param wanted string
      ---@param excluded? string
      local function check(line, wanted, excluded)
        slp.hints.autocomplete.close()
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        local matches = suggestions()
        test.ok(matches[wanted], doc.lines[line])
        if excluded then test.is_nil(matches[excluded], doc.lines[line]) end
      end
      for i, example in ipairs(examples) do
        check(i + 1, example[2], example[3])
      end
      check(#lines + 3, "getTitle", "getElementById")
    end)

    test.test("resolves dollar identifiers in ." .. extension, function(ctx)
      local dir = workspace.libraries.interface_root
        .. PATHSEP
        .. "javascript"
        .. PATHSEP
        .. "jquery"
      assert(common.mkdirp(dir))
      write(
        dir .. PATHSEP .. "jquery.js",
        [[/** @returns {JQuery} The matching elements. */
function $(selector) {}
/**
 * Send a request.
 * @param {string} [url] - The requested resource.
 * @returns {Request} A pending request.
 */
$.ajax = function(url) {};
/** @returns {Request} A request factory. */
$.Animation = function() {};
/** Install the prefilter. */
$.Animation.prefilter = function(fn) {};
/** @returns {JQuery} A long-form selector. */
function selectElements(selector) {}
/** @type {JQuery} */
$.fn = undefined;
class Request {
  abort() {}
  catch(handler) {}
  async = undefined;
}
class JQuery {
  /**
   * Add a CSS class to each matched element.
   * @returns {JQuery} The same collection.
   */
  addClass(name) {}
  /**
   * Read one value.
   * @param {string} key - The attribute name.
   * @returns {Request} The request.
   */
  value(key) {}
  /**
   * Set all values.
   * @param {Object} entries - A set of values.
   * @returns {JQuery} This selection.
   */
  value(entries) {}
  /**
   * Apply a numeric value.
   * @param {number|string} amount - The amount to apply.
   * @param {boolean} [animated=false] - Enable the transition.
   * @returns {JQuery} This selection.
   */
  value(amount, animated) {}
  /**
   * Invoke a callback on the selection.
   * @param {string} [key] - The attribute to change.
   * @param {Function} fn - The callback.
   * @returns {JQuery} This selection.
   */
  value(key, fn) {}
  /** @returns {JQuery} This selection. */
  value(key, data) {}
  /** @returns {JQuery} The matching descendants. */
  find(selector) {}
}
]]
      )
      -- An unrelated bundle can declare its own untyped functions named $.
      local bundle = ctx.root .. PATHSEP .. "bundle.min." .. extension
      write(
        bundle,
        "function $(e) {}\nfunction $(a) {}\nvar selectElements = (function() {})();\n"
      )
      local path = ctx.root .. PATHSEP .. "selector." .. extension
      write(
        path,
        [[$("select").
$(".items").find("a").ad
const $items = $(".items");
$items.ad
$("fieldset").each(function(index, element) {
  $(element)
});
$.
$.ajax("/").ab
$.fn.ad
$("a").value("link").ab
$("a").value({link: 1}).ad
$("a").value("link", 1).ad
selectElements("div").ad
$.ajax("/").ca
$.ajax("/").as
$.Animation.pre
$.Animation().ab
$("a").value(42).ad
$("a").value(item => item).ad
$("a").value(`link`).ab
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      run("reload-definitions")
      ready_file(path, 20)
      test.ok(workspace.index.files[bundle])
      for _, row in ipairs { 1, 2, 4 } do
        doc:set_selection(row, #doc.lines[row])
        run("complete")
        local items = suggestions()
        test.ok(items.addClass, doc.lines[row])
        test.contains(items.addClass.desc, "Add a CSS class")
        test.is_nil(items.getElementById)
        slp.hints.autocomplete.close()
      end
      doc:set_selection(6, #doc.lines[6])
      core.root_view:on_text_input(".")
      test.ok(suggestions().find)
      test.ok(suggestions().addClass)
      test.is_nil(suggestions().ajax)
      for _, item in ipairs {
        { 8, "ajax", "addClass" },
        { 9, "abort", "ajax" },
        { 10, "addClass", "ajax" },
        { 11, "abort", "addClass" },
        { 12, "addClass", "abort" },
        { 13, "addClass", "abort" },
        { 14, "addClass", "abort" },
        { 15, "catch", "async" },
        { 16, "async", "catch" },
        { 17, "prefilter", "abort" },
        { 18, "abort", "prefilter" },
        { 19, "addClass", "abort" },
        { 20, "addClass", "abort" },
        { 21, "abort", "addClass" },
      } do
        slp.hints.autocomplete.close()
        doc:set_selection(item[1], #doc.lines[item[1]])
        run("complete")
        local matches = suggestions()
        test.ok(matches[item[2]], doc.lines[item[1]])
        test.is_nil(matches[item[3]])
        if item[2] == "ajax" then
          test.contains(matches.ajax.desc, "The requested resource")
        end
      end
    end)
  end

  test.test("completes members on first entering a script", function(ctx)
    local path = ctx.root .. PATHSEP .. "page.ejs"
    write(path, "<%= document. %>\n")
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    doc:set_selection(1, #"<%= document." + 1)
    core.root_view:on_text_input("ge")
    test.equal(workspace.language, "JavaScript")
    await(
      function()
        return slp.hints.autocomplete.map_manually.slp
          and suggestions().getElementById
      end
    )
    test.is_nil(suggestions().get)
  end)

  for _, example in ipairs {
    { "py", "names = []\nnames.", "append", "upper" },
    { "py", 'from os import getenv\ngetenv("PATH").', "upper", "append" },
    { "rb", "values = {}\nvalues.default_proc.", "call", "keys" },
    { "php", "<?php\nxmlwriter_open_memory()->", "startElement", "strlen" },
    { "js", "const names = [];\nnames.", "filter", "querySelector" },
    { "ts", 'const name = "Ana";\nname.', "toUpperCase", "map" },
    { "rb", 'name = "Ana"\nname.', "upcase", "join" },
    { "java", "String.", "valueOf", "substring" },
    { "cs", "string.", "Join", "Trim" },
    { "cs", "using System;\nDateOnly.", "FromDateTime", "AddYears" },
    {
      "cs",
      "using System.Net.Http;\nvar client = new HttpClient();\nclient.",
      "GetStringAsync",
      "FromDateTime",
    },
    { "js", "String.", "fromCharCode", "substring" },
    { "js", "const page = document;\npage.", "querySelector", "push" },
    { "js", "Array.", "isArray", "push" },
    { "ts", "const names = [];\nnames.", "push", "isArray" },
    { "php", "<?php\n\\DateTime::", "createFromFormat", "format" },
    {
      "php",
      "<?php\n$d = new DateTime();\n$d->",
      "format",
      "createFromFormat",
    },
    { "go", 'package main\nimport f "fmt"\nf.', "Sprintf", "TrimSpace" },
    { "kt", 'val names = listOf("one")\nnames.', "filter", "trim" },
    {
      "swift",
      'let text = "hello"\ntext.',
      "uppercased",
      "removeValue",
      "removeAll",
    },
    {
      "dart",
      'void render() { var name = "value";\nname.',
      "toUpperCase",
      "addAll",
    },
    {
      "gd",
      "extends Node2D\nclass_name Player\nfunc run():\n  self.",
      "get_parent",
      "append",
    },
    { "wren", "var items = []\nitems.", "add", "startsWith" },
    { "ex", "Enum.", "reduce", "upcase" },
    { "hs", "import Data.List\nData.List.", "sort", "putStrLn" },
    {
      "zig",
      'const std = @import("std");\nstd.mem.',
      "copyForwards",
      "assert",
    },
    {
      "zig",
      'const std = @import("std");\nstd.Io.Reader.',
      "takeByte",
      "copyForwards",
    },
    { "rs", "let items = Vec::new();\nitems.", "push", "unwrap" },
    {
      "cs",
      'class Demo { void Run() { var name = "hello";\nname.',
      "ToUpper",
      "Add",
    },
    {
      "py",
      "class Messages(list):\n    def build(self):\n        self.",
      "append",
      "upper",
    },
    {
      "py",
      'import pathlib as paths\np = paths.Path("file")\np.',
      "read_text",
      "loads",
    },
    {
      "cpp",
      "#include <optional>\nstd::optional<int> value;\nvalue.",
      "has_value",
      "push_back",
    },
    { "java", "class Demo { void run() { System.out.", "println", "substring" },
    {
      "java",
      "class Demo { void run() { Integer.",
      "MAX_VALUE",
      "println",
      "MIN_VALUE",
    },
    { "rb", "xs = []\nxs.", "append", "store", "prepend" },
    {
      "cpp",
      "#include <vector>\nstd::vector<int> names;\nnames.",
      "push_back",
      "substr",
    },
    { "lua", 'local f = io.open(\n "data", "r"\n)\nf:', "read", "remove" },
    { "py", 'f = open(\n "data",\n "r"\n)\nf.', "read", "add" },
    { "kt", 'val names = listOf(\n "one", "two"\n)\nnames.', "filter", "trim" },
    {
      "js",
      'const elem = document.createElement(\n "div"\n);\nelem.',
      "appendChild",
      "getElementById",
    },
    {
      "ts",
      'const elem = document.createElement(\n "div"\n);\nelem.',
      "appendChild",
      "getElementById",
    },
    { "lua", 'local f = io.open("demo")\nf:', "read", "remove" },
    { "php", "<?php\n$d = new DateTime();\n$d->", "format", "strlen" },
    { "js", "Intl.", "getCanonicalLocales", "instantiate" },
    { "ts", "WebAssembly.", "instantiate", "getCanonicalLocales" },
    { "js", "CSS.", "highlights", "createElement", "supports" },
    { "lua", "table.", "foreachi", "getinfo", "getn", "LuaJIT built-ins" },
  } do
    test.test(
      "resolves standard library receivers in ." .. example[1],
      function(ctx)
        -- This test checks the bundled documentation independently of
        -- the toolchains installed on the machine running the suite.
        workspace.options.external_imports = false
        local path = ctx.root .. PATHSEP .. "members." .. example[1]
        write(path, example[2] .. "\n")
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        -- A cold standard library can require thousands of source files.
        -- Wait for the worker's committed index before testing completion.
        ready_file(path, 20)
        local _, count = example[2]:gsub("\n", "")
        doc:set_selection(count + 1, #doc.lines[count + 1])
        run("complete")
        local items = suggestions()
        test.ok(items[example[3]])
        test.is_nil(items[example[4]])
        if example[5] then test.ok(items[example[5]]) end
        test.contains(items[example[3]].desc, example[6] or "Built-ins")
      end
    )
  end

  test.test(
    "completes a multi-word translation key without repeating the first word",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "translation.po"
      write(
        ctx.root .. PATHSEP .. "messages.pot",
        'msgid "One item"\nmsgstr ""\n'
      )
      write(path, 'msgid ""\nmsgstr ""\n')
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(1, 8)
      core.root_view:on_text_input("One it")
      test.ok(suggestions()["One item"])
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], 'msgid "One item"\n')
      run("complete")
      test.ok(suggestions()["One item"])
    end
  )

  test.test(
    "groups fenced examples under Markdown headings and keeps jumps local",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "examples.md"
      write(
        path,
        [=[
# Examples
  ```sh
export PROJECT="example"
  ```
Use `<style>` in a template.
## Data
~~~yaml
jobs:
  test: ok
~~~
After the data.
```lua
function Tools:first() end
```
```lua
function Tools:second() end
```
```html
<script>function run() {}</script>
```
# Other
```
# Hidden
```
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local panel = slp.outline
      panel:set_docked(true)
      panel:refresh()
      local roots = panel.tree.items
      test.equal(#roots, 2)
      local examples = roots[1].childs
      test.equal(#examples, 2)
      local shell, data = examples[1], examples[2]
      test.equal(shell.name, "Shell script")
      test.equal(shell.data.last, 4)
      test.equal(shell.childs[1].name, "PROJECT")
      test.equal(data.name, "Data")
      test.equal(#data.childs, 4)
      local yaml, first, second, html = table.unpack(data.childs)
      test.equal(yaml.name, "YAML")
      test.equal(yaml.childs[1].childs[1].name, "test")
      test.equal(first.name, "Lua")
      test.equal(#first.childs[1].childs, 1)
      test.equal(first.childs[1].childs[1].name, "first")
      test.equal(second.childs[1].childs[1].name, "second")
      test.equal(html.childs[1].childs[1].name, "run")
      test.equal(roots[2].childs[1].name, "Code block")
      test.is_nil(workspace.index.names.PROJECT)
      test.is_nil(workspace.index.names["Shell script"])
      ---Verify the actual caret position after a tree click.
      ---@param item table
      ---@param line integer
      ---@param col integer
      local function jump(item, line, col)
        panel.tree:on_item_click(item, "left")
        local n, c = doc:get_selection()
        test.equal(n, line)
        test.equal(c, col)
        panel:refresh()
        test.equal(panel.tree.selected_item, item)
      end
      jump(shell, 2, 3)
      jump(shell.childs[1], 3, 8)
      doc:set_selection(5, 1)
      panel:refresh()
      test.equal(panel.tree.selected_item, roots[1])
      doc:set_selection(11, 1)
      panel:refresh()
      test.equal(panel.tree.selected_item, data)
      panel:apply_filter("second")
      test.ok(second.visible)
      test.equal(first.visible, false)
      panel:apply_filter("")
      jump(second.childs[1].childs[1], 16, 16)
      doc:insert(2, 1, "\n")
      await(function()
        local file = workspace:document_file(doc)
        return file and file.parts.Markdown.change_id == doc:get_change_id()
      end)
      panel:refresh()
      jump(panel.tree.items[1].childs[1], 3, 3)
    end
  )

  test.test(
    "keeps SQL assistance in PHP query strings without adding outline symbols",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "system.php"
      write(
        path,
        [[<?php
class System {
  static function report() {
    query("create table errors_log (" . "id int)");
    query("create index errors_log_index on errors_log (id)");
    echo "Create Page";
    query("SELECT cou FROM errors_log");
  }
}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(3, 10)
      ready_file(path)
      local file = workspace:document_file(doc)
      local tree = slp.outline.document_items(file)
      test.equal(#tree, 1)
      test.equal(tree[1].name, "System")
      test.equal(#tree[1].childs, 1)
      test.equal(tree[1].childs[1].name, "report")
      test.is_nil(file.parts.PostgreSQL)

      doc:set_selection(7, (doc.lines[7]:find(" FROM")))
      workspace:activate(doc)
      await(function() return not workspace.scan end)
      test.equal(workspace.language, "PostgreSQL")
      run("complete")
      test.ok(suggestions().count)
      test.ok(command.perform("autocomplete:complete"))
      test.contains(doc.lines[7]:lower(), "select count from errors_log")
      doc:set_selection(6, (doc.lines[6]:find("Page")))
      workspace:activate(doc)
      test.equal(workspace.language, "PHP")
    end
  )

  test.test(
    "switches languages for editor commands and keeps a mixed outline",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "page.php"
      local other = ctx.root .. PATHSEP .. "helpers.html"
      write(
        other,
        "<script>function outside(number) { return number; }</script>\n"
      )
      write(
        path,
        [=[<article id="content">
<style>.warning { text-align: cen }</style>
<script>function sayHello(person) { return person; }</script>
<script>sayHel</script>
<script>outside(1)</script>
<?php function fromServer() {} ?>
<input type="">
</article>
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      test.equal(workspace.language, "HTML")
      test.ok(workspace.index.names.content)
      test.is_nil(workspace.index.names.sayHello)
      local file = workspace:document_file(doc)
      local tree = slp.outline.document_items(file)
      test.equal(tree[1].name, "article#content")
      test.equal(tree[1].childs[2].childs[1].name, "sayHello")
      ---@param line integer
      ---@param marker string
      local function select_in(line, marker)
        slp.hints.autocomplete.close()
        doc:set_selection(line, (assert(doc.lines[line]:find(marker, 1, true))))
        workspace:activate(doc)
        ready_file(path)
      end
      select_in(2, " }")
      test.equal(workspace.language, "CSS")
      run("complete")
      test.ok(suggestions().center)
      test.ok(command.perform("autocomplete:complete"))
      test.contains(doc.lines[2], "center }</style>")
      select_in(4, "</script>")
      test.equal(workspace.language, "JavaScript")
      test.ok(workspace.index.names.outside)
      test.is_nil(workspace.index.names.fromServer)
      run("complete")
      test.ok(suggestions().sayHello)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[4], "<script>sayHello</script>\n")
      core.root_view:on_text_input("(")
      test.equal(slp.hints.mode, "signature")
      test.equal(slp.hints.rows[1].parameter, "person")
      select_in(6, "fromServer")
      test.equal(workspace.language, "PHP")
      test.ok(workspace.index.names.fromServer)
      test.is_nil(workspace.index.names.outside)
      select_in(7, '">')
      run("complete")
      test.ok(suggestions().password)
      select_in(5, "side")
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, other)
      local line, col = core.active_view.doc:get_selection()
      test.equal(line, 1)
      test.equal(col, ("<script>function "):len() + 1)
    end
  )

  test.test(
    "routes a PHP document without tags to HTML and follows live delimiter edits",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "markup.php"
      write(path, "<div id='badge'>\n\n</div>\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      test.equal(workspace.language, "HTML")
      test.ok(workspace.index.names.badge)
      doc:set_selection(2, 1)
      core.root_view:on_text_input("<script>function inPage() {}")
      test.equal(workspace:language_at(doc), "JavaScript")
      await(
        function() return workspace.index.names.inPage and not workspace.scan end
      )
      doc:save()
      await(function()
        local session = workspace.sessions.JavaScript
        return session.disk[path]
          and not session.pending
          and not session.scanning
      end)
      doc:remove(2, 1, 2, #doc.lines[2])
      doc:set_selection(2, 1)
      await(
        function()
          return workspace.language == "HTML"
            and not workspace.sessions.JavaScript.index.names.inPage
        end
      )
      doc:save()
      await(function() return not workspace.sessions.JavaScript.disk[path] end)
      core.root_view:on_text_input("<?php ")
      test.equal(workspace:language_at(doc), "PHP")
      core.root_view:on_text_input("?>")
      test.equal(workspace:language_at(doc), "HTML")
    end
  )

  test.test(
    "supports Pascal and Inno Setup APIs in the same code section",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "installer.iss"
      write(
        path,
        "[Setup]\nAppName=Example\n[Code]\nprocedure ShowGreeting();\nbegin\n  MsgBo\nend;\n"
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(6, 8)
      workspace:activate(doc)
      ready_file(path)
      test.equal(workspace.language, "Pascal")
      test.ok(workspace.index.names.ShowGreeting)
      run("complete")
      test.ok(suggestions().MsgBox)
      test.ok(command.perform("autocomplete:complete"))
      core.root_view:on_text_input("(")
      test.equal(slp.hints.mode, "signature")
      test.contains(slp.hints.rows[1].text, "MsgBox")
    end
  )

  test.test(
    "finds saved embedded symbols on cold and warm starts and excludes example code",
    function(ctx)
      local page = ctx.root .. PATHSEP .. "page.html"
      local source = ctx.root .. PATHSEP .. "client.js"
      local notes = ctx.root .. PATHSEP .. "notes.md"
      write(page, "<script>function fromPage(n) { return n; }</script>\n")
      write(source, "fromPag\n")
      write(notes, "```javascript\nfunction fromExample() {}\nfromEx\n```\n")
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      ready_file(source)
      for attempt = 1, 2 do
        if attempt == 2 then
          workspace:rebuild()
          ready_file(source)
          test.ok(workspace:stats().cached >= 2)
        end
        doc:set_selection(1, 8)
        run("complete")
        test.ok(suggestions().fromPage)
        test.is_nil(suggestions().fromExample)
        slp.hints.autocomplete.close()
        local file = workspace.index.files[page]
        test.ok(file.reader)
        test.equal(
          file.tags[1].col,
          assert((read(page):find("fromPage", 1, true)))
        )
      end
      local notes_doc = core.open_doc(notes)
      core.root_view:open_doc(notes_doc)
      ready_file(notes)
      notes_doc:set_selection(3, 7)
      run("complete")
      test.equal(workspace.language, "JavaScript")
      test.ok(suggestions().fromExample)
      test.is_nil(workspace.sessions.JavaScript.index.names.fromExample)
    end
  )

  test.test(
    "routes hover independently of the caret and stays current past the local refresh limit",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "many.html"
      local line = 452
      write(
        path,
        "<script>\n"
          .. string.rep("\n", 450)
          .. "function hoverTarget(x) { return x; }\nhoverTar\n</script>\n"
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(1, 1)
      local language = workspace:language_at(doc, line, 12)
      test.equal(language, "JavaScript")
      test.equal(workspace:language_at(doc), "HTML")
      doc:set_selection(line + 1, 9)
      run("complete")
      test.ok(suggestions().hoverTarget)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[line + 1], "hoverTarget\n")
      doc:set_selection(line + 1, 5)
      run("goto-definition")
      test.equal(doc:get_selection(), line)
    end
  )

  for _, ext in ipairs({ "php", "css", "scss" }) do
    test.test("completes class and ID selectors in ." .. ext, function(ctx)
      local path = ctx.root .. PATHSEP .. "page." .. ext
      local sheet = ctx.root
        .. PATHSEP
        .. (ext == "scss" and "base.scss" or "base.css")
      write(sheet, "#CodeMirror, .CodeMirror, #Control, .card-title {}\n")
      local embedded = ext == "php"
      local body = "  { }\nbutton.OLD:hover { }\n  { }\n  { }\n"
      write(
        path,
        embedded and "<?php echo 1 ?>\n<style>\n" .. body .. "</style>\n"
          or body
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      local line = embedded and 3 or 1
      doc:set_selection(line, 2)
      workspace:activate(doc)
      ready_file(path)
      local ac = slp.hints.autocomplete
      test.ok(workspace.index.names.CodeMirror)
      core.root_view:on_text_input(".")
      test.ok(suggestions().CodeMirror)
      test.is_nil(suggestions().Control)
      core.root_view:on_text_input("C")
      core.root_view:on_text_input("o")
      test.ok(ac.map_manually.slp)
      test.equal(suggestions().CodeMirror.info, "Class")
      test.is_nil(suggestions().Control)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[line], " .CodeMirror { }\n")
      run("complete")
      test.ok(suggestions().CodeMirror)
      local change = doc:get_change_id()
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc:get_change_id(), change)

      doc:set_selection(line + 1, 8)
      core.root_view:on_text_input("card-")
      test.ok(suggestions()["card-title"])
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[line + 1], "button.card-title:hover { }\n")

      doc:set_selection(line + 2, 2)
      core.root_view:on_text_input("#")
      test.ok(suggestions().Control)
      test.is_nil(suggestions()["card-title"])
      core.root_view:on_text_input("Co")
      test.equal(suggestions().CodeMirror.info, "Id")
      test.ok(suggestions().Control)
      test.is_nil(suggestions()["card-title"])
      ac.close()

      doc:set_selection(line + 3, 2)
      core.root_view:on_text_input("Cod")
      run("complete")
      if ac.map_manually.slp then test.is_nil(suggestions().CodeMirror) end
    end)
  end

  test.test(
    "completes markup selectors in an embedded stylesheet",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "template.php"
      write(ctx.root .. PATHSEP .. "base.css", ".other {}\n.Banner-title {}\n")
      write(
        path,
        [=[<main class="banner Banner-title <?= $variant ?>" id="Banner-top">
<style>
 { }
 { }
</style>
</main>
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(3, 1)
      workspace:activate(doc)
      ready_file(path)
      test.equal(workspace.language, "CSS")
      local tree = slp.outline.document_items(workspace:document_file(doc))
      test.equal(#tree, 1)
      test.equal(#tree[1].childs, 1)
      core.root_view:on_text_input(".Banner-")
      test.contains(suggestions()["Banner-title"].desc, "base.css:2")
      test.is_nil(suggestions()["Banner-top"])
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], ".Banner-title { }\n")
      doc:set_selection(4, 1)
      core.root_view:on_text_input("#Banner-")
      test.is_nil(suggestions()["Banner-title"])
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[4], "#Banner-top { }\n")
    end
  )

  for _, ext in ipairs({ "css", "scss" }) do
    test.test(
      "shares saved and unsaved markup selectors with ." .. ext,
      function(ctx)
        local path = ctx.root .. PATHSEP .. "theme." .. ext
        local html = ctx.root .. PATHSEP .. "items.html"
        local php = ctx.root .. PATHSEP .. "menu.php"
        write(html, '<div CLASS="row Item-name" id="Item-target"></div>\n')
        write(php, "<p class=Item-entry id=Item-action><?= $item ?></p>\n")
        write(path, ".Item-\n#Item-\n")
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        local ac = slp.hints.autocomplete
        ---@param line integer
        local function complete(line)
          ac.close()
          doc:set_selection(line, #doc.lines[line])
          run("complete")
          return suggestions()
        end
        for pass = 1, 2 do
          if pass == 2 then workspace:rebuild() end
          ready_file(path)
          if pass == 2 then test.ok(workspace:stats().cached >= 3) end
          local classes = complete(1)
          test.ok(classes["Item-name"])
          test.ok(classes["Item-entry"])
          test.is_nil(classes["Item-target"])
          local ids = complete(2)
          test.ok(ids["Item-target"])
          test.ok(ids["Item-action"])
          test.is_nil(ids["Item-name"])
          ac.close()
        end
        local markup = core.open_doc(html)
        core.root_view:open_doc(markup)
        markup:insert(
          1,
          (assert(markup.lines[1]:find("name", 1, true))),
          "live-"
        )
        core.root_view:open_doc(doc)
        await(function() return workspace.index.names["Item-live-name"] end)
        local classes = complete(1)
        test.ok(classes["Item-live-name"])
        test.is_nil(classes["Item-name"])
        ac.close()
        doc:set_selection(1, #doc.lines[1])
        core.root_view:on_text_input("live-name")
        ac.close()
        run("goto-definition")
        test.equal(core.active_view.doc.abs_filename, html)
        local line, col = markup:get_selection()
        test.equal(line, 1)
        test.equal(col, markup.lines[1]:find("Item-live-name", 1, true))
      end
    )
  end

  local menu = [=[<a class="close outside" id="unrelated"></a>
<div id="sidemenu" class="menu">
  <div class="top"><a class="close" id="dismiss"></a></div>
  <input class="field">
  <?php echo $links ?>
  <ul class="user" id="accounts"><li><a class="account"></a></li></ul>
</div>
<div id="search"><input class="box"></div>
]=]

  test.test(
    "narrows selectors in a PHP style block to the current template",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "panel.php"
      write(path, "<style>\n#sidemenu\n</style>\n" .. menu)
      write(
        ctx.root .. PATHSEP .. "other.html",
        '<nav id="sidemenu"><b class="other"></b></nav>\n'
      )
      write(ctx.root .. PATHSEP .. "global.css", ".unrelated {}\n.close {}\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(2, #doc.lines[2])
      workspace:activate(doc)
      ready_file(path)
      core.root_view:on_text_input(" ")
      local tags = suggestions()
      test.ok(tags.div and tags.a and tags.li and tags.ul and tags.input)
      test.is_nil(tags.b)
      test.is_nil(tags.style)
      core.root_view:on_text_input(".")
      local classes = suggestions()
      test.ok(
        classes.top and classes.close and classes.user and classes.account
      )
      test.ok(classes.field)
      test.is_nil(classes.outside)
      test.is_nil(classes.menu)
      test.is_nil(classes.box)
      test.is_nil(classes.unrelated)
      test.is_nil(classes.other)
      test.contains(classes.close.desc, "panel.php:6")
      core.root_view:on_text_input("cl")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "#sidemenu .close\n")
      run("goto-definition")
      test.equal(core.active_view.doc, doc)
      local line, col = doc:get_selection()
      test.equal(line, 6)
      test.equal(col, doc.lines[6]:find("close", 1, true))
    end
  )

  for _, ext in ipairs({ "css", "scss" }) do
    test.test(
      "filters nested selectors in saved templates from ." .. ext,
      function(ctx)
        local path = ctx.root .. PATHSEP .. "screen." .. ext
        local template = ctx.root .. PATHSEP .. "menu.php"
        write(template, menu)
        write(
          path,
          [=[#sidemenu > . {}
#sidemenu # {}
#sidemenu > # {}
div#sidemenu > ul.user li > a. {}
#sidemenu > .top + . {}
#sidemenu > .top ~ . {}
#sidemenu > .user .missing . {}
#sidemenu > u {}
#search, #sidemenu .cl {}
#sidemenu > .top > a > . {}
]=]
        )
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        local ac = slp.hints.autocomplete
        ---@param line integer
        local function at(line)
          ac.close()
          doc:set_selection(line, (assert(doc.lines[line]:find(" {", 1, true))))
          run("complete")
          return ac.map_manually.slp and suggestions() or {}
        end
        for pass = 1, 2 do
          if pass == 2 then workspace:rebuild() end
          ready_file(path)
          if pass == 2 then test.ok(workspace:stats().cached >= 2) end
          local classes = at(1)
          test.ok(classes.top and classes.field and classes.user)
          test.is_nil(classes.close)
          test.is_nil(classes.account)
          test.is_nil(classes.box)
          local ids = at(2)
          test.ok(ids.dismiss and ids.accounts)
          test.is_nil(ids.unrelated)
          test.is_nil(ids.sidemenu)
          test.is_nil(ids.search)
          test.is_nil(at(3).dismiss)
          test.ok(at(3).accounts)
          test.ok(at(4).account)
          test.is_nil(at(4).close)
          test.ok(at(5).field)
          test.is_nil(at(5).user)
          test.ok(at(6).user)
          test.is_nil(at(6).account)
          test.is_nil(next(at(7)))
          test.ok(at(8).ul)
          test.ok(at(9).close)
          test.is_nil(next(at(10)))
          test.is_nil(rawget(workspace.index.files[template], "tags"))
        end
        at(8)
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[8], "#sidemenu > ul {}\n")
      end
    )
  end

  test.test(
    "moves cached descendants when an earlier closing tag changes",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "reparent.html"
      write(
        path,
        [=[<style>.panel .</style>
<div class="panel">
  <span class="first"></span>
  <span class="second"></span>
</div>
<div class="panel"><em class="third"></em></div>
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(1, #"<style>.panel ." + 1)
      workspace:activate(doc)
      ready_file(path)
      ---Complete the selector at the same position after each change.
      local function current()
        slp.hints.autocomplete.close()
        doc:set_selection(1, #"<style>.panel ." + 1)
        await(
          function()
            return workspace.index.files[path].change_id == doc:get_change_id()
          end
        )
        run("complete")
        return suggestions()
      end
      local before = current()
      test.ok(before.first and before.second and before.third)
      doc:insert(3, #doc.lines[3], "</div>")
      local after = current()
      test.ok(after.first and after.third)
      test.is_nil(after.second)
    end
  )

  for _, ext in ipairs({ "css", "scss" }) do
    test.test(
      "matches attribute selectors in saved markup from ." .. ext,
      function(ctx)
        local path = ctx.root .. PATHSEP .. "screen." .. ext
        local template = ctx.root .. PATHSEP .. "form.php"
        write(
          template,
          [=[<main id="search">
  <input CLASS="box wide" TYPE=text disabled data-key="42" aria-label="Find items">
  <input class="action" type="submit" name="submit" data-key="73">
  <a href="docs/report.pdf" lang="en-US" class="report">Read</a>
  <a href="help.html" lang="fr" class="help">Help</a>
</main>
<input type="hidden" data-hidden="outside" class="other">
]=]
        )
        local cases = {
          "#search input[¦] {}",
          '#search input[ty¦po="text"] {}',
          '#search input[type="¦"] {}',
          "#search input[type = 'te¦xt'] {}",
          "#search input[disabled][data-key=¦] {}",
          "#search input[disabled][aria-label=Fi¦] {}",
          "#search input[class~=¦] {}",
          '#search input[class="¦"] {}',
          '#search input[type="TEXT" i].¦ {}',
          '#search input[type="TEXT" s].¦ {}',
          "#search [disabled][data-¦] {}",
          '#search [class~="wide"].¦ {}',
          "#search a[lang|=en].¦ {}",
          '#search a[href^="docs/"].¦ {}',
          '#search a[href$=".pdf"].¦ {}',
          '#search a[href*="rep"].¦ {}',
          '#search a[href="help.html" ¦] {}',
          "[data-h¦] {}",
          "[type=submit] + a.¦ {}",
          "#search input[type=te¦] {}",
          "[disabled] + input[na¦] {}",
          "#search input[type=TEXT].¦ {}",
          "[data-key=missing].¦ {}",
          "[href$¦] {}",
          '#search input[aria-label="Find¦ items"] {}',
          "a[lang|=¦] {}",
          "a[href$=¦] {}",
          "[href ¦] {}",
          'a[href$=".p¦"] {}',
          'a[href*="rep¦"] {}',
        }
        write(path, (table.concat(cases, "\n"):gsub("¦", "")) .. "\n")
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        local ac = slp.hints.autocomplete
        ---@param n integer
        local function at(n)
          ac.close()
          doc:set_selection(n, (assert(cases[n]:find("¦"))))
          run("complete")
          return ac.map_manually.slp and suggestions() or {}
        end
        for pass = 1, 2 do
          if pass == 2 then workspace:rebuild() end
          ready_file(path)
          if pass == 2 then test.ok(workspace:stats().cached >= 2) end
          local names = at(1)
          test.ok(
            names.disabled
              and names.type
              and names["aria-label"]
              and names["data-key"]
          )
          test.is_nil(names.href)
          test.is_nil(names["data-hidden"])
          test.ok(at(2).type)
          local values = at(3)
          test.ok(values.text and values.submit)
          test.is_nil(values.hidden)
          test.is_nil(values.password)
          test.ok(at(4).text)
          test.ok(at(5)["42"])
          test.ok(at(6)["Find items"])
          local tokens = at(7)
          test.ok(tokens.box and tokens.wide and tokens.action)
          test.is_nil(tokens["box wide"])
          test.ok(at(8)["box wide"])
          local folded = at(9)
          test.ok(folded.box and folded.wide)
          test.is_nil(folded.action)
          test.is_nil(next(at(10)))
          test.ok(at(11)["data-key"])
          test.ok(at(12).box)
          for n = 13, 16 do
            local result = at(n)
            test.ok(result.report, cases[n])
            test.is_nil(result.help)
          end
          local flags = at(17)
          test.ok(flags.i and flags.s)
          test.ok(at(18)["data-hidden"])
          test.ok(at(19).report)
          test.ok(at(20).text)
          test.ok(at(21).name)
          test.ok(at(22).box)
          test.is_nil(next(at(23)))
          test.ok(at(24)["$="])
          test.ok(at(25)["Find items"])
          local languages = at(26)
          test.ok(languages.en and languages["en-US"])
          test.ok(at(29)[".pdf"])
          test.ok(at(30)["report.pdf"])
          test.ok(at(27)["docs/report.pdf"])
          local operators = at(28)
          for _, op in ipairs { "=", "~=", "|=", "^=", "$=", "*=" } do
            test.ok(operators[op])
          end
        end
        ---Check the source after accepting a completion.
        ---@param n integer
        ---@param expected string
        local function accept(n, expected)
          at(n)
          test.ok(command.perform("autocomplete:complete"))
          test.equal(doc.lines[n], expected .. "\n")
        end
        accept(2, '#search input[type="text"] {}')
        accept(4, "#search input[type = 'text'] {}")
        accept(5, '#search input[disabled][data-key="42"] {}')
        accept(6, '#search input[disabled][aria-label="Find items"] {}')
        accept(20, "#search input[type=text] {}")
        accept(24, "[href$=] {}")
        accept(29, 'a[href$=".pdf"] {}')
        accept(25, '#search input[aria-label="Find items"] {}')
      end
    )
  end

  test.test(
    "completes attributes while typing in a PHP stylesheet",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "page.php"
      write(
        path,
        [=[<style>
#menu a
</style>
<nav id="menu"><a data-state="current" href="<?= $url ?>" title="Go home">Home</a></nav>
<a data-state="other">Other</a>
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(2, #doc.lines[2])
      workspace:activate(doc)
      ready_file(path)
      local ac = slp.hints.autocomplete
      core.root_view:on_text_input("[")
      local names = suggestions()
      test.ok(names.href and names.title and names["data-state"])
      core.root_view:on_text_input("data-s")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "#menu a[data-state\n")
      core.root_view:on_text_input('="')
      local values = suggestions()
      test.ok(values.current)
      test.is_nil(values.other)
      core.root_view:on_text_input("cur")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], '#menu a[data-state="current\n')
      core.root_view:on_text_input('"][href="')
      test.is_nil(ac.map_manually.slp)
      core.root_view:on_text_input('"]')
      doc:set_selection(2, #"#menu a[data-st" + 1)
      run("goto-definition")
      local line, col = doc:get_selection()
      test.equal(line, 4)
      test.equal(col, doc.lines[4]:find("data-state", 1, true))
    end
  )

  test.test(
    "completes CSS properties and values in HTML and template style attributes",
    function(ctx)
      for _, ext in ipairs { "html", "php" } do
        local path = ctx.root .. PATHSEP .. "inline." .. ext
        local color = ext == "php" and "<?= $ink ?>" or "red"
        local prefix = '<div style="margin:0"></div><p style="'
        local suffix = '" title="tip"></p>\n'
        write(
          path,
          prefix
            .. suffix
            .. "<i STYLE='color:"
            .. color
            .. "; text-align:\n  ceter'></i>\n<b style=\n"
        )
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        doc:set_selection(4, #doc.lines[4])
        workspace:activate(doc)
        ready_file(path)
        -- Typing the opening quote can trigger the first CSS library scan.
        core.root_view:on_text_input('"')
        test.equal(workspace.language, "CSS")
        local ac = slp.hints.autocomplete
        await(function() return ac.is_open() and ac.map_manually.slp end)
        test.ok(next(suggestions()))
        test.is_nil(suggestions().center)
        core.root_view:on_text_input("backgr")
        test.ok(suggestions().background)
        ac.close()
        doc:set_selection(1, #prefix + 1)
        run("complete")
        test.is_nil(suggestions().auto)
        core.root_view:on_text_input("text-")
        test.ok(suggestions()["text-align"])
        core.root_view:on_text_input("al")
        test.is_nil(suggestions()["align-items"])
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[1], prefix .. "text-align" .. suffix)
        core.root_view:on_text_input(":")
        test.ok(suggestions().center and suggestions().left)
        test.is_nil(suggestions().hover)
        core.root_view:on_text_input(" ce")
        test.ok(command.perform("autocomplete:complete"))
        core.root_view:on_text_input("; ")
        test.is_nil(suggestions().center)
        core.root_view:on_text_input("dis")
        test.ok(suggestions().display)
        test.ok(command.perform("autocomplete:complete"))
        core.root_view:on_text_input(": inline-b")
        test.ok(suggestions()["inline-block"])
        test.ok(command.perform("autocomplete:complete"))
        test.equal(
          doc.lines[1],
          prefix .. "text-align: center; display: inline-block" .. suffix
        )
        doc:set_selection(3, 5)
        core.root_view:on_text_input("n")
        test.ok(suggestions().center)
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[3], "  center'></i>\n")
        doc:set_selection(1, (doc.lines[1]:find("tip")))
        workspace:activate(doc)
        test.equal(workspace.language, "HTML")
      end
    end
  )

  test.test(
    "completes CSS values on the first manual request in style attributes",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "first.html"
      write(path, '<span style="display:" title="tip"></span>\n')
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(1, (doc.lines[1]:find('" title')))
      run("complete")
      local ac = slp.hints.autocomplete
      await(function() return ac.is_open() and ac.map_manually.slp end)
      test.ok(suggestions().flex and suggestions()["inline-block"])
      test.is_nil(suggestions().center)
    end
  )

  test.test(
    "cancels a pending library completion when leaving a style attribute",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "cold.html"
      write(path, '<div style="text-align"></div>\n')
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(1, (doc.lines[1]:find('">')))
      core.root_view:on_text_input(":")
      test.ok(slp.hints.waiting)
      doc:set_selection(1, 1)
      await(function() return not slp.hints.waiting end)
      test.not_ok(slp.hints.autocomplete.is_open())
    end
  )

  test.test(
    "preserves an inline style block during attribute completion",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "single.html"
      local prefix = '<style>button[title="'
      local suffix = "</style><button title='Say \"Hi\"'>Hi</button>"
      write(path, prefix .. suffix .. "\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(1, #prefix + 1)
      workspace:activate(doc)
      ready_file(path)
      core.root_view:on_text_input("Sa")
      test.ok(suggestions()['Say "Hi"'])
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], prefix .. [[Say \"Hi\"]] .. suffix .. "\n")
    end
  )

  test.test(
    "uses the HTML catalog in a standalone stylesheet without markup",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "new.css"
      write(
        path,
        'input[ty] {}\ninput[type="pa"] {}\nbutton[type=""] {}\n[dis] {}\n'
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      ---@param n integer
      ---@param prefix string
      local function at(n, prefix)
        slp.hints.autocomplete.close()
        doc:set_selection(n, #prefix + 1)
        run("complete")
        return suggestions()
      end
      test.ok(at(1, "input[ty").type)
      test.ok(at(2, 'input[type="pa').password)
      local button = at(3, 'button[type="')
      test.ok(button.submit)
      test.is_nil(button.password)
      test.ok(at(4, "[dis").disabled)
      test.is_nil(workspace.sessions.HTML)
    end
  )

  test.test("narrows quoted attribute values by element", function(ctx)
    local path = ctx.root .. PATHSEP .. "form.html"
    write(
      path,
      '<input type="">\n<button type="">\n<script type=""></script>\n<input autocomplete="">\n'
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    doc:set_selection(1, 14)
    run("complete")
    test.ok(suggestions().password)
    slp.hints.autocomplete.close()
    doc:set_selection(2, 15)
    run("complete")
    test.ok(suggestions().submit)
    test.is_nil(suggestions().password)
    slp.hints.autocomplete.close()
    doc:set_selection(3, 15)
    run("complete")
    test.ok(suggestions().module)
    test.is_nil(suggestions().submit)
    slp.hints.autocomplete.close()
    doc:set_selection(4, 22)
    run("complete")
    test.ok(suggestions()["new-password"])
  end)

  for _, case in ipairs {
    {
      "php",
      "<?php\narray_slice($items, offset: 0, ",
      "length: ",
      "array: ",
      "offset: ",
    },
    {
      "py",
      "def write(data, /, mode='w', binary=False): pass\nwrite(text, binary=True, ",
      "mode=",
      "data=",
      "binary=",
    },
    {
      "swift",
      "func log(_ text: String, indent: Int) {}\nlog(message, ",
      "indent: ",
      "text: ",
      "_: ",
    },
    {
      "kt",
      "fun log(text: String, indent: Int) {}\nlog(message, ",
      "indent = ",
      "text = ",
      "message = ",
    },
  } do
    test.test(
      "completes available named arguments in ." .. case[1],
      function(ctx)
        local path = ctx.root .. PATHSEP .. "arguments." .. case[1]
        write(path, case[2] .. "\n")
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        ready_file(path)
        doc:set_selection(2, #doc.lines[2])
        run("complete")
        local items = suggestions()
        test.ok(items[case[3]], case[3])
        test.is_nil(items[case[4]])
        test.is_nil(items[case[5]])
      end
    )
  end

  test.test(
    "resolves a Meson option across files and follows its feature methods",
    function(ctx)
      local path, options =
        ctx.root .. PATHSEP .. "meson.build",
        ctx.root .. PATHSEP .. "meson.options"
      write(
        options,
        "option('with-image',\n  type: 'feature', description: 'Image support')\n"
      )
      write(
        path,
        [[images = get_option('with-image')
images.
filesys = import('fs')
filesys.
get_option('with-im')
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      for i, name in ipairs { "enabled", "is_file" } do
        doc:set_selection(i * 2, #doc.lines[i * 2])
        run("complete")
        test.ok(suggestions()[name], name)
      end
      doc:set_selection(5, #doc.lines[5] - 2)
      run("complete")
      test.contains(suggestions()["with-image"].desc, "Image support")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[5], "get_option('with-image')\n")
      doc:set_selection(5, 17)
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, options)
      test.equal(core.active_view.doc:get_selection(), 1)
    end
  )

  ---@param doc core.doc
  ---@param line integer
  local function members_at(doc, line)
    doc:set_selection(line, #doc.lines[line])
    run("complete")
    local items = suggestions()
    slp.hints.autocomplete.close()
    return items
  end

  test.test(
    "resolves multiline Meson dependencies, nested arguments, aliases and chained calls",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "meson.build"
      write(
        path,
        [[luajit_dep = meson.get_compiler('c')
luajit_dep.
luajit_dep = dependency('luajit', required : false,
            default_options: ['default_library=static']
        )
luajit_dep.
saved = luajit_dep
luajit_dep = files('source.c')
luajit_dep.
saved.
partial = dependency(
  'lib)', # a closing ) in a string or comment is data
  required: get_option('optional'),
).partial_dependency(
  compile_args: true
)
partial.
dependency(
  'test', required: false
).
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local first = members_at(doc, 2)
      test.ok(first.has_header)
      test.is_nil(first.get_variable)
      local second = members_at(doc, 6)
      test.ok(
        second.found
          and second.version
          and second.get_variable
          and second.partial_dependency
      )
      test.is_nil(second.has_header)
      test.is_nil(second.flatten)
      local third = members_at(doc, 9)
      test.ok(third.flatten)
      test.is_nil(third.get_variable)
      for _, line in ipairs { 10, 17, 20 } do
        local names = members_at(doc, line)
        test.ok(names.partial_dependency, "dependency at line " .. line)
        test.is_nil(names.has_header)
        test.is_nil(names.flatten)
      end
      doc:set_selection(6, 5)
      run("show-symbol-info")
      local rows = slp.hints.rows
      test.contains(rows[#rows].text, "· dep ·")
      test.is_nil(workspace.index.files[path].tags[2].typeref)
      local disk = workspace.sessions.Meson.disk[path]
      test.contains(disk.tags[2].declaration, "default_library=static")
      for _, pair in ipairs { { 2, 1 }, { 6, 3 }, { 9, 8 } } do
        doc:set_selection(pair[1], 5)
        run("goto-definition")
        test.equal(doc:get_selection(), pair[2])
      end
    end
  )

  test.test(
    "opens dependency methods on a typed dot after nested Meson branches",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "meson.build"
      write(
        path,
        [[if get_option('jit')
  if not use_system_lua
    luajit_dep = subproject(
      'luajit',
      default_options: ['default_library=static']
    ).get_variable('luajit_dep')
  else
    luajit_dep = dependency('luajit', required : false,
      default_options: ['default_library=static']
    )
  endif
  if luajit_dep
  endif
  luajit_dep.partial_dependency(
endif
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(12, #doc.lines[12])
      core.root_view:on_text_input(".")
      local items = suggestions()
      test.ok(
        items.found
          and items.version
          and items.get_variable
          and items.partial_dependency
      )
      test.is_nil(items.has_header)
      test.is_nil(items.get_compiler)
      slp.hints.autocomplete.close()
      doc:set_selection(14, #doc.lines[14])
      run("show-signature")
      test.ok(slp.hints.floating_visible)
      test.contains(slp.hints.rows[1].text, "partial_dependency")
    end
  )

  test.test(
    "combines only the Meson assignments that can reach the caret",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "meson.build"
      write(
        path,
        [[obj = files('old')
if use_external
  obj = dependency('external')
  obj.
elif use_native
  obj.
  obj = meson.get_compiler('c')
  obj.
else
  obj = executable('demo', 'source.c')
  obj.
endif
obj.
obj = files('new')
obj.
if use_external
  obj = dependency('extra')
endif
obj.
saved = obj
obj = meson.get_compiler('c')
saved.
obj.
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      for _, expected in ipairs {
        { 4, "get_variable" },
        { 6, "flatten" },
        { 8, "has_header" },
        { 11, "full_path" },
        { 13, "get_variable has_header full_path" },
        { 15, "flatten" },
        { 19, "flatten get_variable" },
        { 22, "flatten get_variable" },
        { 23, "has_header" },
      } do
        local names = members_at(doc, expected[1])
        for _, key in ipairs {
          "get_variable",
          "has_header",
          "full_path",
          "flatten",
        } do
          local wanted = expected[2]:find(key, 1, true) ~= nil
          test.equal(
            names[key] ~= nil,
            wanted,
            key .. " at line " .. expected[1]
          )
        end
      end
    end
  )

  for _, extension in ipairs { "py", "bzl" } do
    test.test(
      "combines conditional values until the next write in ." .. extension,
      function(ctx)
        local path = ctx.root .. PATHSEP .. "branch." .. extension
        write(
          path,
          [[def run(flag):
    obj = []
    if flag:
        obj = "text"
    else:
        obj.
        obj = {}
    obj.
    obj = []
    obj.
]]
        )
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        ready_file(path)
        for _, line in ipairs { 6, 10 } do
          local names = members_at(doc, line)
          test.ok(names.append)
          test.is_nil(names.upper)
          test.is_nil(names.keys)
        end
        local names = members_at(doc, 8)
        test.ok(names.upper and names.keys)
        test.is_nil(names.append)
        doc:set_selection(8, 6)
        run("goto-definition")
        local prompt = core.command_view
        test.ok(prompt:is_open())
        prompt:update_suggestions("")
        test.equal(#prompt.suggestions, 2)
        test.equal(prompt.suggestions[1].tag.line, 7)
        test.equal(prompt.suggestions[2].tag.line, 4)
      end
    )
  end

  test.test("uses declarative branch rules for GDScript locals", function(ctx)
    local path = ctx.root .. PATHSEP .. "branch.gd"
    write(
      path,
      [[func run(flag):
    var obj = "string"
    if flag:
        obj = Node.new()
        obj.
    obj.
]]
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    local inside, after = members_at(doc, 5), members_at(doc, 6)
    test.ok(inside.get_parent)
    test.is_nil(inside.to_upper)
    test.ok(after.get_parent and after.to_upper)
  end)

  test.test(
    "prefers a declared type and follows a later assignment in Python",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "explicit.py"
      write(
        path,
        [[data: list = build()
data.
data = {}
data.
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local first, last = members_at(doc, 2), members_at(doc, 4)
      test.ok(first.append)
      test.is_nil(first.keys)
      test.ok(last.keys)
      test.is_nil(last.append)
    end
  )

  test.test(
    "rechecks a changed assignment before the next indexing tick",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "meson.build"
      write(path, "lib = files('source.c')\nlib\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(1, 1, 1, #doc.lines[1])
      doc:text_input("lib = dependency('zlib')")
      doc:set_selection(2, #doc.lines[2])
      core.root_view:on_text_input(".")
      local items = suggestions()
      test.ok(items.partial_dependency)
      test.is_nil(items.flatten)
      test.contains(
        workspace.sessions.Meson.disk[path].tags[1].declaration,
        "files"
      )
    end
  )

  test.test(
    "follows Meson objects and offers unused keyword arguments for the current call",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "meson.build"
      write(
        path,
        [[project('demo', 'c')
cc = meson.get_compiler('c')
lib = dependency('libpng', required: false)
app = executable('demo', 'main.c')
cc.
lib.
app.
host_machine.
executable('other', files('a.c', 'b.c'),
  install: true,
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      for i, name in ipairs { "has_header", "found", "full_path", "cpu_family" } do
        doc:set_selection(i + 4, #doc.lines[i + 4])
        run("complete")
        local names = suggestions()
        test.ok(names[name], name)
        test.is_nil(names.dependency)
        if i == 2 then test.is_nil(names.has_header) end
      end
      doc:set_selection(10, #doc.lines[10])
      core.root_view:on_text_input(" ")
      test.contains(suggestions()["dependencies: "].desc, "```meson\n")
      test.is_nil(suggestions()["install: "])
      test.is_nil(suggestions()["required: "])
      core.root_view:on_text_input("dependenc")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[10], "  install: true, dependencies: \n")
    end
  )

  test.test(
    "filters and jumps to CSS rules while keeping class and ID definitions searchable",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "layout.css"
      write(
        path,
        [[fieldset {}
fieldset legend { color: #fff; }
  fieldset.closed legend,
  fieldset.closed > div { display: none; }
@media screen {
  #form .toggle:hover { color: red; }
}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local panel = slp.outline
      panel:set_docked(true)
      panel:refresh()
      local rows = panel.tree.items
      test.equal(#rows, 4)
      local title = "fieldset.closed legend, fieldset.closed > div"
      test.equal(rows[3].label, title)
      panel:apply_filter("closed")
      test.ok(rows[3].visible)
      test.not_ok(rows[2].visible)
      panel:apply_filter("")
      panel.tree:on_item_click(rows[3], "left")
      local line, col = doc:get_selection()
      test.equal(line, 3)
      test.equal(col, 3)
      doc:set_selection(4, 29)
      panel:refresh()
      test.equal(panel.tree.selected_item, rows[3])
      run("view-document-symbols")
      core.root_view:on_text_input("closed > div")
      test.equal(panel.tree.selected_item.label, title)
      test.not_ok(rows[2].visible)
      panel.filter:set_text("")
      panel:unfocus()
      workspace:rebuild()
      ready_file(path)
      test.ok(workspace:stats().cached > 0)
      panel:refresh()
      test.equal(panel.tree.items[4].childs[1].label, "#form .toggle:hover")
      local disk = workspace.sessions.CSS.disk[path]
      local found = {}
      for _, tag in ipairs(disk.tags) do
        found[tag.name] = tag
      end
      test.equal(found.toggle.col, 10)
      test.equal(found.form.col, 4)
      test.is_nil(found.fff)
      test.ok(workspace.index:complete("tog", path).toggle)
      test.is_nil(workspace.index:complete("fi", path).fieldset)
    end
  )

  for _, ext in ipairs({ "css", "scss" }) do
    test.test("tracks shorthand arguments and layers in ." .. ext, function(ctx)
      local path = ctx.root .. PATHSEP .. "shorthand." .. ext
      write(path, ".sample {\n  \n}\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(2, 3)
      ---@param text string
      local function type_value(text)
        core.root_view:on_text_input(text)
        return suggestions()
      end
      local margin = type_value("margin: ")
      test.contains(margin.auto.desc, "margin: 0 auto;")
      test.contains(margin.auto.desc, "top | right | bottom | left")
      test.equal(#slp.hints.rows, 4)
      test.equal(slp.hints.rows[4].parameter, "top")
      local second = type_value("calc(1rem + 2px) ")
      test.is_nil(second.inherit)
      test.ok(second.auto)
      test.equal(slp.hints.rows[3].parameter, "right")
      run("show-signature")
      test.equal(slp.hints.rows[1].parameter, "horizontal")
      type_value("auto 2px ")
      test.equal(slp.hints.rows[1].parameter, "left")
      local bg = type_value("0; background: ")
      test.ok(bg["url()"] and bg.red and bg.center and bg["no-repeat"])
      test.is_nil(bg.cover)
      test.contains(bg.center.desc, "/ cover")
      local image = type_value('url("a,b.png") ')
      test.is_nil(image["url()"])
      test.is_nil(image.inherit)
      test.ok(image.center and image["no-repeat"])
      local size = type_value("center / ")
      test.ok(size.cover and size.contain and size.auto)
      test.is_nil(size.left)
      test.is_nil(size.red)
      test.equal(slp.hints.rows[1].parameter, "/ size")
      local next_values = type_value("cover no-repeat repeat ")
      test.is_nil(next_values.cover)
      test.is_nil(next_values["repeat"])
      test.is_nil(next_values.center)
      test.ok(next_values.fixed and next_values.blue)
      local layer = type_value(", ")
      test.ok(layer["url()"] and layer["repeat"] and layer.center)
      test.is_nil(layer.inherit)
      local color = type_value("red ")
      test.is_nil(color.black)
      test.ok(color.center)
    end)
  end

  test.test(
    "opens the indexed interface at its real source positions",
    function()
      local plugin = require("plugins.slp.protocol.definitions").root
      local panel = slp.outline
      panel:set_docked(true)
      ---Open a fixture relative to the plugin root.
      ---@param relative string
      local function open(relative)
        local path = plugin
          .. PATHSEP
          .. "languages"
          .. PATHSEP
          .. relative:gsub("/", PATHSEP)
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        await(function()
          panel:refresh()
          return panel.document == doc and panel.file and not workspace.scan
        end)
        local rows = {}
        ---@param items? table[]
        local function visit(items)
          for _, row in ipairs(items or {}) do
            if row.name == "AnyList" then test.is_nil(rows.AnyList) end
            rows[row.name] = row
            visit(row.childs)
          end
        end
        visit(panel.tree.items)
        return doc, rows
      end
      local doc, rows = open("haxe/libraries/stdlib/Array.hx")
      test.ok(rows.Array and rows.push)
      test.is_nil(rows.item)
      doc, rows = open("c3/libraries/stdlib/collections/anylist.c3i")
      test.ok(rows.AnyList.data)
      test.equal(
        rows.get_any.data.outline_scope,
        "std.collections.anylist.AnyList"
      )
      panel.tree:on_item_click(rows.get_any, "left")
      local line, col = doc:get_selection()
      test.equal(line, 24)
      test.equal(doc.lines[line]:sub(col, col + 6), "get_any")
    end
  )

  test.test(
    "limits EditorConfig keys to the preamble or a section",
    function(ctx)
      local path = ctx.root .. PATHSEP .. ".editorconfig"
      write(path, "# [ignored]\n\n[lib/[ab]*.lua]\n  \n; note\n\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      test.equal(workspace.language, "EditorConfig")
      local ac = slp.hints.autocomplete
      doc:set_selection(2, 1)
      run("complete")
      local items = suggestions()
      test.ok(items.root)
      test.is_nil(items.indent_style)
      test.contains(items.root.desc, "parent")
      test.ok(command.perform("autocomplete:complete"))
      core.root_view:on_text_input(" = ")
      items = suggestions()
      test.ok(items["true"] and items["false"] and items.unset)
      test.is_nil(items.space)
      ac.close()
      doc:set_selection(4, 3)
      run("complete")
      items = suggestions()
      test.is_nil(items.root)
      for _, name in ipairs {
        "indent_style",
        "indent_size",
        "tab_width",
        "charset",
        "end_of_line",
        "insert_final_newline",
        "trim_trailing_whitespace",
        "spelling_language",
      } do
        test.ok(items[name], name)
      end
      core.root_view:on_text_input("indent_st")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[4], "  indent_style\n")
      core.root_view:on_text_input(" = ")
      items = suggestions()
      test.ok(items.tab and items.space and items.unset)
      test.contains(items.space.desc, "indent_style = space")
      test.contains(items.tab.desc, "hard tabs")
      test.is_nil(items["true"])
      test.is_nil(items.charset)
      core.root_view:on_text_input("sp")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[4], "  indent_style = space\n")
      for _, row in ipairs { 1, 3, 5 } do
        ac.close()
        doc:set_selection(row, #doc.lines[row])
        run("complete")
        test.not_ok(ac.is_open())
      end
      doc:set_selection(6, 1)
      core.root_view:on_text_input("root = ")
      test.not_ok(ac.is_open())
      local ini = ctx.root .. PATHSEP .. "ordinary.ini"
      write(ini, "[files]\nind\n")
      doc = core.open_doc(ini)
      core.root_view:open_doc(doc)
      ready_file(ini)
      test.equal(workspace.language, "INI")
      test.is_nil(workspace.libraries:get(doc).values.indent_style)
    end
  )

  ---Wait for the requested completion to appear.
  ---@param name string
  local function await_item(name)
    local ac = slp.hints.autocomplete
    await(
      function()
        return ac.is_open() and ac.map_manually.slp and suggestions()[name]
      end
    )
    return suggestions()
  end

  test.test(
    "completes PHP import paths and preserves the statement",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "app.php"
      local folder = ctx.root .. PATHSEP .. "lib" .. PATHSEP
      assert(common.mkdirp(folder .. "more"))
      write(folder .. "bootstrap.php", "<?php\nfunction startApp() {}\n")
      write(folder .. "two words.inc", "")
      write(
        path,
        table.concat({
          "<?php",
          "",
          "require_once(__DIR__ . '/lib/boOLD'); // load",
          'INCLUDE_ONCE "lib/tw";',
          "require(",
          "  'lib/bo');",
          "include dirname(__FILE__) . '/lib/bo';",
          "",
          "",
        }, "\n")
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(2, 1)
      core.root_view:on_text_input("include 'li")
      await_item("lib/")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "include 'lib/'\n")
      local items = await_item("lib/bootstrap.php")
      test.ok(items["lib/more/"] and items["lib/two words.inc"])
      test.is_nil(items["startApp"])
      core.root_view:on_text_input("bo")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "include 'lib/bootstrap.php'\n")
      for _, case in ipairs {
        {
          3,
          "OLD",
          "/lib/bootstrap.php",
          "require_once(__DIR__ . '/lib/bootstrap.php'); // load",
        },
        { 4, '";', "lib/two words.inc", 'INCLUDE_ONCE "lib/two words.inc";' },
        { 6, "')", "lib/bootstrap.php", "  'lib/bootstrap.php');" },
        {
          7,
          "';",
          "/lib/bootstrap.php",
          "include dirname(__FILE__) . '/lib/bootstrap.php';",
        },
      } do
        local row, stop, name, expected = table.unpack(case)
        doc:set_selection(row, (doc.lines[row]:find(stop, 1, true)))
        run("complete")
        await_item(name)
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[row], expected .. "\n")
      end
      doc:set_selection(8, 1)
      core.root_view:on_text_input("require __DIR__ . '")
      await_item("lib/")
      core.root_view:on_text_input("li")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[8], "require __DIR__ . '/lib/'\n")
      await_item("/lib/bootstrap.php")
      slp.hints.autocomplete.close()
      doc:set_selection(2, 18)
      await(
        function()
          return workspace.index.files[path].change_id == doc:get_change_id()
        end
      )
      run("goto-definition")
      await(
        function()
          return core.active_view.doc.abs_filename == folder .. "bootstrap.php"
        end
      )
    end
  )

  test.test(
    "completes .gitignore file operands including hidden files",
    function(ctx)
      local root = ctx.root .. PATHSEP
      local path = root .. ".gitignore"
      assert(common.mkdirp(root .. "node_modules"))
      for _, name in ipairs { ".git", ".pragtical" } do
        if not system.get_file_info(root .. name) then
          assert(common.mkdirp(root .. name))
        end
      end
      write(root .. "node_modules" .. PATHSEP .. "keep.txt", "")
      write(root .. "item[0].o", "")
      write(root .. "#literal", "")
      write(root .. "!important", "")
      write(path, "\n\n# comment\n\n\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(1, 1)
      run("complete")
      local items = await_item("node_modules/")
      test.ok(items[".pragtical/"] and items["item\\[0\\].o"])
      test.ok(items["\\#literal"] and items["\\!important"])
      test.is_nil(items[".git/"])
      core.root_view:on_text_input("!/node_")
      await_item("/node_modules/")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "!/node_modules/\n")
      await_item("/node_modules/keep.txt")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "!/node_modules/keep.txt\n")
      doc:set_selection(2, 1)
      core.root_view:on_text_input("**/item")
      await_item("**/item\\[0\\].o")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "**/item\\[0\\].o\n")
      doc:set_selection(3, 10)
      run("complete")
      test.not_ok(slp.hints.autocomplete.is_open())
      doc:set_selection(4, 1)
      core.root_view:on_text_input("ite")
      await_item("item\\[0\\].o")
      local unfiltered = workspace.paths
      write(root .. "guide.md", "[see]()\n")
      local guide = core.open_doc(root .. "guide.md")
      core.root_view:open_doc(guide)
      ready_file(root .. "guide.md")
      guide:set_selection(1, 7)
      run("complete")
      items = await_item("program.lua")
      test.not_ok(unfiltered == workspace.paths)
      test.is_nil(items[".pragtical/"])
    end
  )

  test.test(
    "completes JavaScript import paths with a relative prefix",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "app.js"
      write(ctx.root .. PATHSEP .. "helper.js", "export const value = 1\n")
      write(path, "const x = require('')\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(1, 20)
      core.root_view:on_text_input("hel")
      await_item("helper.js")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], "const x = require('./helper.js')\n")
    end
  )

  test.test("opens and completes imports in a standalone package", function(ctx)
    local root = ctx.root .. PATHSEP .. "widget" .. PATHSEP
    local ui = root .. "ui" .. PATHSEP
    assert(common.mkdirp(ui))
    local path, target = root .. "init.lua", ui .. "hints.lua"
    write(
      path,
      'local Hints = require "vendor.widget.ui.hints"\n'
        .. 'local Panel = require "vendor.widget.ui.pa"\n'
    )
    write(target, "local Hints = {}\nfunction Hints.show() end\nreturn Hints\n")
    write(ui .. "panel.lua", "return {}\n")
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    workspace:rebuild()
    ready_file(path)
    test.ok(workspace.index.files[target].reader)
    doc:set_selection(1, doc.lines[1]:find("hints") + 1)
    run("goto-definition")
    test.equal(core.active_view.doc.abs_filename, target)
    test.equal(core.active_view.doc:get_selection(), 1)
    run("go-back")
    test.equal(core.active_view.doc, doc)
    doc:set_selection(2, #doc.lines[2] - 1)
    run("complete")
    await_item("vendor.widget.ui.panel")
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[2], 'local Panel = require "vendor.widget.ui.panel"\n')
  end)

  test.test(
    "completes Lua module paths outside the script directory",
    function(ctx)
      local root = ctx.root .. PATHSEP
      local src = root .. "data" .. PATHSEP .. "core" .. PATHSEP
      local path = root .. "plugin" .. PATHSEP .. "app.lua"
      assert(common.mkdirp(src))
      assert(common.mkdirp(common.dirname(path)))
      write(src .. "init.lua", "return {}\n")
      write(src .. "common.lua", "return {}\n")
      write(src .. "view.lua", "return {}\n")
      write(src .. "visible.js", "export const value = 2\n")
      write(
        path,
        table.concat({
          'local core = require "core"',
          'local common = require "core.common"',
          'local config = require "core.config"',
          'local Object = require "core.object"',
          'local View = require "cor"',
          "local nextView = require('core.vi')",
          "",
        }, "\n")
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(path)
      test.ok(workspace.index.files[src .. "view.lua"].reader)
      -- Keep the old import cached while editing a different line.
      workspace.options.update_delay = 10
      doc:insert(4, #doc.lines[4] - 1, "2")
      doc:set_selection(5, #doc.lines[5] - 1)
      run("complete")
      local items = await_item("core")
      test.ok(items["core.common"] and items["core.view"])
      test.ok(items["core.config"])
      test.is_nil(items["core.object"])
      test.is_nil(items["cor"])
      test.is_nil(items["core.visible"])
      test.is_nil(items["core.view.lua"])
      slp.hints.autocomplete.close()
      workspace.options.update_delay = 0
      core.root_view:on_text_input("e.v")
      await_item("core.view")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[5], 'local View = require "core.view"\n')
      doc:set_selection(6, #doc.lines[6] - 2)
      run("complete")
      await_item("core.view")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[6], "local nextView = require('core.view')\n")
      await(
        function()
          return workspace.index.files[path].change_id == doc:get_change_id()
        end
      )
      doc:set_selection(5, #doc.lines[5] - 2)
      run("goto-definition")
      await(
        function() return core.active_view.doc.abs_filename == src .. "view.lua" end
      )
    end
  )

  test.test("completes Lua module paths with dotted names", function(ctx)
    local path = ctx.root .. PATHSEP .. "app.lua"
    local lib = ctx.root .. PATHSEP .. "lib" .. PATHSEP
    assert(common.mkdirp(lib))
    write(lib .. "module.lua", "return {}\n")
    write(lib .. "other.txt", "")
    write(path, "\n")
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    doc:set_selection(1, 1)
    core.root_view:on_text_input('require "li')
    await_item("lib.")
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[1], 'require "lib."\n')
    local items = await_item("lib.module")
    test.is_nil(items["lib.other.txt"])
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[1], 'require "lib.module"\n')
  end)

  test.test(
    "completes EditorConfig sections with globs and paths",
    function(ctx)
      local path = ctx.root .. PATHSEP .. ".editorconfig"
      local src = ctx.root .. PATHSEP .. "src" .. PATHSEP
      assert(common.mkdirp(src .. "nested"))
      write(src .. "main.lua", "")
      write(src .. "item[0].js", "")
      write(src .. ".editorconfig", "[assets/*.{js,ts}]\n")
      write(path, "[lib/[ab]*.c]\n\n  [srOLD]  \n\n\n[sr]\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      -- Complete a second header before the first edit is reindexed.
      workspace.options.update_delay = 10
      local ac = slp.hints.autocomplete
      doc:set_selection(2, 1)
      core.root_view:on_text_input("[")
      local items = await_item("src/")
      test.ok(items["*"] and items["*.lua"] and items["program.lua"])
      test.ok(items["lib/[ab]*.c"] and items["assets/*.{js,ts}"])
      test.is_nil(items[".git/"])
      test.is_nil(items[".editorconfig"])
      test.is_nil(items.indent_size)
      doc:set_selection(6, 4)
      run("complete")
      test.is_nil(suggestions().sr)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[6], "[src/]\n")
      doc:set_selection(2, 2)
      core.root_view:on_text_input("lib/")
      await_item("lib/[ab]*.c")
      core.root_view:on_text_input("[a")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "[lib/[ab]*.c]\n")

      doc:set_selection(3, 6)
      run("complete")
      test.is_nil(await_item("src/").sr)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], "  [src/]  \n")
      test.equal(select(2, doc:get_selection()), 8)
      items = await_item("src/main.lua")
      test.ok(items["src/nested/"] and items["src/item\\[0\\].js"])
      test.ok(items["src/*"] and items["src/*.lua"] and items["src/**/*.lua"])
      test.is_nil(items["program.lua"])
      local cached = workspace.paths
      core.root_view:on_text_input("**/*.l")
      test.equal(workspace.paths, cached)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], "  [src/**/*.lua]  \n")
      test.equal(select(2, doc:get_selection()), 17)
      doc:set_selection(4, 1)
      core.root_view:on_text_input("[/src/mai")
      await_item("/src/main.lua")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[4], "[/src/main.lua]\n")
      doc:set_selection(5, 1)
      core.root_view:on_text_input("[../")
      test.not_ok(ac.is_open())
    end
  )

  test.test(
    "completes Markdown paths in links, images and references",
    function(ctx)
      local docs = ctx.root .. PATHSEP .. "docs" .. PATHSEP
      local path = docs .. "page.md"
      assert(common.mkdirp(docs .. "art work"))
      write(docs .. "art work" .. PATHSEP .. "new (2).png", "")
      write(docs .. "quick start.md", "")
      write(docs .. "api.md", "")
      write(
        path,
        table.concat({
          "# Guide",
          "",
          "![Image]()",
          "[link]: ../pro",
          '[API](./apOLD#section "Title")',
          "[link](<quick >)",
          "[guide]:",
          "  qui",
          "",
        }, "\n")
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(2, 1)
      core.root_view:on_text_input("[Guide](")
      local items = await_item("quick%20start.md")
      test.ok(items["../"] and items["art%20work/"])
      test.is_nil(items["program.lua"])
      test.is_nil(items["*.md"])
      test.is_nil(items.Guide)
      core.root_view:on_text_input("qui")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "[Guide](quick%20start.md)\n")
      doc:set_selection(3, #doc.lines[3] - 1)
      core.root_view:on_text_input("art")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], "![Image](art%20work/)\n")
      await_item("art%20work/new%20%282%29.png")
      core.root_view:on_text_input("new")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[3], "![Image](art%20work/new%20%282%29.png)\n")
      test.equal(select(2, doc:get_selection()), #doc.lines[3])
      for _, case in ipairs {
        { 4, "\n", "../program.lua", "[link]: ../program.lua" },
        { 5, "OLD", "./api.md", '[API](./api.md#section "Title")' },
        { 6, ">", "quick start.md", "[link](<quick start.md>)" },
        { 8, "\n", "quick%20start.md", "  quick%20start.md" },
      } do
        local row, stop, name, expected = table.unpack(case)
        doc:set_selection(row, (doc.lines[row]:find(stop, 1, true)))
        run("complete")
        await_item(name)
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[row], expected .. "\n")
      end
    end
  )

  test.test("limits Markdown paths to local destinations", function(ctx)
    local path = ctx.root .. PATHSEP .. "guide.md"
    local cases = {
      "[link](https://example.com/|)",
      "[link](mailto:user|)",
      "[link](#|)",
      "[link](guide.md#sec|)",
      "[link](//example.com/|)",
      "[link](/|)",
      '[link](guide.md "ti|")',
      "`[inline](|)`",
      "<!-- [hidden](|) -->",
      "\\[escaped](|)",
      "ordinary (|)",
      "[link](|)",
      "[link](../|)",
    }
    write(path, (table.concat(cases, "\n"):gsub("|", "")) .. "\n")
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    local ctx_module = require "plugins.slp.analysis.context"
    for row, text in ipairs(cases) do
      local col = text:find("|", 1, true)
      doc:set_selection(row, col)
      local projection = workspace:context(doc, row, col)
      if row <= #cases - 2 then
        test.is_nil(ctx_module.phrase(projection, row, col), text)
      end
    end
    -- A worker reply must not reopen the list at a different caret.
    doc:set_selection(#cases - 1, 8)
    run("complete")
    doc:set_selection(1, 1)
    await(function() return not slp.hints.waiting end)
    local ac = slp.hints.autocomplete
    test.not_ok(ac.is_open())
    doc:set_selection(#cases, 11)
    run("complete")
    test.not_ok(ac.is_open())
  end)

  test.test("completes EditorConfig values using the whole token", function(ctx)
    local path = ctx.root .. PATHSEP .. ".editorconfig"
    write(
      path,
      "indent_style = \n[*]\nCHARSET = utf-16le\n" .. string.rep("\n", 6)
    )
    local doc = core.open_doc(path)
    core.root_view:open_doc(doc)
    ready_file(path)
    local ac = slp.hints.autocomplete
    doc:set_selection(1, #doc.lines[1])
    run("complete")
    test.not_ok(ac.is_open())
    doc:set_selection(3, #"CHARSET = utf-" + 1)
    run("complete")
    local items = suggestions()
    test.ok(
      items["utf-8"]
        and items["utf-8-bom"]
        and items["utf-16be"]
        and items["utf-16le"]
    )
    test.is_nil(items.latin1)
    test.contains(items["utf-8-bom"].desc, "byte order mark")
    core.root_view:on_text_input("8-b")
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[3], "CHARSET = utf-8-bom\n")
    for i, case in ipairs {
      { "indent_size=", "tab", "space", "tab_width" },
      { "tab_width = ", "4", "tab", "columns" },
      { "end_of_line=cr", "crlf", "lf", "Windows" },
      { "spelling_language = en-", "en-GB", "es", "British" },
      { "insert_final_newline = f", "false", "true", "newline" },
      { "trim_trailing_whitespace = ", "false", "space", "Markdown" },
    } do
      ac.close()
      doc:set_selection(i + 3, 1)
      core.root_view:on_text_input(case[1])
      items = suggestions()
      test.contains(items[case[2]].desc, case[4])
      test.is_nil(items[case[3]])
    end
  end)

  test.test(
    "suggests and accepts CMake visibility after the target",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "CMakeLists.txt"
      write(path, "target_link_libraries(editor\n  )\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      await(function()
        local db = workspace.libraries:get(doc)
        return db and db.values.target_link_libraries
      end)
      doc:set_selection(2, 3)
      core.root_view:on_text_input("PRI")
      local items = suggestions()
      test.ok(items.PRIVATE)
      test.is_nil(items.PUBLIC)
      test.contains(items.PRIVATE.desc, "PRIVATE)")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "  PRIVATE)\n")
    end
  )

  for _, ext in ipairs { "css", "scss", "sass", "php" } do
    test.test("completes pseudo-selectors in ." .. ext, function(ctx)
      local path = ctx.root .. PATHSEP .. "selectors." .. ext
      local markup = ext == "php"
      local first = markup and 2 or 1
      local text = "button\n.card\ninput:nt-child(odd)\nli\n  text-align\n"
      if ext ~= "sass" then text = text:gsub("li\n", "li {\n") .. "}\n" end
      write(path, markup and "<style>\n" .. text .. "</style>\n" or text)
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      doc:set_selection(first, 7)
      workspace:activate(doc)
      ready_file(path)
      core.root_view:on_text_input(":")
      local classes = suggestions()
      test.ok(classes.hover and classes["focus-visible"] and classes.where)
      test.is_nil(classes.before)
      test.is_nil(classes.color)
      core.root_view:on_text_input("hov")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[first], "button:hover\n")
      core.root_view:on_text_input(":")
      test.ok(suggestions().focus)
      core.root_view:on_text_input(":")
      local elements = suggestions()
      test.ok(elements.before and elements.after and elements.marker)
      test.is_nil(elements.hover)
      core.root_view:on_text_input("befo")
      test.contains(suggestions().before.desc, "::before")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[first], "button:hover::before\n")

      doc:set_selection(first + 1, 6)
      core.root_view:on_text_input(":has")
      test.contains(suggestions().has.desc, ":has(relative-selector-list)")
      test.contains(suggestions().has.desc, "article:has(> img)")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[first + 1], ".card:has()\n")
      test.equal(select(2, doc:get_selection()), #".card:has(" + 1)

      doc:set_selection(first + 2, 9)
      core.root_view:on_text_input("h")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[first + 2], "input:nth-child(odd)\n")
      test.equal(select(2, doc:get_selection()), #"input:nth-child(" + 1)
      doc:set_selection(first + 3, 3)
      core.root_view:on_text_input("::par")
      test.ok(command.perform("autocomplete:complete"))
      test.equal(
        doc.lines[first + 3],
        ext == "sass" and "li::part()\n" or "li::part() {\n"
      )
      test.equal(select(2, doc:get_selection()), #"li::part(" + 1)
      doc:set_selection(first + 4, #doc.lines[first + 4])
      core.root_view:on_text_input(":")
      test.ok(suggestions().center)
      test.is_nil(suggestions().hover)
    end)
  end

  test.test(
    "suggests values for the current CSS declaration and inserts only the value",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "layout.css"
      write(path, ".sample {\n  \n}\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(2, 3)
      core.root_view:on_text_input("text-align:")
      local items = suggestions()
      test.ok(items.center and items.left and items.right and items.justify)
      test.equal(items.center.desc, "```css\ntext-align: center\n```")
      test.is_nil(items.flex)
      test.is_nil(items["text-align"])
      core.root_view:on_text_input(" ce")
      test.ok(suggestions().center)
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[2], "  text-align: center\n")
      core.root_view:on_text_input("; display: ")
      test.ok(suggestions().grid and suggestions().flex)
      test.is_nil(suggestions().center)
      core.root_view:on_text_input("grid; position: st")
      test.ok(suggestions().sticky and suggestions().static)
      test.is_nil(suggestions().grid)
    end
  )

  -- Import paths can refer to a bundled interface with a different filename.
  for _, case in ipairs {
    {
      "c",
      { "#include <stdlib.h>", "c", "stdlib.h" },
      { "#include <stdio.h>", "c", "stdio.h" },
      { "#include <limits.h>", "c", "reference/limits.h" },
      { "#include <stdatomic.h>", "c", "stdatomic.h" },
      { "#include <stdbit.h>", "c", "stdbit.h" },
      { "#include <stdckdint.h>", "c", "stdckdint.h" },
    },
    {
      "cpp",
      { "#include <vector>", "cpp", "vector.hpp" },
      { "#include <cstdlib>", "cpp", "reference/cstdlib.hpp" },
      { "#include <stdlib.h>", "c", "stdlib.h" },
      { "#include <cassert>", "c", "assert.h" },
    },
    {
      "py",
      { "import pathlib", "python", "pathlib.pyi" },
      { "import asyncio.events", "python", "asyncio.events.pyi" },
    },
  } do
    test.test("opens standard library imports in ." .. case[1], function(ctx)
      workspace.options.external_imports = false
      local source = ctx.root .. PATHSEP .. "imports." .. case[1]
      local lines = {}
      for i = 2, #case do
        lines[i - 1] = case[i][1]
      end
      write(source, table.concat(lines, "\n") .. "\n")
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      workspace:rebuild()
      ready_file(source)
      local db = workspace.libraries:get(doc)
      for header in pairs(db.headers) do
        local paths = db.index:interface_paths(header)
        local path = next(paths)
        test.ok(path and not next(paths, path), header)
        test.ok(db.index.files[path].interface)
        test.is_nil(workspace.index.files[path])
      end
      for n, line in ipairs(lines) do
        local _, package, name = table.unpack(case[n + 1])
        local suffix = "/languages/" .. package .. "/libraries/stdlib/" .. name
        doc:set_selection(n, #line - 2)
        run("goto-definition")
        local target = core.active_view.doc
        test.ok(target and target ~= doc, line)
        test.equal(target.abs_filename:gsub("\\", "/"):sub(-#suffix), suffix)
        test.equal(target:get_selection(), 1)
        run("go-back")
        test.equal(core.active_view.doc, doc)
        local row, col = doc:get_selection()
        test.equal(row, n)
        test.equal(col, #line - 2)
      end
    end)
  end

  test.test(
    "completes C23 functions and macros with their declaring headers",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "modern.c"
      write(path, "#include <stdbit.h>\nstdc_count_one\nckd_mu\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(2, #doc.lines[2])
      run("complete")
      local count = suggestions().stdc_count_ones
      test.contains(count.desc, "#include <stdbit.h>")
      test.contains(count.desc, "set bits")
      slp.hints.autocomplete.close()
      doc:set_selection(3, #doc.lines[3])
      run("complete")
      local mul = suggestions().ckd_mul
      test.contains(mul.desc, "#include <stdckdint.h>")
      test.contains(mul.desc, "overflow")
      test.ok(command.perform("autocomplete:complete"))
      test.contains(doc.lines[3], "ckd_mul")
    end
  )

  test.test(
    "prefers project and personal headers over bundled sources",
    function(ctx)
      local root = workspace.libraries.interface_root
        .. PATHSEP
        .. "c"
        .. PATHSEP
        .. "custom"
      assert(common.mkdirp(root))
      local personal = root .. PATHSEP .. "stdio.h"
      local project = ctx.root .. PATHSEP .. "stdlib.h"
      local source = ctx.root .. PATHSEP .. "main.c"
      write(personal, "int custom_output(void);\n")
      write(project, "int custom_alloc(void);\n")
      write(source, '#include "stdlib.h"\n#include <stdio.h>\n')
      local doc = core.open_doc(source)
      core.root_view:open_doc(doc)
      run("reload-definitions")
      ready_file(source)
      test.is_nil(workspace.index.files[personal])
      test.ok(workspace.libraries:get(doc).index.files[personal].user)
      for line, target in ipairs { project, personal } do
        doc:set_selection(line, 13)
        run("goto-definition")
        test.equal(core.active_view.doc.abs_filename, target)
        run("go-back")
      end
    end
  )

  -- Exercise shared path resolution through the real completion popup.
  for _, case in ipairs {
    { "c", "#include <", "h", ">" },
    { "cpp", '# include "', "hpp", '"' },
    { "cpp", "import <", "hpp", ">" },
    { "cpp", 'export import "', "h", '"' },
    { "m", "#import <", "h", ">" },
    { "m", '#include "', "h", '"' },
    { "glsl", '#include "', "glsl", '"' },
    { "hlsl", '#include "', "hlsli", '"' },
    { "as", '#include "', "as", '"' },
    { "iss", "#include <", "iss", ">" },
    { "jyu", '#load "', "jyu", '"' },
    { "scad", "include <", "scad", ">" },
    { "scad", "use <", "scad", ">" },
    { "f90", "InClUdE '", "inc", "'" },
  } do
    local ext, open, header, closing = table.unpack(case)
    test.test(
      "completes nested paths for " .. open .. " in ." .. ext,
      function(ctx)
        local root = ctx.root .. PATHSEP
        local dir = root
          .. table.concat({ "vendor", "sdk", "include", "Kit" }, PATHSEP)
        local src = root .. "src"
        assert(common.mkdirp(dir))
        assert(system.mkdir(src))
        local source = src .. PATHSEP .. "main." .. ext
        local target = dir .. PATHSEP .. "Item." .. header
        local expected = "Kit/Item." .. header
        write(target, "\n")
        write(dir .. PATHSEP .. "More." .. header, "\n")
        write(dir .. PATHSEP .. "ignored.txt", "\n")
        write(src .. PATHSEP .. "unrelated." .. header, "\n")
        write(source, open .. "\n" .. open .. "Kit/Old" .. closing .. "\n")
        local doc = core.open_doc(source)
        core.root_view:open_doc(doc)
        ready_file(source)
        test.ok(workspace.index.files[target], target)
        doc:set_selection(1, #doc.lines[1])
        for letter in ("Kit/"):gmatch(".") do
          core.root_view:on_text_input(letter)
        end
        local items = suggestions()
        test.ok(items[expected], expected)
        test.equal(items[expected].info, "Header")
        test.ok(items["Kit/More." .. header])
        test.equal(#slp.hints.autocomplete.map_manually.slp.items, 2)
        core.root_view:on_text_input("It")
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[1], open .. expected .. closing .. "\n")
        run("goto-definition")
        test.equal(core.active_view.doc.abs_filename, target)
        run("go-back")
        doc:set_selection(2, #open + 5)
        core.root_view:on_text_input("It")
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[2], doc.lines[1])
      end
    )
  end

  test.test("limits header fallback to import contexts", function(ctx)
    local ac = slp.hints.autocomplete
    ac.add {
      name = "slp_test_words",
      items = { ["#define"] = "keyword", ["#elif"] = "keyword" },
    }
    local source = ctx.root .. PATHSEP .. "main.c"
    local dir = ctx.root .. PATHSEP .. "External"
    assert(system.mkdir(dir))
    write(dir .. PATHSEP .. "only.h", "\n")
    write(
      source,
      '#include <\n#include <\n/*\n#include <External/\n*/\nconst char *s = "External/";\n'
    )
    local doc = core.open_doc(source)
    core.root_view:open_doc(doc)
    ready_file(source)
    doc:set_selection(1, #doc.lines[1])
    core.root_view:on_text_input("External/")
    test.ok(suggestions()["External/only.h"])
    test.ok(command.perform("autocomplete:next"))
    test.ok(command.perform("autocomplete:complete"))
    test.equal(doc.lines[1], "#include <External/only.h>\n")
    doc:set_selection(2, #doc.lines[2])
    core.root_view:on_text_input("Missing/")
    test.not_ok(ac.is_open())
    run("complete")
    test.not_ok(ac.is_open())
    local Context = require "plugins.slp.analysis.context"
    test.is_nil(Context.phrase(doc, 4, #doc.lines[4]))
    test.is_nil(Context.phrase(doc, 6, #doc.lines[6] - 2))
    test.is_nil(Context.phrase(doc, 1, #doc.lines[1]))
  end)

  for _, case in ipairs {
    { "cpp", "#include <chron", "chrono", "chrono.hpp" },
    { "m", "#import <Foundation/", "Foundation/Foundation.h", "Foundation.h" },
  } do
    test.test("completes the public spelling of " .. case[3], function(ctx)
      local path = ctx.root .. PATHSEP .. "test." .. case[1]
      write(path, case[2] .. ">\n")
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(1, #doc.lines[1] - 1)
      run("complete")
      test.ok(suggestions()[case[3]])
      test.is_nil(suggestions()[case[4]])
      test.ok(command.perform("autocomplete:complete"))
      run("goto-definition")
      test.equal(common.basename(core.active_view.doc.abs_filename), case[4])
    end)
  end

  test.test(
    "resolves a nested personal header without exposing the profile path",
    function(ctx)
      local dir = workspace.libraries.interface_root
        .. PATHSEP
        .. table.concat({ "c", "custom", "Demo" }, PATHSEP)
      assert(common.mkdirp(dir))
      local target = dir .. PATHSEP .. "app.h"
      write(target, "int run(void);\n")
      local path = ctx.root .. PATHSEP .. "example.c"
      write(path, '#include "Demo/"\n')
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      run("reload-definitions")
      ready_file(path)
      test.is_nil(workspace.index.files[target])
      doc:set_selection(1, #doc.lines[1] - 1)
      run("complete")
      test.ok(suggestions()["Demo/app.h"])
      test.ok(command.perform("autocomplete:complete"))
      test.equal(doc.lines[1], '#include "Demo/app.h"\n')
      run("goto-definition")
      test.equal(core.active_view.doc.abs_filename, target)
    end
  )

  for _, case in ipairs { { "c", "h", "struct Point" }, { "cpp", "hh", "Point" } } do
    test.test(
      "completes headers and follows value and pointer access in ." .. case[1],
      function(ctx)
        local path, header =
          ctx.root .. "/main." .. case[1], "point." .. case[2]
        local dir = ctx.root .. "/include"
        assert(system.mkdir(dir))
        local target = dir .. "/" .. header
        write(
          ctx.root .. "/other." .. case[2],
          "struct Point { int unrelated; };\n"
        )
        write(
          target,
          "#include <stdio.h>\nstruct Point {\n  int xcoord;\n  int ycoord;\n};\n"
        )
        write(dir .. "/api." .. case[2], '#include "' .. header .. '"\n')
        write(
          path,
          '#include "include/api.'
            .. case[2]
            .. '"\nvoid draw(void) {\n  '
            .. case[3]
            .. " p;\n  "
            .. case[3]
            .. ' *ptr = &p;\n  p\n  ptr\n  printf("ok");\n}\n#include "include/poi"\n'
        )
        local doc = core.open_doc(path)
        core.root_view:open_doc(doc)
        ready_file(path)
        for line, op in ipairs { ".", "->" } do
          local n = line + 4
          doc:set_selection(n, #doc.lines[n])
          core.root_view:on_text_input(op)
          local items = suggestions()
          test.ok(items.xcoord and items.ycoord)
          test.is_nil(items.unrelated)
          test.is_nil(items.printf)
          test.is_nil(items.draw)
          slp.hints.autocomplete.close()
          core.root_view:on_text_input("xcoord;")
          doc:set_selection(n, #doc.lines[n] - 3)
          run("goto-definition")
          test.equal(core.active_view.doc.abs_filename, target)
          test.equal(core.active_view.doc:get_selection(), 3)
          run("go-back")
        end
        doc:set_selection(7, 7)
        run("complete")
        local language = case[1] == "c" and "c" or "c++"
        test.contains(
          suggestions().printf.desc,
          "included via\n\n```" .. language .. "\n#include <stdio.h>\n```"
        )
        slp.hints.autocomplete.close()
        doc:set_selection(9, #doc.lines[9] - 1)
        run("complete")
        test.ok(suggestions()["include/" .. header])
        test.ok(command.perform("autocomplete:complete"))
        test.equal(doc.lines[9], '#include "include/' .. header .. '"\n')
        run("goto-definition")
        test.equal(core.active_view.doc.abs_filename, target)
      end
    )
  end

  test.test(
    "completes all the anonymous record's fields on a pointer parameter",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "main.c"
      write(
        path,
        [[/* Application state shared across callbacks. */
typedef struct {
  lua_State *L;
  int argc;
  char **argv;
  int has_restarted;
  int core_run_step_ref;
  bool shutting_down;
  bool restart;
  int exit_status;
  SDL_TimerID wake_timer;
  Uint32 wake_event;
} AppState;

static void schedule_iteration(AppState *app, double wait) {
  app
}
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      doc:set_selection(16, #doc.lines[16])
      core.root_view:on_text_input("-")
      core.root_view:on_text_input(">")
      local items = suggestions()
      for _, name in ipairs {
        "L",
        "argc",
        "argv",
        "has_restarted",
        "core_run_step_ref",
        "shutting_down",
        "restart",
        "exit_status",
        "wake_timer",
        "wake_event",
      } do
        test.ok(items[name], name)
        test.equal(items[name].info, "Field")
      end
      test.equal(#slp.hints.autocomplete.map_manually.slp.items, 10)
      test.contains(items.wake_timer.desc, "SDL_TimerID")
      slp.hints.autocomplete.close()
      core.root_view:on_text_input("wake_timer;")
      doc:set_selection(16, 10)
      run("goto-definition")
      test.equal(doc:get_selection(), 11)
      run("go-back")
      doc:set_selection(16, 4)
      run("goto-type-definition")
      test.equal(doc:get_selection(), 13)
      run("show-symbol-info")
      test.contains(slp.hints.rows[3].text, "Application state")
    end
  )

  test.test(
    "matches a receiver-specific factory on direct calls and assignments",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "document.js"
      write(
        path,
        [[const button = document.createElement("button");
button.
document.createElement("div").
class Local { own() {} }
class Builder { createElement() { return new Local(); } }
const builder = new Builder();
builder.createElement().
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      for _, line in ipairs { 2, 3, 7 } do
        doc:set_selection(line, #doc.lines[line])
        run("complete")
        local items = suggestions()
        if line == 7 then
          test.ok(items.own)
          test.is_nil(items.click)
        else
          test.ok(items.click)
          test.is_nil(items.own)
        end
        slp.hints.autocomplete.close()
      end
    end
  )

  test.test(
    "jumps from Lua table rows to their declarations and preserves private scopes",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "db.lua"
      write(
        path,
        [[---@class db
---@field version string
---@field NULL lightuserdata
db = {}
function db.open(filename) end
local internal = {}
function internal.check() end
function External.helper() end
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      local panel = slp.outline
      for pass = 1, 2 do
        workspace:rebuild()
        ready_file(path)
        if pass == 2 then test.ok(workspace:stats().cached > 0) end
        doc:set_selection(8, 5)
        panel:set_docked(true)
        panel:refresh()
        local db, private, implicit = table.unpack(panel.tree.items)
        test.equal(db.data.name, "db")
        test.equal(db.data.kind, "class")
        test.equal(db.childs[1].data.typeref, "string")
        test.equal(db.childs[2].data.name, "NULL")
        test.equal(db.childs[3].data.name, "open")
        panel.tree:on_item_click(db, "left")
        local line, col = doc:get_selection()
        test.equal(line, 4)
        test.equal(col, 1)
        test.ok(db.expanded)
        run("go-back")
        test.equal(doc:get_selection(), 8)
        panel.tree:on_item_click(private, "left")
        line, col = doc:get_selection()
        test.equal(line, 6)
        test.equal(col, 7)
        test.is_nil(workspace.index.names.internal)
        test.is_nil(implicit.data)
        -- The second pass restores the branch collapsed on the first.
        test.equal(implicit.expanded, pass == 1)
        panel.tree:on_item_click(implicit, "left")
        test.equal(implicit.expanded, pass == 2)
        test.equal(doc:get_selection(), 6)
        local disk = workspace.sessions.Lua.disk[path]
        local tree = panel.items(disk.tags, disk.locals)
        test.equal(tree[1].data.line, 4)
        test.equal(tree[2].data.line, 6)
      end
    end
  )

  test.test(
    "navigates repeated workflow keys and restores the YAML outline from SQLite",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "workflow.yml"
      write(
        path,
        [=[jobs:
  build:
    config:
    - { name: gcc, cc: gcc }
    - { name: clang, cc: clang }
    steps:
      - name: Test
        run: |
          echo "ignore: hidden"
]=]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local panel = slp.outline
      panel:set_docked(true)
      panel:refresh()
      ---@param tree table[]
      local function compiler(tree)
        local build = tree[1].childs[1]
        test.equal(build.name, "build")
        test.equal(build.childs[1].name, "config")
        test.equal(build.childs[2].name, "steps")
        return build.childs[1].childs[2].childs[2]
      end
      local row = compiler(panel.tree.items)
      test.equal(row.name, "cc")
      panel.tree:on_item_click(row, "left")
      local line, col = doc:get_selection()
      test.equal(line, 5)
      test.equal(col, doc.lines[5]:find("cc:", 1, true))
      panel:refresh()
      test.equal(panel.tree.selected_item, row)
      doc:set_selection(9, 12)
      panel:refresh()
      test.equal(panel.tree.selected_item.name, "run")
      workspace:rebuild()
      ready_file(path)
      test.ok(workspace:stats().cached > 0)
      local disk = workspace.sessions.YAML.disk[path]
      local restored =
        compiler(require("plugins.slp.ui.outline").items(disk.tags))
      test.equal(restored.data.col, col)
      test.equal(restored.data.scope, "jobs.build.config[1]")
      doc:insert(6, 1, "    - { name: other, cc: other }\n")
      await(
        function()
          return workspace.index.files[path].change_id == doc:get_change_id()
        end
      )
      panel:refresh()
      test.equal(#panel.tree.items[1].childs[1].childs[1].childs, 3)
      test.equal(
        #require("plugins.slp.ui.outline").items(disk.tags)[1].childs[1].childs[1].childs,
        2
      )
    end
  )

  test.test(
    "follows nested JSON keys on one line in the Symbols panel and reloads their hierarchy",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "items.json"
      local source = '{"items":[{"name":"α"},{"name":"β"}],"other":{}}\n'
      write(path, source)
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      ready_file(path)
      local panel = slp.outline
      panel:set_docked(true)
      panel:refresh()
      local array = panel.tree.items[1]
      test.equal(array.name, "items")
      test.equal(#array.childs, 2)
      local first, second = array.childs[1].childs[1], array.childs[2].childs[1]
      doc:set_selection(1, first.data.col)
      panel:refresh()
      test.equal(panel.tree.selected_item, first)
      panel.tree:on_item_click(second, "left")
      local line, col = doc:get_selection()
      test.equal(line, 1)
      test.equal(col, source:find('name":"β', 1, true))
      panel:refresh()
      test.equal(panel.tree.selected_item, second)
      workspace:rebuild()
      ready_file(path)
      test.ok(workspace:stats().cached > 0)
      local disk = workspace.sessions.JSON.disk[path]
      local tree = require("plugins.slp.ui.outline").items(disk.tags)
      test.equal(tree[1].childs[2].childs[1].data.col, col)
    end
  )

  test.test(
    "navigates C declarations after a conditional block and a typedef enum",
    function(ctx)
      local path = ctx.root .. PATHSEP .. "conditional.c"
      write(
        path,
        [[
static int convert(int n) {
#if VERSION < 503
  if (n > 0) {
#else
  if (n >= 0) {
#endif
    return n;
  }
  return 0;
}
typedef enum { EXEC, QUERY, SINGLE_VALUE, SINGLE_ROW, EXECUTE } Operation;
static int run(Operation op) { return op; }
int query(void) { return run(QUERY); }
]]
      )
      local doc = core.open_doc(path)
      core.root_view:open_doc(doc)
      local panel = slp.outline
      for pass = 1, 2 do
        if pass == 2 then workspace:rebuild() end
        ready_file(path)
        if pass == 2 then test.ok(workspace:stats().cached > 0) end
        panel:set_docked(true)
        panel:refresh()
        local roots = panel.tree.items
        test.equal(#roots, 4)
        test.equal(roots[2].name, "Operation")
        test.equal(#roots[2].childs, 5)
        test.equal(roots[3].name, "run")
        test.equal(roots[4].name, "query")
        for name, target in pairs { run = 12, QUERY = 11 } do
          doc:set_selection(13, doc.lines[13]:find(name, 1, true) + 1)
          run("goto-definition")
          local line, col = doc:get_selection()
          test.equal(line, target)
          test.equal(col, doc.lines[target]:find(name, 1, true))
          run("go-back")
        end
      end
    end
  )

  test.test(
    "jumps from either name in a forward typedef to its complete definition",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "public.h"
      local detail = ctx.root .. PATHSEP .. "detail.h"
      local impl = ctx.root .. PATHSEP .. "detail.c"
      write(
        header,
        [[
typedef struct Metric Metric;
typedef struct Font Font;
struct Metric *measure(Font *font);
Font *current;
]]
      )
      write(
        detail,
        [[
typedef struct Metric Metric;
typedef struct Metric { int width; } Metric;
]]
      )
      write(impl, '#include "public.h"\nstruct Font { int size; };\n')
      local doc = core.open_doc(header)
      doc.slp_language = "C++"
      core.root_view:open_doc(doc)
      ready_file(header)
      ---Check the destination and the exact cursor position restored by Go Back.
      ---@param line integer
      ---@param col integer
      ---@param path string
      ---@param target integer
      ---@param column integer
      ---@param action? string
      local function check(line, col, path, target, column, action)
        doc:set_selection(line, col)
        run(action or "goto-definition")
        await(function() return core.active_view.doc ~= doc end)
        local body = core.active_view.doc
        test.equal(body.abs_filename, path)
        local n, c = body:get_selection()
        test.equal(n, target)
        test.equal(c, column)
        run("go-back")
        test.equal(core.active_view.doc, doc)
        n, c = doc:get_selection()
        test.equal(n, line)
        test.equal(c, col)
      end
      check(1, 18, detail, 2, 16)
      check(1, 25, detail, 2, 16)
      check(3, 10, detail, 2, 16)
      doc:set_selection(2, 18)
      run("goto-definition")
      test.ok(slp.navigation.request)
      doc:set_selection(2, 1)
      await(function() return not slp.navigation.request end)
      test.equal(core.active_view.doc, doc)
      check(2, 18, impl, 2, 8)
      check(2, 22, impl, 2, 8)
      check(4, 9, impl, 2, 8, "goto-type-definition")
      check(2, 22, impl, 2, 8, "goto-implementation")
    end
  )

  test.test(
    "finds C bodies from a shared header, calls and unsaved buffers",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "api.h"
      local impl = ctx.root .. PATHSEP .. "timer.c"
      local caller = ctx.root .. PATHSEP .. "client.c"
      write(header, "int myfun();\nvoid shutdown(void);\n")
      write(
        impl,
        '#include "api.h"\nint myfun() { return 42; }\nvoid shutdown(void)\n{\n}\n'
      )
      write(caller, '#include "api.h"\nint tick() { return myfun(); }\n')
      local doc = core.open_doc(header)
      doc.slp_language = "C++"
      core.root_view:open_doc(doc)
      ready_file(header)
      ---@param origin core.doc
      ---@param line integer
      ---@param target integer
      local function check(origin, line, target)
        local n = origin.lines[line]:find(
          line == 2 and origin == doc and "shutdown" or "myfun"
        )
        origin:set_selection(line, n + 1)
        local last = core.log_items[#core.log_items]
        run("goto-implementation")
        test.equal(core.log_items[#core.log_items], last)
        await(function() return core.active_view.doc ~= origin end)
        test.is_nil(slp.navigation.request)
        local body = core.active_view.doc
        test.equal(body.abs_filename, impl)
        test.equal(body:get_selection(), target)
        run("go-back")
        test.equal(core.active_view.doc, origin)
        test.equal(origin:get_selection(), line)
        return body
      end
      local body = check(doc, 1, 2)
      check(doc, 2, 3)
      body:insert(1, 1, "// Unsaved change\n")
      await(function()
        local entry = workspace.sessions.C.index.files[impl]
        return entry
          and entry.buffer
          and entry.change_id == body:get_change_id()
      end)
      check(doc, 1, 3)
      local main = core.open_doc(caller)
      core.root_view:open_doc(main)
      ready_file(caller)
      check(main, 2, 3)
    end
  )

  test.test(
    "scans only sibling sources for an early implementation match",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "lookup.h"
      local nearby = ctx.root .. PATHSEP .. "local.c"
      local child = ctx.root .. PATHSEP .. "child"
      assert(system.mkdir(child))
      write(header, "int lookup(void);\n")
      write(
        nearby,
        "int lookup(void) { return 1; }\nstruct Item;\nstruct Item { int id; };\n"
      )
      write(child .. PATHSEP .. "other.c", "int lookup(void) { return 2; }\n")
      local doc = core.open_doc(header)
      doc.slp_language = "C++"
      core.root_view:open_doc(doc)
      ready_file(header)
      -- Keep the C index empty so this checks the on-demand worker even on
      -- a project small enough for a regular scan to finish in one frame.
      local mock = setmetatable({
        roots = { ctx.root },
        sessions = { C = { index = { files = {} } } },
      }, { __index = workspace })
      local result = mock:nearby(
        doc,
        "lookup",
        { C = true },
        function() return false end
      )
      local found = result:lookup("lookup", header)
      test.equal(#found, 1)
      test.equal(found[1].path, nearby)
      test.equal(found[1].kind, "function")
      local records = mock:nearby(
        doc,
        "Item",
        { C = true },
        function() return false end
      )
      local items = records:lookup("Item", header)
      test.equal(#items, 1)
      test.equal(items[1].line, 3)
      mock.sessions.C.index.files[nearby] = { buffer = true }
      result = mock:nearby(
        doc,
        "lookup",
        { C = true },
        function() return false end
      )
      test.equal(#result:lookup("lookup", header), 0)
    end
  )

  test.test(
    "cancels a pending jump on caret movement, then finds the body in another directory",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "api.h"
      local src = ctx.root .. PATHSEP .. "src"
      assert(system.mkdir(src))
      local target = src .. PATHSEP .. "example.c"
      write(header, "void run_task(void);\n")
      write(target, "void run_task(void) {}\n")
      local doc = core.open_doc(header)
      doc.slp_language = "C++"
      core.root_view:open_doc(doc)
      ready_file(header)
      doc:set_selection(1, 8)
      run("goto-implementation")
      test.ok(slp.navigation.request)
      test.not_ok(core.status_view:get_item("slp:index"):predicate())
      doc:set_selection(1, 1)
      await(function() return workspace.sessions.C.index.files[target] end)
      coroutine.yield(0.06)
      test.equal(core.active_view.doc, doc)
      test.is_nil(slp.navigation.request)
      doc:set_selection(1, 8)
      run("goto-implementation")
      await(function() return core.active_view.doc ~= doc end)
      test.equal(core.active_view.doc.abs_filename, target)
    end
  )

  test.test(
    "offers only matching bodies when an implementation is ambiguous",
    function(ctx)
      local header = ctx.root .. PATHSEP .. "work.hpp"
      write(header, "int work();\n")
      write(ctx.root .. PATHSEP .. "one.cpp", "int work() { return 1; }\n")
      write(ctx.root .. PATHSEP .. "two.cpp", "int work() { return 2; }\n")
      write(
        ctx.root .. PATHSEP .. "other.cpp",
        "struct Other { int work() { return 3; } };\n"
      )
      local doc = core.open_doc(header)
      core.root_view:open_doc(doc)
      ready_file(header)
      doc:set_selection(1, 6)
      run("goto-implementation")
      local prompt = core.command_view
      test.ok(prompt:is_open())
      test.equal(#prompt.suggestions, 2)
      for _, item in ipairs(prompt.suggestions) do
        test.equal(item.tag.kind, "function")
        test.is_nil(item.tag.scope)
      end
    end
  )
end)
