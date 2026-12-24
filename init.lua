-- mod-version:3.16
local core = require "core"
local common = require "core.common"
local config = require "core.config"
local command = require "core.command"
local keymap = require "core.keymap"
local style = require "core.style"
local DocView = require "core.docview"
local StatusView = require "core.statusview"
local Icons = require "plugins.slp.icons"
local Languages = require "plugins.slp.languages"
local Workspace = require "plugins.slp.workspace"
local Database = require "plugins.slp.database"
local Navigation = require "plugins.slp.navigation"
local Hints = require "plugins.slp.hints"
local Outline = require "plugins.slp.outline"

local outline

config.plugins.slp = common.merge({
  update_delay = 0.12,
  autocomplete = true,
  signature_help = true,
  mouse_hover = true,
  project_index = true,
  external_imports = true,
  import_paths = {},
  import_tools = {},
  show_symbols = false,
  symbols_order = "document",
  libraries = {},
  registry = {},
  config_spec = {
    name = "Scriptable Language Protocol",
    {
      label = "Update delay",
      path = "update_delay",
      type = "number",
      default = 0.12,
      min = 0,
      max = 10,
      step = 0.1,
      description = "Seconds to wait after editing a buffer.",
    },
    {
      label = "Automatic completion",
      path = "autocomplete",
      type = "toggle",
      default = true,
    },
    {
      label = "Automatic signature help",
      path = "signature_help",
      type = "toggle",
      default = true,
    },
    {
      label = "Mouse hover",
      path = "mouse_hover",
      type = "toggle",
      default = true,
    },
    {
      label = "Show Symbols in Right Panel",
      path = "show_symbols",
      type = "toggle",
      default = false,
      description = "Keep document symbols in the right sidebar. When disabled, open them in a floating view.",
      on_apply = function(docked)
        if outline then outline:set_docked(docked) end
      end,
    },
    {
      label = "Symbol Order",
      description = "Order siblings in the document symbols tree.",
      path = "symbols_order",
      type = "selection",
      default = "document",
      values = {
        { "Document", "document" },
        { "Name", "name" },
        { "Fuzzy", "fuzzy" },
      },
    },
    {
      label = "Search installed libraries",
      path = "external_imports",
      type = "toggle",
      default = true,
      description = "Follow unresolved imports under language-specific search directories.",
    },
    {
      label = "Save project index",
      path = "project_index",
      type = "toggle",
      default = true,
      description = "Save project databases in USERDIR/storage/slp/symbols for reuse.",
    },
  },
}, config.plugins.slp)

local workspace = Workspace.new(config.plugins.slp)
local libraries = workspace.libraries
local navigation = Navigation.new(workspace)
local hints = Hints(workspace)
outline = Outline(workspace, navigation)
hints:install()
core.add_thread(function() workspace:run() end)

local function editor()
  local view = core.active_view
  return view and view:is(DocView) and not view.doc.binary, view
end

local function document_references(view)
  workspace:activate(view.doc)
  local file = workspace:document_file(view.doc)
  if not file then
    core.log("SLP has no index for this document yet")
  else
    navigation:pick("Document references", file.references)
  end
end

local function select_language(view)
  local choices = Languages.list()
  table.insert(choices, 1, "Automatic")
  core.command_view:enter("Symbol rules for this document", {
    typeahead = false,
    suggest = function(text)
      return text == "" and choices or common.fuzzy_match(choices, text)
    end,
    validate = function(_, item) return item ~= nil end,
    submit = function(_, item)
      view.doc.slp_language = item.text ~= "Automatic" and item.text or nil
      workspace:activate(view.doc)
    end,
  })
end

command.add(editor, {
  ["slp:edit-definitions"] = function(view) libraries:edit(view.doc) end,
  ["slp:get-tags"] = function(view) libraries:request(view) end,
  ["slp:update-language-tags"] = function(view)
    libraries:request(view, "update")
  end,
  ["slp:remove-library"] = function(view) libraries:remove(view) end,
  ["slp:select-language"] = select_language,
  ["slp:goto-definition"] = function(view) navigation:definition(view.doc) end,
  ["slp:goto-implementation"] = function(view)
    navigation:definition(view.doc, "implementation")
  end,
  ["slp:goto-type-definition"] = function(view)
    navigation:definition(view.doc, "type")
  end,
  ["slp:toggle-declaration-implementation"] = function(view)
    navigation:project_query(view.doc, "toggle")
  end,
  ["slp:switch-header-source"] = function(view)
    navigation:project_query(view.doc, "file")
  end,
  ["slp:goto-definition-under-cursor"] = function(view)
    local mouse = core.root_view.mouse
    local line, col = view:resolve_screen_position(mouse.x, mouse.y)
    navigation:definition(view.doc, nil, line, col)
  end,
  ["slp:show-signature"] = function(view) hints:signature(view) end,
  ["slp:show-symbol-info"] = function(view) hints:info(view) end,
  ["slp:show-symbol-info-in-tab"] = function(view) hints:info(view, nil, true) end,
  ["slp:view-document-symbols"] = function() outline:open(outline.filter) end,
  ["slp:view-document-references"] = document_references,
  ["slp:find-references"] = function(view) navigation:project_query(view.doc) end,
  ["slp:preview-rename"] = function(view)
    navigation:project_query(view.doc, "rename")
  end,
  ["slp:find-calls"] = function(view)
    navigation:project_query(view.doc, "tagged")
  end,
  ["slp:view-call-hierarchy"] = function(view)
    navigation:project_query(view.doc, "hierarchy")
  end,
  ["slp:focus-symbols-tree"] = function() outline:open(outline.tree) end,
})

