---Connect completion, symbol documentation and signature help to the active
---document view.

local core = require "core"
local common = require "core.common"
local command = require "core.command"
local config = require "core.config"
local style = require "core.style"
local syntax = require "core.syntax"
local tokenizer = require "core.tokenizer"
local View = require "core.view"
local DocView = require "core.docview"
local RootView = require "core.rootview"
local Context = require "plugins.slp.analysis.context"
local Construction = require "plugins.slp.analysis.construction"
local Commands = require "plugins.slp.completion.commands"
local Access = require "plugins.slp.analysis.access"
local Interpolation = require "plugins.slp.completion.interpolation"
local Documentation = require "plugins.slp.protocol.documentation"
local DocComments = require "plugins.slp.completion.doccomments"
local Icons = require "plugins.slp.ui.icons"
local Index = require "plugins.slp.index.symbols"
local Layout = require "plugins.slp.ui.hintlayout"
local PathIndex = require "plugins.slp.completion.pathindex"
local Paths = require "plugins.slp.completion.paths"
local Locals = require "plugins.slp.analysis.locals"
local Languages = require "plugins.slp.protocol.languages"

---@class slp.hints : core.view
---@field workspace slp.workspace
---@field autocomplete? table
---@field doc? core.doc
---@field rows? table Logical rows before wrapping
---@field lines? table[] Wrapped rows with precomputed vertical positions
---@field content_height? number
---@field hover_end? integer Exclusive column of the hovered word
---@field mode? string
---@field line? integer
---@field col? integer
local Hints = View:extend()

---Initialize the floating information view and its autocomplete integration.
---@param workspace slp.workspace
function Hints:new(workspace)
  Hints.super.new(self)
  self.workspace = workspace
  self:set_floating(true, {
    focus = "none",
    interactive = false,
    dismiss_on_escape = true,
    dismiss_on_outside_click = true,
    consume_outside_click = false,
  })
end

