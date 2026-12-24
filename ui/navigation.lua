---Open source destinations and coordinate cancellable navigation and reference
---queries.

local core = require "core"
local common = require "core.common"
local DocView = require "core.docview"
local Context = require "plugins.slp.analysis.context"
local Counterpart = require "plugins.slp.navigation.counterpart"
local Imports = require "plugins.slp.analysis.imports"
local Locals = require "plugins.slp.analysis.locals"
local Languages = require "plugins.slp.protocol.languages"
local References = require "plugins.slp.navigation.references"
local Scanner = require "plugins.slp.scanners.scanner"

---@class slp.navigation
---@field workspace slp.workspace
---@field history table
---@field request? table
local Navigation = {}
Navigation.__index = Navigation

---Create a navigation controller with its own jump history.
---@param workspace slp.workspace
function Navigation.new(workspace)
  return setmetatable({ workspace = workspace, history = {} }, Navigation)
end

---Open an existing document or a source supplied by an installed library.
---@param path string|core.doc
---@param installed? table
local function document(path, installed)
  for _, doc in ipairs(core.docs) do
    if
      doc == path
      or doc.abs_filename == path
      or doc.slp_archive_path == path
    then
      return doc
    end
  end
  if type(path) == "string" then
    local entry = installed and installed[path]
    if type(entry) == "table" then
      -- Keep the member in an untitled buffer. Saving an edited copy must
      -- never overwrite its container or write to a path from the archive.
      local data = require("plugins.slp.libraries.archive").read(entry)
      if not data then return end
      local source = require("plugins.slp.index.project").decode(data)
      if not source then return end
      local doc = core.open_doc()
      doc.slp_archive_path = path
      doc.suggested_extension = path:match("%.([%w]+)$")
      ---Use the source name for the read-only document.
      doc.get_name = function() return entry.name end
      doc:insert(1, 1, (source:gsub("^\239\187\191", ""):gsub("\r\n", "\n")))
      doc.new_file = false
      doc:clear_undo_redo()
      doc:clean()
      doc:reset_syntax()
      return doc
    end
    local info = system.get_file_info(path)
    if info and info.type == "file" then return core.open_doc(path) end
  end
end