command.add(
  function() return not outline.floating or outline:is_visible() or editor() end,
  {
    ["slp:toggle-symbols-tree"] = function() outline:toggle() end,
  }
)

command.add(function() return #navigation.history > 0 end, {
  ["slp:go-back"] = function() navigation:back() end,
})
if hints.autocomplete then
  command.add(editor, {
    ["slp:complete"] = function(view) hints:complete(view, true) end,
  })
end
local function current_project()
  local project, opened = core.current_project()
  if opened then return project end
end

local function confirm_delete(all)
  if workspace.deletion then return end
  local project = current_project()
  if not all and not project then
    return core.log("Open a project to delete its symbol database")
  end
  local root = not all and project.path or nil
  local message = root
      and ("Delete all indexed languages for this project?\n" .. root)
    or "Delete all project and generated library symbol databases in this profile, including closed projects?"
  core.nag_view:show(
    all and "Delete All Symbol Databases"
      or "Delete Current Project Symbol Database",
    message
      .. "\nSource files, definitions and downloaded tags stay intact. Reopen the project or run Rebuild Index to resume indexing.",
    { { text = "Delete" }, { text = "Cancel", default_no = true } },
    function(option)
      if option.text ~= "Delete" then return end
      if all then return workspace:delete_databases() end
      for _, active in ipairs(core.projects) do
        if active == project and active.path == root then
          return workspace:delete_databases(root)
        end
      end
      core.log("The selected project has closed")
    end
  )
end

command.add(nil, {
  ["slp:delete-current-project-symbol-database"] = function()
    confirm_delete(false)
  end,
  ["slp:delete-all-symbol-databases"] = function() confirm_delete(true) end,
  ["slp:reload-definitions"] = function()
    if libraries:reload() then
      workspace:rebuild()
      core.log("Reloaded SLP definitions")
    end
  end,
  ["slp:find-workspace-symbol"] = function()
    navigation:pick("Workspace symbols")
  end,
  ["slp:rebuild-index"] = function()
    local active, view = editor()
    workspace:rebuild_index(active and view.doc)
  end,
  ["slp:status"] = function()
    if workspace.rebuild_request then
      return core.log("SLP · Detecting language for rebuild")
    end
    if workspace.deletion then
      return core.log("SLP is deleting symbol databases")
    end
    if workspace.error then
      core.log("SLP: %s", workspace.error)
      return
    end
    local rebuild = workspace.rebuilding
    local stats = workspace:stats(rebuild)
    local project = current_project()
    local location = ""
    if project then
      local root = project.path
      local path = Database.path(root, false, libraries.root)
      location = "\n"
        .. root
        .. "\n"
        .. (
          workspace.paused[root] and "Project indexing paused"
          or not workspace.save and "Temporary database"
          or stats.cache_error and "Temporary database"
          or path
          or "Database unavailable"
        )
    end
    if stats.external then
      location = location
        .. string.format(
          "\nInstalled libraries · %d files · %d cached · %d skipped",
          stats.external.files,
          stats.external.cached,
          stats.external.skipped
        )
      if stats.external.limited then
        location = location .. " · Search limit reached"
      end
    end
    core.log(
      "SLP · %s · %s · %d symbols · %d files · %d cached · %d skipped · %d failed%s",
      rebuild and "Rebuilding " .. rebuild.language
        or workspace.language
        or "No rules",
      workspace:phase(rebuild),
      (rebuild and rebuild.index or workspace.index).count,
      stats.files,
      stats.cached,
      stats.skipped,
      stats.failed or 0,
      location
    )
  end,
})