---Lay out documentation or signatures and anchor the popup at the source
---position.
---@param view core.docview
---@param line integer
---@param col integer
---@param tags slp.tag[]
---@param mode string
---@param argument? integer
---@param spans? table
---@param query? slp.query
function Hints:display(view, line, col, tags, mode, argument, spans, query)
  local rows = {}
  ---Append a styled segment to the hint.
  ---@param text string
  ---@param font renderer.font
  ---@param color renderer.color
  ---@param divider? boolean
  local function add(text, font, color, divider)
    local row = { text = text, font = font, color = color, divider = divider }
    rows[#rows + 1] = row
    return row
  end
  ---Tokenize once at layout time. Keep the whole row for measuring the
  ---active argument even when it spans several syntax tokens.
  ---@param text string
  ---@param language? string
  ---@param color renderer.color
  ---@return table
  local function code(text, language, color)
    local row = add(text, style.code_font, color)
    if #text <= 1024 then
      local key = Documentation.code_language(language, text)
      local grammar = syntax.get("snippet." .. key)
      if grammar == syntax.plain_text_syntax then grammar = view.doc.syntax end
      if grammar then
        local tokens, _, resume = tokenizer.tokenize(grammar, text)
        if not resume and #tokens > 2 then row.tokens = tokens end
      end
    end
    return row
  end
  ---Keep each note on its own line, even when the summary is long.
  ---@param tag slp.tag
  ---@param active? table
  ---@param summary? string
  ---@param returns? string
  ---@param result? string
  local function documentation(tag, active, summary, returns, result)
    local font = style.font
    local divider = true
    ---Keep the note intact so it can reflow when the editor is resized.
    ---@param text? string
    ---@param label? string
    local function note(text, label)
      if not text or text == "" then return end
      local body = Documentation.plain(text):gsub("%s+", " ")
      if label then body = label .. " — " .. body end
      add(body, font, style.text, divider).label = label
      divider = false
    end
    if mode == "signature" then
      note(active and active.documentation or tag.documentation)
      return
    end
    note(summary)
    for _, param in ipairs(tag.parameters or {}) do
      if param.documentation and param.documentation ~= "" then
        local name = Index.parameter_name(tag, param)
        local type_name = param.typeref and param.typeref .. " " or ""
        note(param.documentation, "@param " .. type_name .. name)
      end
    end
    if returns then
      local label = result and #result < 36 and "@return " .. result
        or "@return"
      note(returns, label)
    end
  end
  if mode == "values" then
    for _, row in ipairs(tags.rows) do
      add(row.text, style.code_font, style.accent)
      if row.parameter then
        rows[#rows].parameter = row.parameter
        rows[#rows].start = row.start
      end
    end
    if tags.help then add(tags.help, style.font, style.text) end
  end
  for i = 1, math.min(3, #tags) do
    local tag = tags[i]
    local title = Index.label(tag, query)
    local span = spans and spans[tag]
    if span and span.keyword then
      title = title .. "    ·    "
      span.start = #title + 1
      title = title .. span.text
    elseif argument then
      if span then span.start = #title - #tag.signature + span.start end
      title = title .. "    ·    argument " .. argument
    end
    local language = tag.language or query and query.language
    local header = code(title, language, style.accent)
    if span then
      header.parameter = span.text
      header.start = span.start
      header.offset = style.code_font:get_width(title:sub(1, span.start - 1))
    end
    local summary, returns, result
    if mode ~= "signature" then
      summary, returns, result = Documentation.sections(tag.documentation)
      result = result or Index.result_type(tag)
    end
    if
      result
      and style.code_font:get_width(result)
        < style.code_font:get_width("M") * 60
    then
      header.result = " → " .. result
    elseif result then
      code("→ " .. result, language, style.text)
    elseif
      mode ~= "signature"
      and tag.declaration
      and not tag.signature
      and tag.declaration ~= title
    then
      code(tag.declaration, language, style.text)
    end
    if i == 1 then documentation(tag, span, summary, returns, result) end
    add(Index.detail(tag, query, result ~= nil), style.font, style.dim)
  end
  if #tags > 3 then
    add("+" .. (#tags - 3) .. " more definitions", style.font, style.text)
  end
  local x, y = view:get_line_screen_position(line, col)
  local opts = self.floating_options
  opts.owner = view
  opts.anchor = {
    side = "top",
    gap = style.padding.y,
    ---Recompute the anchor when the document scrolls.
    target = function()
      if not view.doc.lines[line] then return end
      local left, top = view:get_line_screen_position(line, col)
      return { x = left, y = top, w = 0, h = view:get_line_height() }
    end,
  }
  self.rows, self.mode, self.pending = rows, mode, nil
  self.line, self.col = view.doc:get_selection()
  self.change = view.doc:get_change_id()
  self.scroll_x, self.scroll_y = view.scroll.x, view.scroll.y
  self:reflow(x, y)
  self:show_floating()
end

---Use the editor's current viewport, including in split or tiled windows.
---Keep a long popup scrollable and the active argument in view.
---@param x number
---@param y number
function Hints:reflow(x, y)
  local root = core.root_view
  local width, height = root.size.x, root.size.y
  if width <= 0 or height <= 0 then
    width, height = system.get_window_size(core.window)
  end
  self.viewport_width, self.viewport_height = root.size.x, root.size.y
  self.scale, self.code_size = SCALE, style.code_font:get_size()
  local max_width =
    math.min(width - 2 * style.padding.x, math.max(260 * SCALE, width * 0.65))
  local limit = math.max(1, math.floor(max_width - 2 * style.padding.x))
  local lines, w, h, active = Layout.measure(self.rows, limit)
  local anchor = self.floating_options.anchor.target()
  local available = height
  if anchor then
    local above = anchor.y - root.position.y
    available = math.max(above, height - above - anchor.h) - style.padding.y
  end
  local max_height = math.max(1, math.min(available, height * 0.55))
  if h > max_height then
    local available_width = math.max(1, limit - style.scrollbar_size)
    if w > available_width + 2 * style.padding.x then
      lines, w, h, active = Layout.measure(self.rows, available_width)
    end
    w = w + style.scrollbar_size
  end
  self.lines, self.content_height = lines, h
  self.scrollable = h > max_height
  self.floating_options.interactive = self.scrollable
  self.floating_options.anchor.gap = self.scrollable and 0 or style.padding.y
  self:set_floating_bounds(x, y, math.min(w, width), math.min(h, max_height))
  self.scroll.to.y = active and math.max(0, active - max_height / 2) or 0
  self:clamp_scroll_position()
  self.scroll.y = self.scroll.to.y
  self:update_scrollbar()
end

---Expose the full content height to the editor's scrollbar.
---@return number
function Hints:get_scrollable_size() return self.content_height or 0 end

---Scroll the hint without changing the document under it.
---@param y number
function Hints:on_mouse_wheel(y)
  self.scroll.to.y = self.scroll.to.y - y * config.mouse_wheel_scroll
  self:clamp_scroll_position()
  core.redraw = true
  return true
end

---Dismiss a hover when the pointer moves from the hint to another view.
function Hints:on_mouse_left()
  Hints.super.on_mouse_left(self)
  if self.mode == "hover" and self.floating_visible then
    self:hide_floating()
  end
end

---Refresh the floating view and dismiss requests whose source position
---changed.
function Hints:update()
  local view = self.floating_options.owner
  if not view then return end
  local line, col = view.doc:get_selection()
  if
    core.active_view ~= view
    or self.line ~= line
    or self.col ~= col
    or self.change ~= view.doc:get_change_id()
    or (
      self.mode == "hover"
      and (view.scroll.x ~= self.scroll_x or view.scroll.y ~= self.scroll_y)
    )
  then
    self:hide_floating()
    return
  end
  local size = core.root_view.size
  if
    self.viewport_width ~= size.x
    or self.viewport_height ~= size.y
    or self.scale ~= SCALE
    or self.code_size ~= style.code_font:get_size()
  then
    self:reflow(self.position.x, self.position.y)
    core.root_view:place_floating_view(self)
  end
  Hints.super.update(self)
end

---Synchronize popup state after the editor changes floating visibility.
---@param visible boolean
function Hints:on_floating_visibility_changed(visible)
  if not visible then
    self.hover_end = nil
    self.floating_options.owner = nil
    self.floating_options.anchor = nil
  end
end

---Draw the visible hint rows and highlight the active argument span.
function Hints:draw()
  local x, y, w, h = self:get_floating_bounds()
  self:draw_background(style.divider)
  renderer.draw_rect(
    x + SCALE,
    y + SCALE,
    w - 2 * SCALE,
    h - 2 * SCALE,
    style.background3
  )
  local top = y - math.floor(self.scroll.y)
  core.push_clip_rect(x + SCALE, y + SCALE, w - 2 * SCALE, h - 2 * SCALE)
  for _, row in ipairs(self.lines) do
    local line_y = top + row.y
    if line_y >= y + h then break end
    if line_y + row.font:get_height() + style.padding.y > y then
      local y = line_y
      if row.divider then
        renderer.draw_rect(
          x + style.padding.x,
          y,
          w - 2 * style.padding.x,
          SCALE,
          style.divider
        )
        y = y + style.padding.y
      end
      if row.parameter then
        local left, width =
          x + style.padding.x + row.offset, row.font:get_width(row.parameter)
        renderer.draw_rect(
          left,
          y,
          width,
          row.font:get_height(),
          style.selection
        )
        renderer.draw_rect(
          left,
          y + row.font:get_height(),
          width,
          SCALE,
          style.accent
        )
      end
      local left = x + style.padding.x
      if row.label then
        left = renderer.draw_text(row.font, row.label, left, y, style.accent)
        renderer.draw_text(
          row.font,
          row.text:sub(#row.label + 1),
          left,
          y,
          row.color
        )
      elseif row.tokens then
        for _, kind, text in tokenizer.each_token(row.tokens) do
          left = renderer.draw_text(
            row.font,
            text,
            left,
            y,
            style.syntax[kind] or row.color
          )
        end
      else
        left = renderer.draw_text(row.font, row.text, left, y, row.color)
      end
      if row.result then
        renderer.draw_text(row.font, row.result, left, y, style.text)
      end
    end
  end
  core.pop_clip_rect()
  if self.scrollable then self:draw_scrollbar() end
end

---Match an actual library declaration, not a vocabulary word, an inferred
---container or a different symbol that happens to share the short name.
---@param name string
---@param project slp.tag
---@param library slp.tag
---@param query slp.query
local function same_symbol(name, project, library, query)
  if
    project.library
    or project.access == "local"
    or not library.library
    or not (library.interface or library.signature or library.declaration or library.documentation)
    or project.name ~= library.name
    or project.scope ~= library.scope
  then
    return false
  end
  local binding = not query.operator and query.imports[name]
  if binding and binding.paths[project.path] then return false end
  return project.kind == library.kind or project.signature and library.signature
end

---Prepare matching signatures for display at the current access site.
---@param index slp.index
---@param query slp.query
---@param name string
---@param receiver? string
---@param results table
local function present(index, query, name, receiver, results)
  results = Construction.signatures(index, query, name, receiver, results)
    or results
  local overloads = Languages.rules_for(query.language).overloads
  if query.access or overloads then
    local presented = {}
    for _, tag in ipairs(results) do
      presented[#presented + 1] = Access.present(tag, query)
      if overloads then
        for _, variant in ipairs(overloads(tag) or {}) do
          presented[#presented + 1] = Access.present(variant, query)
        end
      end
    end
    results = presented
  end
  if not results[1] or not results[1].library then return results end
  -- Retain overloads from the best library source for each scope.
  local tags, providers, seen = {}, {}, {}
  for _, tag in ipairs(results) do
    local scope = tag.scope or ""
    local provider = (
      tag.library == "Built-ins"
      or tag.interface and not tag.user and not tag.external
    )
        and "Built-ins"
      or tag.path
    providers[scope] = providers[scope] or provider
    local key = scope .. "\n" .. (tag.signature or "")
    if providers[scope] == provider and not seen[key] then
      tags[#tags + 1], seen[key] = tag, true
    end
  end
  return tags
end

---Combine project definitions and library documentation for a lookup.
---@param index slp.index
---@param query slp.query
---@param name string
---@param receiver? string
local function definitions(index, query, name, receiver)
  local local_tag = not receiver and query.visible and query.visible[name]
  if local_tag and local_tag.signature then
    return present(index, query, name, receiver, { local_tag })
  end
  local results, alternatives =
    Context.definitions(index, query, name, receiver, true)
  if not alternatives then
    return present(index, query, name, receiver, results)
  end
  local primary = {}
  for _, tag in ipairs(alternatives) do
    if same_symbol(name, results[1], tag, query) then
      primary[#primary + 1] = tag
    end
  end
  local project = present(index, query, name, receiver, results)
  if #primary == 0 then return project end
  -- Resolve overloads and constructor arguments independently so a library
  -- provider filter cannot discard the project declaration.
  primary = present(index, query, name, receiver, primary)
  for _, tag in ipairs(project) do
    primary[#primary + 1] = tag
  end
  return primary
end

-- A documentation tab is a snapshot. Refresh a matching open tab on an
-- explicit request without keeping closed documents or readers alive.
local help_tabs = setmetatable({}, { __mode = "v" })

---Open persistent Markdown documentation for the selected declarations.
---@param tags slp.tag[]
---@param query? slp.query
local function show_documentation(tags, query)
  local first = tags[1]
  local label = Access.qualified(first, query)
  local key = table.concat({
    query.language or "",
    tostring(first.path or first.library),
    label,
    first.kind,
    first.line or 0,
  }, "\0")
  local parts = {}
  for _, tag in ipairs(tags) do
    parts[#parts + 1] = Index.description(tag, query)
  end
  local text = "# "
    .. Documentation.markdown(label)
    .. "\n\n"
    .. table.concat(parts, "\n\n---\n\n")
  local tab = help_tabs[key]
  local node = tab and core.root_view.root_node:get_node_for_view(tab)
  if node then
    if tab:get_text() ~= text then tab:set_text(text) end
    node:set_active_view(tab)
  else
    local MarkdownView = require "core.markdownview"
    tab = MarkdownView { text = text, title = label }
    ---Keep the documentation tab title independent of its contents.
    tab.get_name = function() return "Help · " .. label end
    tab.context = "application"
    help_tabs[key] = tab
    core.root_view:get_active_node_default():add_view(tab)
  end
end

---Resolve the keyboard or mouse position and show symbol information.
---@param view core.docview
---@param mouse? boolean|table
---@param in_tab? boolean
function Hints:info(view, mouse, in_tab)
  local line, col
  if mouse then
    line, col = view:resolve_screen_position(mouse.x, mouse.y)
  end
  local doc, index = self.workspace:context(view.doc, line, col)
  local db = self.workspace.libraries:get(doc)
  local name, start, stop, receiver, _, query =
    Context.symbol(index, doc, line, col, db and db.index)
  local tags
  if name then
    query = query
      or Context.at(
        index,
        doc,
        line or doc:get_selection(),
        col or start,
        db and db.index
      )
    local local_tag = not receiver and query.visible[name]
    local sources = local_tag
        and (query.branches and query.branches[name] or { local_tag })
      or definitions(index, query, name, receiver)
    tags = {}
    for i, tag in ipairs(sources) do
      tags[i] = i <= 3 and Context.typed(index, query, tag) or tag
    end
  end
  if tags and #tags > 0 then
    if in_tab then
      self:hide_floating()
      return show_documentation(tags, query)
    end
    line = line or doc:get_selection(true)
    if mouse then
      local x, y = view:get_line_screen_position(line, start)
      local right = view:get_line_screen_position(line, stop)
      if
        mouse.x < x
        or mouse.x > right
        or mouse.y < y
        or mouse.y > y + view:get_line_height()
      then
        return
      end
    end
    self:display(
      view,
      line,
      start,
      tags,
      mouse and "hover" or "info",
      nil,
      nil,
      query
    )
    self.hover_end = mouse and stop or nil
  elseif not mouse then
    core.log("SLP could not find a definition here")
  end
end

---Extract the display name of a keyword parameter.
---@param param string|table
local function keyword_label(param)
  return (
    param.label
    or param.name .. (param.typeref and ": " .. param.typeref or "")
  ) .. (param.default and " = " .. param.default or "")
end

---Collect keyword arguments still available after the supplied positional
---arguments.
---@param tag slp.tag
---@param rules table
---@param positional integer
local function named_arguments(tag, rules, positional)
  if tag.keywords then return tag.keywords end
  if not rules.keyword_name or not tag.signature then return {} end
  local names, index = {}, 0
  Locals.parameters(tag.signature, function(text)
    if text == "/" then
      names = {}
      return
    end
    if text == "*" then return end
    local name = rules.keyword_name(text)
    if name ~= tag.receiver or not name then
      index = index + 1
      if name and index > positional then
        names[#names + 1] = { name = name, label = text }
      end
    end
  end)
  return names
end

---Map the active call argument to its displayed parameter.
---@param tag slp.tag
---@param receiver? string
---@param argument integer
---@param keyword? string
local function active_parameter(tag, receiver, argument, keyword)
  if keyword then
    for _, param in
      ipairs(named_arguments(tag, Languages.rules_for(tag.language), 0))
    do
      if param.name == keyword then
        return {
          keyword = true,
          text = keyword_label(param),
          documentation = param.documentation,
        }
      end
    end
    return
  end
  local position, span, index = 0, nil, 0
  Locals.parameters(tag.signature, function(text, start)
    if text == "*" or text == "/" then return end
    index = index + 1
    if
      receiver
      and position == 0
      and not tag.implicit
      and tag.receiver
      and tag.parameters
      and tag.parameters[index]
      and tag.parameters[index].name == tag.receiver
    then
      return
    end
    position = position + 1
    if position == argument or text:match("^%.%.%.") or text:match("^%*") then
      local param = tag.parameters and tag.parameters[index]
      span = {
        text = text,
        start = start,
        documentation = param and param.documentation,
      }
      return true
    end
  end)
  return span
end

---Use the same caret context for automatic completion and explicit help.
---@param db table
---@param rules table
---@param doc core.doc
---@param line integer
---@param caret integer
---@param partial string
local function value_context(db, rules, doc, line, caret, partial)
  if not rules or not db then return end
  local property, text, first, last =
    Context.value(rules, doc, line, caret, db.values)
  local values = property and db.values[property]
  if first then partial = doc.lines[line]:sub(first, caret - 1) end
  local signature = values
    and text
    and rules.value_signature
    and rules.value_signature(property, text, partial, values)
  return property, values, signature, first, last
end

---Show applicable overloads and parameter documentation for the enclosing
---call.
---@param view core.docview
---@param automatic? boolean
function Hints:signature(view, automatic)
  local doc, index = self.workspace:context(view.doc)
  local db = self.workspace.libraries:get(doc)
  local rules = Languages.rules_for(Languages.detect(doc))
  if not automatic and rules.commands then
    local line, col = doc:get_selection()
    local site = Commands.site(
      rules.commands,
      index,
      doc,
      line,
      col,
      db and db.index,
      true,
      self.workspace.commands,
      Interpolation.at(rules, doc, line, col)
    )
    if site and site.usage then
      self:display(view, line, col, {
        rows = { { text = site.usage } },
        help = site.summary,
      }, "values")
      return
    end
  end
  if db and not automatic then
    local rules = Languages.rules_for(db.language)
    if rules.value_signature then
      local line, caret = doc:get_selection()
      local partial = self.autocomplete
          and self.autocomplete.get_partial_symbol()
        or ""
      local _, _, signature =
        value_context(db, rules, doc, line, caret, partial)
      if signature and #signature.rows > 0 then
        self:display(view, line, caret, signature, "values")
        return
      end
    end
  end
  local name, receiver, argument, query = Context.call(
    index,
    doc,
    db and db.index,
    db and Languages.rules_for(db.language).keyword_separator
  )
  if not name and not automatic then
    local word, _, _, qualifier, _, context =
      Context.symbol(index, doc, nil, nil, db and db.index)
    name, receiver, query = word, qualifier, context
  end
  local tags, spans, other = {}, {}, {}
  if name then
    query = query or Context.at(index, doc, nil, nil, db and db.index)
    for _, tag in ipairs(definitions(index, query, name, receiver)) do
      if tag.signature then
        spans[tag] = argument
          and active_parameter(tag, receiver, argument, query.keyword)
        local list = spans[tag] and tags or other
        list[#list + 1] = tag
      end
    end
    -- Keep the original list when signatures don't expose usable parameters.
    if #tags == 0 then tags = other end
  end
  if #tags > 0 then
    local line, col = doc:get_selection()
    self:display(view, line, col, tags, "signature", argument, spans, query)
  elseif not automatic then
    core.log("SLP has no signature here")
  end
end

-- Pragtical 3.16 sorts automatic sources together and applies its display
-- limit immediately afterwards. The manual API suppresses document words.
-- Mark our rows through Autocomplete's data field, then stably group only
-- mixed lists containing those rows. Other fuzzy searches keep their order.
local source_id = {}

---Rank SLP results while preserving the other autocomplete sources.
---@param matches table
---@param needle string
local function prioritize(matches, needle)
  local ranked, tagged
  for _, item in ipairs(matches) do
    local data = type(item) == "table" and rawget(item, "data")
    if type(data) == "table" and rawget(data, "source") == source_id then
      if not ranked then
        ranked, tagged = {}, {}
      end
      ranked[#ranked + 1] = item
      tagged[item.text] = true
    end
  end
  if not ranked then return matches end
  table.sort(ranked, function(a, b)
    if (a.text == needle) ~= (b.text == needle) then return a.text == needle end
    if a.data.rank ~= b.data.rank then return a.data.rank > b.data.rank end
    if #a.text ~= #b.text and needle ~= "" then return #a.text < #b.text end
    return a.text < b.text
  end)
  for _, item in ipairs(matches) do
    if not tagged[item.text] then ranked[#ranked + 1] = item end
  end
  return ranked
end

---Install the ranking hook without changing unrelated autocomplete lookups.
---@param ac table
local function install_priority(ac)
  local match = common.fuzzy_match
  ---Merge the SLP ranking with ordinary word matches.
  ---@param items table
  ---@param needle string
  ---@param files? boolean
  function common.fuzzy_match(items, needle, files)
    if
      files == false
      and (ac.map.slp or ac.map_manually.slp)
      and type(items) == "table"
      and type(items[1]) == "table"
      and rawget(items[1], "text")
    then
      -- The editor can treat a whole compound expression as one word.
      -- When this manual list belongs to us, filter by the replacement
      -- range used for lookup and insertion, leaving other sources alone.
      local manual = ac.map_manually.slp
      local first = manual and manual.items[1]
      local data = rawget(items[1], "data")
      if
        manual
        and #items == #manual.items
        and type(data) == "table"
        and rawget(data, "source") == source_id
        and data.partial
      then
        needle = data.partial
      elseif
        first
        and first.data
        and first.data.exclusive
        and getmetatable(items[1]) == getmetatable(first)
      then
        -- Autocomplete fills unused manual rows from syntax and word
        -- sources. These do not belong in a path or documentation slot.
        for _, item in ipairs(items) do
          if item == first then
            return prioritize(manual.items, first.data.partial)
          end
        end
        return {}
      end
      return prioritize(match(items, needle, files), needle)
    end
    return match(items, needle, files)
  end
end

---Register only the matching prefix before Pragtical refreshes its popup.
---@param index slp.index
---@param doc core.doc
---@param library? slp.index
---@param rules table
---@param partial string
local function keyword_items(index, doc, library, rules, partial)
  local name, receiver, _, query =
    Context.call(index, doc, library, rules.keyword_separator)
  if not query or not query.supplied then return end
  local items = {}
  for _, tag in ipairs(definitions(index, query, name, receiver)) do
    for _, param in ipairs(named_arguments(tag, rules, query.positional)) do
      if
        not query.supplied[param.name]
        and param.name:sub(1, #partial) == partial
      then
        local suffix = rules.keyword_suffix or rules.keyword_separator .. " "
        local language = tag.language or query.language
        local detail = param.documentation
            and Documentation.markdown(param.documentation)
          or Documentation.code(language, Index.label(tag, query))
        local key = param.name .. suffix
        items[key] = items[key]
          or {
            tag = { kind = "parameter" },
            rank = 400,
            desc = Documentation.code(language, keyword_label(param))
              .. "\n\n"
              .. detail,
          }
      end
    end
  end
  if next(items) then return items end
end

---Retry only at the original caret. Return nil from ready while waiting,
---false to cancel, or true to publish a new completion list.
---@param hints slp.hints
---@param view core.docview
---@param db table
---@param manual? boolean
---@param line integer
---@param caret integer
---@param ready boolean|function
local function retry_completion(hints, view, db, manual, line, caret, ready)
  local workspace, doc = hints.workspace, view.doc
  local request, change, path = {}, doc:get_change_id(), doc.abs_filename
  hints.waiting = request
  local deadline = system.get_time() + 2
  core.add_thread(function()
    local retry
    repeat
      coroutine.yield(0.03)
      if hints.waiting ~= request then return end
      local row, col = doc:get_selection()
      if
        core.active_view ~= view
        or view.doc ~= doc
        or doc.abs_filename ~= path
        or doc:has_selection()
        or row ~= line
        or col ~= caret
        or doc:get_change_id() ~= change
        or workspace.language ~= db.language
        or workspace.libraries.databases[db.language] ~= db
        or system.get_time() > deadline
      then
        hints.waiting = nil
        return
      end
      retry = ready()
    until retry ~= nil
    hints.waiting = nil
    if retry then hints:complete(view, manual) end
  end)
  return true
end

---A first lookup can arrive between batches, including when entering an
---embedded language. Retry once after all library files are visible.
---@param hints slp.hints
---@param view core.docview
---@param db table
---@param manual? boolean
---@param line integer
---@param caret integer
---@param commands? boolean|table
local function await_library(hints, view, db, manual, line, caret, commands)
  local workspace = hints.workspace
  if
    not commands
    and (
      not workspace.scan
      or not db.interfaces[1]
      or workspace.scan.interfaces_ready
    )
  then
    return
  end
  return retry_completion(hints, view, db, manual, line, caret, function()
    if commands then
      if not commands.loading then
        return commands.tag or commands == workspace.commands
      end
    elseif not workspace.scan or workspace.scan.interfaces_ready then
      return next(db.index.readers) ~= nil and not hints.autocomplete.is_open()
    end
  end)
end

---Autocomplete has one row per insertion text. Keep both descriptions on
---that row and preserve lazy parameter reads for large completion lists.
---@param library table
---@param project table
---@param query slp.query
local function combine_completion(library, project, query)
  ---Combine library help with the matching project declaration on demand.
  local function description()
    return (library.desc or Index.description(library.tag, query))
      .. "\n\n---\n\n**Project declaration**\n\n"
      .. (project.desc or Index.description(project.tag, query))
  end
  if library.onhover or project.onhover then
    ---Build the library description when its row becomes active.
    ---@param selected table
    library.onhover = function(_, selected) selected.desc = description() end
  else
    library.desc = description()
  end
  library.rank = math.max(library.rank, project.rank)
  return library
end

---Build context-sensitive suggestions and handle acceptance at the original
---caret.
---@param view core.docview
---@param manual? boolean
function Hints:complete(view, manual)
  self.waiting = nil
  local ac = self.autocomplete
  if not ac then return end
  ac.map.slp = nil
  if not manual and not self.workspace.options.autocomplete then return end
  local partial, line, start, _, caret = ac.get_partial_symbol()
  local doc, index = self.workspace:context(view.doc, line, caret)
  local db = self.workspace.libraries:get(doc)
  local path = doc.abs_filename or doc.slp_source or doc
  local language = db and db.language or Languages.detect(doc)
  local rules = Languages.has_rules(language) and Languages.rules(language)
  local first, last, phrase, groups
  if
    rules
    and (rules.contexts or rules.word_range or rules.file_paths)
    and #doc.selections == 4
    and not doc:has_selection()
  then
    if rules.file_paths then
      first, last, phrase, groups = Paths.context(rules, doc, line, caret)
    end
    if not first then
      first, last, phrase, groups =
        Context.phrase(doc, line, caret, db and db.index)
    end
    if phrase then
      partial, start = doc.lines[line]:sub(first, caret - 1), first
    end
  end
  local property, values, signature, value_start, value_stop =
    value_context(db, rules, doc, line, caret, partial)
  local listing
  if groups and groups.paths and db then
    listing =
      Paths.request(self.workspace, doc.abs_filename, groups.paths, partial)
    if listing and listing.loading then
      retry_completion(self, view, db, manual, line, caret, function()
        if self.workspace.paths ~= listing then return false end
        if not listing.loading then return true end
      end)
      ac.close()
      self.empty_exclusive = true
      return
    end
  end
  if
    db
    and (groups and groups.library or property and not values and not phrase)
    and await_library(self, view, db, manual, line, caret)
  then
    -- A fallback word popup would mask the pending library result.
    ac.close()
    self.empty_exclusive = true
    return
  end
  if values and value_start and not phrase then
    first, last = value_start, value_stop
    partial, start = doc.lines[line]:sub(first, caret - 1), first
  end
  if
    signature
    and #signature.rows > 0
    and self.workspace.options.signature_help
  then
    self:display(view, line, caret, signature, "values")
  elseif self.mode == "values" and self.floating_visible then
    self:hide_floating()
  end
  local site
  if rules and not (phrase or values) then
    site = Interpolation.at(rules, doc, line, caret)
    if site == false and rules.doc_comments then
      site = DocComments.site(rules, language, doc, line, caret) or site
    end
    if site == nil and rules.construction then
      site = Construction.site(language, rules, doc, line, caret)
    end
    if rules.commands then
      local invocation, pending, waiting = Commands.site(
        rules.commands,
        index,
        doc,
        line,
        caret,
        db and db.index,
        false,
        self.workspace.commands,
        site
      )
      site = invocation or site
      local inventory = self.workspace.commands
      if
        site
        and site.command
        and inventory
        and inventory.loading
        and not next(inventory.names)
      then
        waiting = inventory
      end
      if db and waiting then
        await_library(self, view, db, manual, line, caret, waiting)
      end
      if
        pending
        and db
        and await_library(self, view, db, manual, line, caret)
      then
        ac.close()
        self.empty_exclusive = true
        return
      end
    end
    if not site and rules.completion_site then
      site = rules.completion_site(
        rules,
        index,
        doc,
        line,
        caret,
        db and db.index,
        site == false
      ) or site
    end
    if site == false then
      if ac.map_manually.slp then ac.close() end
      return
    end
    if site and site.partial then
      partial, start = site.partial, caret - #site.partial
    end
  end
  local text = doc.lines[line]
  local sigil = text:sub(start - 1, start - 1)
  local variable = start > 1 and Languages.is_sigil(language, sigil)
  -- A prefix on a member belongs to the access operator. Only a free
  -- variable uses the package's binding policy, including in expressions.
  if
    variable
    and rules
    and rules.sigil_bindings
    and (not site or site.expression)
    and not phrase
    and not values
    and not Languages.accessor(language, text, start - 2)
  then
    local binding = rules.sigil_bindings[sigil]
    if binding then
      site = setmetatable({ partial = partial }, { __index = binding })
    end
  end
  local short = not manual and #partial < config.plugins.autocomplete.min_len
  local keywords = not site
    and db
    and rules
    and rules.keyword_separator
    and (manual or rules.auto_keywords)
    and keyword_items(index, doc, db.index, rules, partial)
  if
    short
    and not site
    and not phrase
    and not keywords
    and not values
    and not variable
    and not (db and Languages.accessor(db.language, doc.lines[line], start - 1))
  then
    return
  end
  local header = phrase == "header"
  local exclusive = header or site and site.items ~= nil
  local query = exclusive and {}
    or Context.at(index, doc, line, start, db and db.index)
  query.automatic = not manual
  local receiver
  -- Binding lists and closed sets of choices use the lexical context
  -- without receiver lookup or fallback rows from word completion.
  if
    site and site.names
    or groups and (groups.exclusive or groups.paths)
    or signature and signature.exclusive
  then
    exclusive = true
  end
  if not phrase and not exclusive then
    receiver = Context.receiver(
      index,
      doc,
      line,
      start,
      db and db.index,
      query,
      site and site.qualifier
    )
    query.construction = site and site.construction
    query.context_only = rules and rules.context_only
  end
  query.receiver = receiver
  if query.invalid_access then
    if ac.map_manually.slp then ac.close() end
    return
  end
  local project_member = index:has_members(receiver, query)
  local library_member = db and db.index:has_members(receiver, query)
  if receiver then keywords = nil end
  local contextual = site
    or values
    or project_member
    or library_member
    or keywords
    or phrase
  if short and not contextual and not variable and not receiver then return end
  local items, has_locals = {}, false
  if site and site.items then
    items = site.items
  elseif site and (site.names or site.keys) then
    local file = Locals.current(index.files[path], doc)
    if site.keys then
      items = site.keys(file, query, partial)
    else
      items = Interpolation.bindings(site, file, query, partial)
    end
  elseif
    site
    and (site.members or Languages.accessor(
      language,
      doc.lines[line],
      start - 1
    ))
    and not (project_member or library_member)
  then
    -- Keep unrelated global candidates out of an unresolved member field.
    if ac.map_manually.slp then ac.close() end
    return
  elseif keywords then
    items = keywords
  elseif phrase then
    query.phrase, query.groups = phrase, groups
    if groups and groups.paths then
      if groups.project then
        for name, item in pairs(index:complete(partial, path, nil, query)) do
          if groups.project(item.tag) then items[name] = item end
        end
      end
      Paths.complete(items, partial, groups.paths, listing)
      if groups.paths.module_reference then
        PathIndex.complete_modules(
          items,
          index,
          path,
          line,
          partial,
          groups.paths,
          rules
        )
      end
    elseif groups and groups.choices then
      for name, help in pairs(groups.choices) do
        if name:sub(1, #partial):lower() == partial:lower() then
          items[name] = { tag = { kind = phrase }, desc = help }
        end
      end
    elseif groups and groups.library then
      if db then
        local lookup = Context.library_query(query)
        lookup.priority = groups.priority
        items = db.index:complete(partial, nil, nil, lookup)
      end
    elseif header then
      items = PathIndex.complete_headers(index, db, path, partial)
    else
      local constrained
      items, constrained = index:complete(partial, path, nil, query)
      if
        groups
        and groups.fallback
        and not next(items)
        and (not constrained or #groups == 0)
      then
        local catalog =
          self.workspace.libraries.databases[rules.context_library]
        items = groups.fallback(catalog, partial)
      end
    end
  elseif values then
    local help = signature
        and signature.help
        and "\n\n" .. Documentation.markdown(signature.help)
      or ""
    if values.examples then
      help = help
        .. "\n\n"
        .. Documentation.code(language, table.concat(values.examples, "\n"))
    end
    for i, value in ipairs(signature and signature.choices or values) do
      if value:sub(1, #partial):lower() == partial:lower() then
        local description = values.descriptions and values.descriptions[value]
        local detail = description
            and "\n\n" .. Documentation.markdown(description)
          or ""
        items[value] = {
          tag = { kind = "value" },
          desc = Documentation.code(
            language,
            signature and signature.format and signature.format(value)
              or property .. ": " .. value
          ) .. detail .. help,
          rank = 500 - i - (value:sub(1, 1) == "-" and 200 or 0),
        }
      end
    end
  else
    if not short or contextual then
      if project_member or not library_member then
        items = index:complete(partial, path, receiver, query)
      end
      if db and (library_member or not project_member) then
        for name, item in
          pairs(
            db.index:complete(
              partial,
              nil,
              receiver,
              Context.library_query(query)
            )
          )
        do
          local kind = item.tag.kind
          local project = items[name]
          if
            project
            and not project.inferred
            and not item.inferred
            and same_symbol(name, project.tag, item.tag, query)
          then
            items[name] = combine_completion(item, project, query)
          elseif
            not project
            or (project.inferred and not item.inferred)
            or (
              not receiver
              and (item.tag.library == "Built-ins" or item.tag.annotated)
              and (kind == "keyword" or kind == "literal")
              and project.tag.path ~= path
            )
          then
            items[name] = item
          end
        end
      end
    end
    -- The vocabulary can name a receiver before the worker publishes
    -- its members. Retry an empty result at the original caret only.
    if
      receiver
      and receiver ~= ""
      and db
      and not next(items)
      and await_library(self, view, db, manual, line, caret)
    then
      ac.close()
      self.empty_exclusive = true
      return
    end
    if not receiver and not query.construction then
      local extra = doc.slp_supplement
      if extra and not short then
        for name, item in
          pairs(extra:complete(partial, nil, nil, Context.library_query(query)))
        do
          if item.tag.interface and not items[name] then items[name] = item end
        end
      end
      local needle = partial:lower()
      for name, tag in pairs(query.visible) do
        if name:sub(1, #needle):lower() == needle then
          items[name] = {
            tag = tag,
            rank = 300 - math.min(80, line - tag.line),
            desc = Documentation.code(
              language,
              tag.declaration or Index.label(tag)
            ) .. "\n\nLine " .. tag.line,
          }
          has_locals = true
        end
      end
    end
  end
  if site and site.command then
    Commands.names(
      rules.commands,
      index,
      doc,
      line,
      partial,
      items,
      self.workspace.commands
    )
  end
  if rules and rules.commands then
    for _, item in pairs(items) do
      if Commands.applicable(rules.commands, item.tag) then
        item.display_kind = "command"
      end
      -- In a command substitution, prefer executable names and shell
      -- functions over similarly named variables, including nearby locals.
      if
        site
        and site.nested
        and (item.display_kind == "command" or item.tag.kind == "command")
      then
        item.rank = (item.rank or 100) + 300
      end
    end
  end
  -- Accepting a fully typed name should close the popup without an edit.
  -- If the caret is in the middle, advance over the remaining suffix.
  if site and site.members then Interpolation.filter(items, site.members) end
  if
    (first or site and site.partial)
    and #doc.selections == 4
    and not doc:has_selection()
  then
    local original = view.doc.lines[line]
    local stop = last
      or site and site.stop
      or original:find("[^%w_\128-\255]", caret)
      or caret
    for name, item in pairs(items) do
      ---Discard a selection if the source line changed while the menu was open.
      item.onselect = function()
        if core.active_view ~= view or view.doc.lines[line] ~= original then
          return false
        end
        local replacement, offset, again
        if groups and groups.insert then
          replacement, offset, again = groups.insert(name, item.tag)
        elseif query.construction then
          replacement = Construction.insert(name, item.tag, query)
        end
        replacement = replacement or name
        if original:sub(start, stop - 1) == replacement then
          view.doc:set_selection(line, stop)
        else
          view.doc:set_selection(line, start, line, stop)
          view.doc:text_input(replacement)
        end
        if offset then view.doc:set_selection(line, start + offset) end
        if again and db then
          -- Autocomplete closes the current popup after onselect returns.
          local row, col = view.doc:get_selection()
          retry_completion(
            self,
            view,
            db,
            manual,
            row,
            col,
            function() return true end
          )
        end
        return true
      end
    end
  elseif #doc.selections == 4 and not doc:has_selection() then
    local _, col = doc:get_selection()
    local word, stop = Context.completion_word(doc, line, col, start, items)
    if word then
      ---Apply the completion only to the original editor and text.
      items[word].onselect = function()
        if
          core.active_view ~= view
          or view.doc.lines[line]:sub(start, stop - 1) ~= word
        then
          return false
        end
        if stop > col then view.doc:set_selection(line, stop) end
        return true
      end
    end
  end
  for _, item in pairs(items) do
    item.data = {
      source = source_id,
      rank = item.rank or 100,
      partial = (
        first
        or query.construction
        or exclusive
        or site and site.command
      ) and partial,
      exclusive = exclusive,
    }
  end
  Icons.decorate(ac, items)
  local filename = (doc.filename or ""):gsub("(%W)", "%%%1")
  local source = { name = "slp", items = items, files = "^" .. filename .. "$" }
  if
    manual
    or site and (not site.command or site.nested or short or partial:find(
      "-",
      1,
      true
    ))
    or values
    or keywords
    or phrase
    or has_locals
    or query.operator
    or (contextual and partial == "")
  then
    if
      (site or values or keywords or phrase)
      and not manual
      and self.after_space
      and next(items)
    then
      self.after_space = source
    elseif next(items) then
      ac.complete(source)
    elseif exclusive then
      ac.close()
      self.empty_exclusive = true
    elseif
      (site or values or phrase or query.operator) and ac.map_manually.slp
    then
      ac.close()
    elseif manual and not site and not groups and not query.operator then
      command.perform("autocomplete:open")
    end
  elseif ac.map_manually.slp then
    ac.add(source, true)
  elseif next(items) then
    ac.add(source)
  end
end

---Check whether the inserted text can change the current argument hint.
---@param doc core.doc
---@param text string
local function signature_trigger(doc, text)
  local spec = Languages.rules_for(Languages.detect(doc)).construction
  return spec and spec.trigger and text:find(spec.trigger)
end

---Register the editor hooks for completion, signature help and hover.
---@param hints slp.hints
function Hints.install(hints)
  if config.plugins.autocomplete ~= false then
    hints.autocomplete = require "plugins.autocomplete"
    install_priority(hints.autocomplete)
    -- Autocomplete closes a manually opened popup at the end of a space
    -- event. Publish value choices after its RootView handler has returned.
    local root_input = RootView.on_text_input
    ---Route text input through the existing root handler before completion.
    ---@param text string
    ---@param ... unknown
    function RootView:on_text_input(text, ...)
      hints.empty_exclusive = nil
      hints.after_space = text:match("%s$") and true
      local result = root_input(self, text, ...)
      local source = hints.after_space
      hints.after_space = nil
      if type(source) == "table" then hints.autocomplete.complete(source) end
      if hints.empty_exclusive then hints.autocomplete.close() end
      return result
    end
  end
  local input = DocView.on_text_input
  ---React to edits in the target document and refresh signature help.
  ---@param text string
  function DocView:on_text_input(text)
    local result = input(self, text)
    if
      self:is(DocView)
      and self == core.active_view
      and not self.doc.binary
      and not self.doc.lsp_open
    then
      hints.pending = nil
      hints:complete(self, false)
      if
        hints.workspace.options.signature_help
        and (
          text:find("[%(%,%)]")
          or signature_trigger(self.doc, text)
          or (hints.floating_visible and hints.mode == "signature")
        )
      then
        hints:signature(self, true)
      end
    end
    return result
  end

  local moved = DocView.on_mouse_moved
  ---Track hover coordinates while forwarding the editor's mouse handler.
  ---@param x integer
  ---@param y integer
  ---@param ... unknown
  function DocView:on_mouse_moved(x, y, ...)
    -- Let the pointer travel from the symbol into a scrollable popup.
    if
      hints.hover_end
      and hints.scrollable
      and hints.floating_options.owner == self
    then
      local rect = hints.floating_options.anchor.target()
      if rect and y >= rect.y and y < rect.y + rect.h and x >= rect.x then
        local line = self:resolve_screen_position(x, y)
        local right = self:get_line_screen_position(line, hints.hover_end)
        if x <= right then return moved(self, x, y, ...) end
      end
    end
    if
      self:is(DocView)
      and core.active_view == self
      and hints.workspace.options.mouse_hover
      and not self.doc.lsp_open
      and not core.root_view.grab
    then
      hints.pending = { x = x, y = y, view = self, time = system.get_time() }
      core.request_update(0.5)
    end
    if hints.mode == "hover" then hints:hide_floating() end
    return moved(self, x, y, ...)
  end

  local left = DocView.on_mouse_left
  ---Cancel pending hover information when the pointer leaves the view.
  ---@param ... unknown
  function DocView:on_mouse_left(...)
    hints.pending = nil
    if hints.mode == "hover" and core.root_view.overlapping_view ~= hints then
      hints:hide_floating()
    end
    return left(self, ...)
  end

  local update = DocView.update
  ---Refresh pending hints after the editor updates the document view.
  ---@param ... unknown
  function DocView:update(...)
    local result = update(self, ...)
    local pending = hints.pending
    if
      pending
      and pending.view == self
      and system.get_time() - pending.time >= 0.5
    then
      hints.pending = nil
      if
        core.active_view == self
        and not hints.floating_visible
        and not core.root_view:get_floating_view_at(pending.x, pending.y)
        and not (hints.autocomplete and hints.autocomplete.is_open())
      then
        hints:info(self, pending)
      end
    end
    return result
  end
end

return Hints