---Only follow source redirects on an explicit definition request. A library
---or project comment cannot open URLs or files outside the open projects.
---@param tag slp.tag
local function destination(tag)
  if not tag.language or tag.library or type(tag.path) ~= "string" then
    return tag
  end
  local locate = Languages.rules_for(tag.language).source_location
  if not locate then return tag end
  local path, line, col = locate(tag)
  if not path then return tag end
  local candidates = {}
  if common.is_absolute_path(path) then
    candidates[1] = path
  else
    candidates[1] = common.dirname(tag.path) .. PATHSEP .. path
    for _, project in ipairs(core.projects) do
      candidates[#candidates + 1] = project.path .. PATHSEP .. path
    end
  end
  for _, candidate in ipairs(candidates) do
    local target = system.absolute_path(candidate)
    if target then
      for _, project in ipairs(core.projects) do
        if common.path_belongs_to(target, project.path) then
          local file = system.get_file_info(target)
          if file and file.type == "file" then
            return {
              path = target,
              line = math.max(1, line),
              col = math.max(1, col),
              name = tag.name,
            }
          end
        end
      end
    end
  end
  return tag
end

---Convert a tag's location to a selectable position in the destination
---document.
---@param doc core.doc
---@param tag slp.tag
function Navigation.position(doc, tag)
  local line = math.min(tag.line, #doc.lines)
  local col = tag.col or Context.column(doc.lines[line], tag.name)
  return doc:sanitize_position(line, col)
end

---Open a destination and record the previous position for a return jump.
---@param tag slp.tag
---@param back? boolean
function Navigation:jump(tag, back)
  local doc = document(tag.path, self.workspace.installed)
  if not doc then
    core.log(
      "SLP destination is no longer available. Rebuild the index to refresh it."
    )
    return
  end
  local source = core.active_view
  if not back and source:is(DocView) then
    local line, col = source.doc:get_selection()
    self.history[#self.history + 1] =
      { path = source.doc.abs_filename or source.doc, line = line, col = col }
    if #self.history > 100 then table.remove(self.history, 1) end
  end
  local view = core.root_view:open_doc(doc)
  if tag.switch_file then return end
  local line, col = Navigation.position(doc, tag)
  doc:set_selection(line, col)
  view:scroll_to_line(line, true, true, col)
  core.redraw = true
end

---Restore the most recent position from the jump history.
function Navigation:back()
  local target = table.remove(self.history)
  if target then self:jump(target, true) end
end

---Present multiple matching destinations for the user to choose from.
---@param title string
---@param tags? slp.tag[]
function Navigation:pick(title, tags)
  local workspace = self.workspace
  if tags and #tags == 0 then
    core.log(
      workspace.scan and "SLP is still indexing"
        or "SLP found no matching symbols"
    )
    return
  end
  local prompt = core.command_view
  local serial, ready, searching = 0, nil, false
  ---Filter candidate destinations for the command palette.
  ---@param text string
  local function suggest(text)
    serial = serial + 1
    if ready then return ready end
    local index = workspace.index
    if tags or text == "" or index.count < 15000 then
      searching = false
      return index:search(text, tags)
    end
    -- Return control to the prompt while a large workspace is searched.
    -- Only the newest query for this particular prompt can publish results.
    local id = serial
    searching = true
    core.add_thread(function()
      ---Ignore results belonging to a previous prompt or query.
      local function current()
        return id == serial
          and prompt.state.suggest == suggest
          and workspace.index == index
      end
      if not current() then return end
      local deadline = system.get_time() + 0.004
      local results = index:search(text, nil, function()
        if system.get_time() >= deadline then
          coroutine.yield(0)
          deadline = system.get_time() + 0.004
        end
        return current()
      end)
      if current() then
        ready, searching = results, false
        prompt:update_suggestions(text)
        ready, core.redraw = nil, true
      end
    end)
    return {}
  end
  prompt:enter(title, {
    typeahead = false,
    suggest = suggest,
    ---Accept only a listed jump target.
    ---@param item? table
    validate = function(_, item) return item ~= nil end,
    ---Open the selected location.
    ---@param item table
    submit = function(_, item) self:jump(item.tag) end,
  })
  if not tags and workspace.scan then
    core.add_thread(function()
      while prompt.state.suggest == suggest and workspace.scan do
        coroutine.yield(0.4)
        if
          prompt.state.suggest == suggest
          and (not searching or not workspace.scan)
        then
          local selected = prompt.suggestions[prompt.suggestion_idx]
          prompt:update_suggestions()
          for i, item in ipairs(prompt.suggestions) do
            if selected and item.tag == selected.tag then
              prompt.suggestion_idx = i
              break
            end
          end
          core.redraw = true
        end
      end
    end)
  end
end

---Search across compatible indexes for bodies, preserving the selected
---scope, type family and any overloads.
---@param indexes table
---@param declarations slp.tag[]
---@param path string|core.doc
---@param receiver? string
---@param query slp.query
---@param derived_name? string
local function bodies(
  indexes,
  declarations,
  path,
  receiver,
  query,
  derived_name
)
  local source = declarations[1]
  for _, tag in ipairs(declarations) do
    if
      tag.path == path
      and tag.line == query.line
      and tag.col
      and tag.col + #tag.name == query.col
    then
      if tag.scope and tag.signature and Counterpart.declaration(tag) then
        return Counterpart.matches(indexes, tag, false)
      end
      source = tag
      break
    end
  end
  -- A constructor or destructor can resolve to the enclosing type's name.
  -- Only search for derived classes after checking the exact member above.
  if derived_name and not query.declarator then
    local derived = indexes[1]:implementations(derived_name, path, query)
    if #derived > 0 then return derived end
  end
  local results, seen = {}, {}
  local family = Languages.type_family(source)
  if not family and not (source and source.signature) then
    for _, tag in ipairs(declarations) do
      if tag.kind ~= "prototype" and tag.kind ~= "declaration" then
        results[#results + 1] = tag
      end
    end
    return results
  end
  ---Check the candidate against the active symbol search.
  ---@param tag slp.tag
  local function matches(tag)
    if tag.scope ~= source.scope then return false end
    if source.access == "local" and tag.path ~= source.path then
      return false
    end
    if family then return tag.last and Languages.type_family(tag) == family end
    return tag.signature and not Counterpart.declaration(tag)
  end
  for _, index in ipairs(indexes) do
    for _, tag in ipairs(index:lookup(source.name, path, receiver, query)) do
      local active = indexes[1].files[tag.path]
      local shadowed = index ~= indexes[1] and active and active.buffer
      if not shadowed and matches(tag) then
        local key = tostring(tag.path)
          .. ":"
          .. tag.line
          .. ":"
          .. (tag.col or 1)
        if not seen[key] then
          seen[key] = true
          results[#results + 1] = tag
        end
      end
    end
  end
  return results
end

---Jump directly to a unique target or offer the matching declarations.
---@param name string
---@param tags slp.tag[]
function Navigation:destinations(name, tags)
  if #tags == 1 then
    self:jump(tags[1])
  else
    self:pick("SLP · " .. name, tags)
  end
end

---Keep the command responsive on a cold project. A later command, edit,
---caret movement or project switch cancels the delayed jump.
---@param doc core.doc
---@param mode? string
---@param at_line integer
---@param at_col integer
function Navigation:await_implementation(doc, mode, at_line, at_col)
  local workspace, view = self.workspace, core.active_view
  local indexes, pending = workspace:implementation_indexes(doc)
  if not pending then return indexes end
  local line, col = doc:get_selection()
  local id, request =
    doc:get_change_id(), { show_after = system.get_time() + 0.3 }
  self.request = request
  ---Stop the search if the user has moved to another request.
  local function cancelled()
    if self.request ~= request then return true end
    local n, c = doc:get_selection()
    if
      workspace.index ~= indexes[1]
      or core.active_view ~= view
      or view.doc ~= (doc.slp_source or doc)
      or n ~= line
      or c ~= col
      or doc:get_change_id() ~= id
    then
      self.request, core.redraw = nil, true
      return true
    end
    if not request.visible and system.get_time() >= request.show_after then
      request.visible, core.redraw = true, true
    end
    return false
  end
  core.add_thread(function()
    local checked = false
    while pending do
      coroutine.yield(0.03)
      if cancelled() then return end
      indexes, pending = workspace:implementation_indexes(doc)
      local path = doc.abs_filename
      local file = indexes[1].files[path]
      if
        pending
        and not checked
        and mode ~= "type"
        and file
        and file.buffer
        and file.change_id == id
      then
        checked = true
        local name, _, _, receiver, _, query =
          Context.symbol(indexes[1], doc, at_line or line, at_col or col)
        local tags = name
          and indexes[1]:definitions(name, path, receiver, query)
        if
          tags
          and tags[1]
          and (tags[1].signature or Languages.type_family(tags[1]))
        then
          local extra = workspace:nearby(doc, name, pending, cancelled)
          if cancelled() then return end
          if extra then indexes[#indexes + 1] = extra end
          local matches
          if not mode and query and query.declarator then
            matches = Counterpart.matches(indexes, query.declarator, true)
          else
            matches = bodies(indexes, tags, path, receiver, query)
          end
          if #matches > 0 then
            self.request, core.redraw = nil, true
            return self:destinations(name, matches)
          end
        end
      end
    end
    core.redraw = true
    self:definition(doc.slp_source or doc, mode, at_line, at_col)
  end)
end

---Resolve the symbol at the requested position and navigate according to the
---selected command.
---@param doc core.doc
---@param mode? string
---@param line? integer
---@param col? integer
function Navigation:definition(doc, mode, line, col)
  self.request = nil
  local index
  doc, index = self.workspace:context(doc, line, col)
  local db = mode ~= "implementation" and self.workspace.libraries:get(doc)
  local library = db and db.index
  local indexes
  if mode == "implementation" then
    indexes = self:await_implementation(doc, mode, line, col)
    if not indexes then return end
  end
  if not mode then
    local n, caret = line, col
    if not n then
      n, caret = doc:get_selection()
    end
    local source = Locals.current(
      index.files[doc.abs_filename or doc.slp_source or doc],
      doc
    )
    for _, ref in ipairs(source and source.imports or {}) do
      local pos = n == ref.line
        and Scanner.import_column(
          Languages.rules_for(source.language),
          doc,
          n,
          ref.spec
        )
      if pos and pos <= caret and caret <= pos + #ref.spec then
        local targets = {}
        local paths = Imports.resolve(index, source.path, ref.spec)
        if not next(paths) and library then
          paths =
            Imports.resolve(library, source.path, ref.spec, source.language)
          if not next(paths) then paths = library:interface_paths(ref.spec) end
        end
        for target in pairs(paths) do
          targets[#targets + 1] = {
            path = target,
            line = 1,
            col = 1,
            kind = "module",
            name = ref.spec,
          }
        end
        if #targets == 1 then return self:jump(targets[1]) end
        if #targets > 1 then return self:pick("Imported modules", targets) end
      end
    end
  end
  local name, _, stop, receiver, reference, query =
    Context.symbol(index, doc, line, col, library)
  if not name then
    core.log("Place the cursor on a symbol")
    return
  end
  local path = doc.abs_filename or doc.slp_source or doc
  query = query or Context.at(index, doc, line or doc:get_selection(), stop)
  if not mode and not receiver and query.visible[name] then
    -- A later write can refine the current type without changing which
    -- declaration owns the binding. Preserve branch choices for implicit locals.
    if query.visible[name].write then
      local file = doc.slp_file or Locals.current(index.files[path], doc)
      local binding = file
        and References.binding(file.locals, query.line, query.col, name)
      if binding and not binding.write then
        return self:jump(destination(binding))
      end
    end
    local writes = query.branches and query.branches[name]
    if writes and #writes > 1 then return self:destinations(name, writes) end
    return self:jump(destination(query.visible[name]))
  end
  local tags = index:definitions(name, path, receiver, query)
  if
    not mode
    and query.declarator
    and not Counterpart.declaration(query.declarator)
  then
    -- Reuse the toggle's overload and scope checks. If there is no separate
    -- declaration, the definition under the caret is still a valid target.
    local declarations = Counterpart.matches({ index }, query.declarator, true)
    if
      #declarations == 0
      and self.workspace.scan
      and Languages.file_role(query.language, path)
    then
      indexes = self:await_implementation(doc, mode, line, col)
      if not indexes then return end
      declarations = Counterpart.matches(indexes, query.declarator, true)
    end
    if #declarations > 0 then tags = declarations end
  end
  if not mode and reference and reference.kind == "header" and #tags == 0 then
    -- Only offer files already indexed in the workspace. Prefer a quoted
    -- include relative to this file when its exact target exists.
    local suffix = "/" .. name:gsub("\\", "/")
    local dir = doc.abs_filename and common.dirname(doc.abs_filename)
    local local_path
    if dir then
      local ok, resolved = pcall(common.normalize_path, dir .. PATHSEP .. name)
      if ok then local_path = resolved end
    end
    ---Match the requested header using its relative path or full suffix.
    ---@param target string
    local function matches(target)
      return target == local_path
        or target:sub(-#suffix):gsub("\\", "/") == suffix
    end
    ---Create a jump target at the start of a matching file.
    ---@param target string
    local function add(target)
      tags[#tags + 1] =
        { name = name, kind = "header", path = target, line = 1, col = 1 }
    end
    for target in pairs(index.files) do
      if type(target) == "string" and matches(target) then add(target) end
    end
    if reference.roles == "local" then
      for _, tag in ipairs(tags) do
        if tag.path == local_path then
          tags = { tag }
          break
        end
      end
    end
  end
  if not mode and #tags == 0 and library then
    -- Only a verified source file has a real declaration to open.
    for _, candidate in
      ipairs(Context.definitions(index, query, name, receiver))
    do
      if candidate.interface then
        if tags[1] and tags[1].user ~= candidate.user then break end
        tags[#tags + 1] = candidate
      end
    end
  end
  if mode == "type" then
    local typename = Context.type_of(index, query, name, receiver)
      or index:type_of(name, path)
    tags = typename and index:definitions(typename, path, nil, query) or {}
    if typename and #tags == 0 and library then
      for _, tag in
        ipairs(
          library:definitions(typename, nil, nil, Context.library_query(query))
        )
      do
        if tag.external then tags[#tags + 1] = tag end
      end
    end
  elseif mode == "implementation" then
    tags = bodies(indexes, tags, path, receiver, query, name)
  end
  if
    mode ~= "implementation"
    and tags[1]
    and not tags[1].library
    and not tags[1].last
    and Languages.type_family(tags[1])
  then
    -- A shared header can be open in a different language than its body.
    -- Keep the forward declaration as a destination for opaque types.
    indexes = self:await_implementation(doc, mode, line, col)
    if not indexes then return end
    local matches = bodies(indexes, tags, path, receiver, query)
    if #matches > 0 then tags = matches end
  end
  if not mode then
    for i, tag in ipairs(tags) do
      tags[i] = destination(tag)
    end
  end
  self:destinations(name, tags)
end

---Explicit project queries can span thousands of source locations.
---Cancel it when the initiating selection, document or index changes.
---@param doc core.doc
---@param mode? string
function Navigation:project_query(doc, mode)
  self.request = nil
  local workspace, view = self.workspace, core.active_view
  local line, col = doc:get_selection(true)
  local projected, index = workspace:context(doc, line, col)
  local rules = Languages.rules_for(workspace.language)
  if not rules.patterns then
    return core.log("SLP has no scanner for this language")
  end
  local name, first = Scanner.identifier(rules, projected, line, col)
  local toggle = mode == "toggle" or mode == "file"
  if not name and not toggle then
    return core.log("Place the cursor on a code identifier")
  end
  local id, path = doc:get_change_id(), doc.abs_filename or doc
  ---Start a reference, rename or counterpart request for this position.
  ---@param replacement? string
  local function search(replacement)
    local request = {
      label = toggle and "Finding counterpart…"
        or mode == "hierarchy" and "Finding calls…"
        or "Finding references to " .. name .. "…",
    }
    self.request = request
    ---Require the original request and caret to remain current.
    local function current()
      local n, c = doc:get_selection(true)
      return self.request == request
        and workspace.index == index
        and core.active_view == view
        and view.doc == doc
        and doc:get_change_id() == id
        and line == n
        and col == c
        and (doc.abs_filename or doc) == path
    end
    local start = system.get_time()
    local deadline = start + 0.004
    ---Yield during a pending lookup and show progress for longer searches.
    ---@param wait? number
    local function checkpoint(wait)
      if wait or system.get_time() >= deadline then
        if not request.visible and system.get_time() - start > 0.2 then
          request.visible, core.redraw = true, true
        end
        coroutine.yield(wait or 0)
        if not current() then error(request, 0) end
        deadline = system.get_time() + 0.004
      end
      return true
    end
    ---Wait for eligible indexes and resolve the current navigation request.
    local function find()
      while current() do
        local indexes, pending = workspace:implementation_indexes(projected)
        local file = index.files[path]
        if
          file
          and file.buffer
          and file.change_id == id
          and (
            not pending
            or not toggle
              and mode ~= "hierarchy"
              and References.lexical(file, projected, name, line, first)
          )
        then
          if toggle then
            return Counterpart.toggle(
              indexes,
              projected,
              line,
              col,
              mode == "file",
              checkpoint
            )
          end
          return References.find(
            workspace,
            doc,
            line,
            col,
            mode,
            replacement,
            checkpoint,
            indexes
          )
        end
        if workspace.error or not pending and system.get_time() - start > 5 then
          return nil, workspace.error or "SLP has no current document index"
        end
        checkpoint(0.02)
      end
    end
    core.add_thread(function()
      local ok, result, message, title = pcall(find)
      local publish = current()
      if self.request == request then
        self.request, core.redraw = nil, true
      end
      if not publish then return end
      if not ok then return core.warn("SLP · %s", result) end
      if not result then return core.log("%s", message) end
      if toggle then
        if #result == 0 then return core.log("%s", message) end
        return self:destinations(title or "Switch Header / Source", result)
      end
      if mode == "hierarchy" then
        local Hierarchy = require "plugins.slp.ui.hierarchy"
        return Hierarchy.open(self, result)
      end
      if result.count == 0 then
        return core.log("SLP found no resolved matches for %s", name)
      end
      local Results = require "plugins.slp.ui.referenceview"
      local results = Results(self, result)
      core.root_view:get_active_node():add_view(results)
      results.list:set_focus(true)
    end)
  end
  if mode == "rename" then
    core.command_view:enter("Rename " .. name, {
      text = name,
      select_text = true,
      ---@param text string
      validate = function(text)
        return text ~= name and References.valid(rules, text)
      end,
      ---@param text string
      submit = function(text) search(text) end,
    })
  else
    search()
  end
end

return Navigation