keymap.add {
  ["alt+f"] = "slp:find-references",
  ["alt+r"] = "slp:preview-rename",
  ["alt+d"] = "slp:goto-definition",
  ["alt+shift+d"] = "slp:goto-implementation",
  ["ctrl+alt+d"] = "slp:toggle-declaration-implementation",
  ["ctrl+alt+h"] = "slp:switch-header-source",
  ["alt+shift+c"] = "slp:view-call-hierarchy",
  ["alt+shift+1lclick"] = "slp:goto-definition-under-cursor",
  ["alt+backspace"] = "slp:go-back",
  ["alt+a"] = "slp:show-symbol-info",
  ["alt+shift+a"] = "slp:show-symbol-info-in-tab",
  ["ctrl+shift+space"] = "slp:show-signature",
  ["alt+s"] = "slp:view-document-symbols",
  ["alt+shift+s"] = "slp:find-workspace-symbol",
  ["alt+shift+\\"] = "slp:toggle-symbols-tree",
  ["ctrl+alt+shift+\\"] = "slp:focus-symbols-tree",
}
if hints.autocomplete then keymap.add { ["ctrl+space"] = "slp:complete" } end
local menu = {}
local function item(name, label)
  local id = "slp:" .. name
  if command.map[id] then
    menu[#menu + 1] = { id = name, text = label, command = id }
  end
end
item("goto-definition", "Go to Definition")
item("goto-implementation", "Go to Implementation or Derived Type")
item("goto-type-definition", "Go to Type Definition")
item("toggle-declaration-implementation", "Toggle Declaration / Implementation")
item("switch-header-source", "Switch Header / Source")
item("go-back", "Go Back")
menu[#menu + 1] = core.menu_view.DIVIDER
item("complete", "Complete")
item("show-signature", "Signature Help")
item("show-symbol-info", "Symbol Information")
item("show-symbol-info-in-tab", "Symbol Information in Tab")
item("view-document-symbols", "Document Symbols...")
item("find-workspace-symbol", "Find Workspace Symbol...")
item("toggle-symbols-tree", "Symbols Tree")
menu[#menu].checked = function() return outline:is_visible() end
item("focus-symbols-tree", "Focus Symbols Tree")
item("select-language", "Select Language for Document...")
item("edit-definitions", "Edit Language Definitions...")
item("reload-definitions", "Reload Language Definitions")
item("get-tags", "Get Tags...")
item("update-language-tags", "Update Language Tags")
item("remove-library", "Remove Library...")
menu[#menu + 1] = core.menu_view.DIVIDER
item("view-document-references", "Document Calls...")
item("find-calls", "Find Calls...")
item("view-call-hierarchy", "Call Hierarchy")
item("find-references", "Find References")
item("preview-rename", "Preview Rename...")
menu[#menu + 1] = core.menu_view.DIVIDER
item("status", "Index Status")
item("rebuild-index", "Rebuild Index")
item(
  "delete-current-project-symbol-database",
  "Delete Current Project Symbol Database..."
)
item("delete-all-symbol-databases", "Delete All Symbol Databases...")
core.menu_view:register({ "tools" }, {
  { id = "slp", text = config.plugins.slp.config_spec.name, items = menu },
}, "slp")

if config.plugins.contextmenu ~= false then
  local contextmenu = require "plugins.contextmenu"
  contextmenu:register(editor, {
    contextmenu.DIVIDER,
    { text = "Go to Definition", command = "slp:goto-definition" },
    {
      text = "Toggle Declaration / Implementation",
      command = "slp:toggle-declaration-implementation",
    },
    { text = "Call Hierarchy", command = "slp:view-call-hierarchy" },
    { text = "Show Symbol Info", command = "slp:show-symbol-info" },
    {
      text = "Symbol Information in Tab",
      command = "slp:show-symbol-info-in-tab",
    },
    { text = "Document Symbols", command = "slp:view-document-symbols" },
  })
end

core.status_view:add_item {
  name = "slp:symbols",
  alignment = StatusView.Item.RIGHT,
  predicate = function() return outline.floating and editor() end,
  command = "slp:view-document-symbols",
  get_item = function(item)
    local binding = keymap.get_binding(item.command)
    item.tooltip = binding and "Document Symbols (" .. binding .. ")"
      or "Document Symbols"
    local icon, font, color = Icons.tree { kind = "symbol" }
    return { color, font, icon }
  end,
}

core.status_view:add_item {
  name = "slp:library",
  alignment = StatusView.Item.RIGHT,
  predicate = function()
    local active, view = editor()
    if not active or view.doc.lsp_open then return false end
    local db = libraries:get(view.doc)
    return db and libraries.busy[db.language] ~= nil
  end,
  get_item = function()
    local active, view = editor()
    local language = active and libraries:language(view.doc)
    if not language then return {} end
    return { style.dim, "Fetching " .. language .. " tags…" }
  end,
}

core.status_view:add_item {
  name = "slp:index",
  alignment = StatusView.Item.RIGHT,
  predicate = function()
    return workspace.deletion ~= nil
      or workspace.rebuild_request ~= nil
      or workspace.rebuilding ~= nil
      or workspace.scan ~= nil
      or workspace.error ~= nil
      or navigation.request and navigation.request.visible
      or false
  end,
  get_item = function()
    if workspace.deletion then
      return { style.dim, "Deleting symbol databases…" }
    end
    if workspace.rebuild_request then
      return { style.dim, "Detecting language for rebuild…" }
    end
    if workspace.error then return { style.error, "SLP error" } end
    local rebuild = workspace.rebuilding
    if rebuild then
      return {
        style.dim,
        "Rebuilding " .. rebuild.language .. " · " .. workspace:phase(rebuild),
      }
    end
    if navigation.request and navigation.request.visible then
      return {
        style.dim,
        navigation.request.label or "Finding implementation…",
      }
    end
    return {
      style.dim,
      "SLP · "
        .. workspace:phase()
        .. " · "
        .. workspace.index.count
        .. " symbols",
    }
  end,
  command = "slp:status",
  tooltip = "Show SLP index status",
}

return {
  workspace = workspace,
  navigation = navigation,
  hints = hints,
  outline = outline,
}
