---Render SDK declarations as native stubs or LuaDoc-style annotations.

local Writer = {}

---Spell one parameter with its type, default and optionality.
---@param p table
local function parameter(p)
  local default = p.default == "" and "..." or p.default
  local label = p.label or p.name .. ": " .. p.typeref
  return label .. (default and " = " .. default or "")
end

---Use the original signature when available or assemble one from parameters.
---@param item table
local function call_signature(item)
  if item.signature or not item.parameters then return item.signature end
  local labels = {}
  for i, p in ipairs(item.parameters) do
    labels[i] = parameter(p)
  end
  return "(" .. table.concat(labels, ", ") .. ")"
end

---SDKs can nest types and reuse the same member under different owners.
---Resolve the scope and import for each occurrence without changing the input.
---@param declarations table
function Writer.flatten(declarations)
  local entries = {}
  ---Propagate the containing name and import requirement into nested declarations.
  ---@param items table[]
  ---@param scope? string
  ---@param requirement? table
  local function visit(items, scope, requirement)
    for _, item in ipairs(items) do
      local requires = item.requires or requirement
      local container
      if item.members then
        container = scope and scope .. "." .. item.name or item.name
      end
      entries[#entries + 1] = {
        name = item.name,
        kind = item.kind,
        scope = scope,
        signature = call_signature(item),
        typeref = item.typeref,
        documentation = item.description,
        inherits = item.inherits,
        container = container,
        extra = {
          requires = requires,
          static = item.static,
          parameters = item.parameters,
          keywords = item.keywords,
        },
      }
      if item.members then visit(item.members, container, requires) end
    end
  end
  visit(declarations)
  return entries
end

---Write interface records as documentation annotation blocks.
---@param entries table
function Writer.annotations(entries)
  local lines = {}
  ---Emit a single annotation when the field has a value.
  ---@param key string
  ---@param value? string
  local function field(key, value)
    if value then lines[#lines + 1] = "---@" .. key .. " " .. value end
  end
  for _, tag in ipairs(entries) do
    local meta = tag.extra
    if tag.documentation then
      for text in (tag.documentation .. "\n"):gmatch("([^\n]*)\n") do
        lines[#lines + 1] = ("---" .. (text ~= "" and " " .. text or "")):gsub(
          "%s+$",
          ""
        )
      end
    end
    local signature = meta.parameters and #meta.parameters > 0 and ""
      or tag.signature
    field(tag.kind, tag.name .. (signature or ""))
    field("syntax", tag.declaration)
    field("scope", tag.scope)
    field("container", tag.container)
    field("extends", tag.inherits)
    if meta.static then lines[#lines + 1] = "---@static" end
    field("provider", meta.provider)
    if meta.requires then
      field("requires", meta.requires.module .. " " .. meta.requires.statement)
      for _, alt in ipairs(meta.requires.alternatives or {}) do
        field("alternative", alt)
      end
    end
    for _, p in ipairs(meta.parameters or {}) do
      field("param", parameter(p))
    end
    for _, p in ipairs(meta.keywords or {}) do
      field("kwarg", parameter(p))
    end
    field(tag.signature and "return" or "type", tag.typeref)
    for _, example in ipairs(meta.examples or {}) do
      field("example", example)
    end
    for _, value in ipairs(meta.values or {}) do
      field("value", value)
    end
    lines[#lines + 1] = ""
  end
  return table.concat(lines, "\n")
end

---Emit a summary using the target language's documentation delimiters.
---@param syntax table
---@param text string
---@param write function
local function documentation(syntax, text, write)
  if not text or text == "" then return end
  if syntax.xml then
    text = "<summary>\n"
      .. text:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
      .. "\n</summary>"
  end
  local leader = syntax.comment
  if syntax.block then
    write(syntax.block[1])
    leader = syntax.block[3] and " *" or ""
    text = text:gsub(
      syntax.block[2]:gsub("(%W)", "%%%1"),
      function()
        return syntax.block[2]:sub(1, 1) .. " " .. syntax.block[2]:sub(2)
      end
    )
  end
  for line in (text .. "\n"):gmatch("([^\n]*)\n") do
    write(leader .. (leader ~= "" and line ~= "" and " " or "") .. line)
  end
  if syntax.block then
    write((syntax.block[3] and " " or "") .. syntax.block[2])
  end
end

---Apply the declaration template for this symbol kind.
---@param syntax table
---@param tag table
local function render(syntax, tag)
  local values = {
    name = tag.name,
    result = tag.typeref,
    base = tag.inherits,
    args = tag.signature,
    signature = tag.signature,
    module = tag.extra.requires and tag.extra.requires.module,
    owner = tag.scope and tag.scope:match("([^.]+)$"),
  }
  local kind = tag.kind
  if kind == "function" or kind == "method" then
    local fallback = kind == "function" and "method" or "function"
    for _, form in ipairs(syntax.forms) do
      if form[1] == kind then
        fallback = kind
        break
      end
    end
    kind = fallback
  end
  for _, form in ipairs(syntax.forms) do
    if form[1] == kind and (not form.static == not tag.extra.static) then
      local missing
      local line = form[2]:gsub("%$(%w+)", function(key)
        if not values[key] or values[key] == "" then missing = true end
        return values[key]
      end)
      if not missing then return line, form[3] end
    end
  end
  error("No declaration for " .. tag.kind .. " " .. tag.name)
end

---Write declarations in owner order with matching scope delimiters.
---@param syntax table
---@param entries table
function Writer.source(syntax, entries)
  local lines, stack = {}, {}
  ---Indent a declaration at the current nesting depth.
  ---@param line string
  local function write(line)
    lines[#lines + 1] = (("  "):rep(#stack) .. line):gsub("%s+$", "")
  end
  ---Close the innermost container and restore the outer indentation.
  local function close()
    local top = table.remove(stack)
    if top.close ~= "" then write(top.close) end
  end
  local first = entries[1]
  if syntax.builtin and not first.extra.requires then write(syntax.builtin) end
  if syntax.module_file and first.kind == "module" then
    documentation(syntax, first.documentation, write)
    entries = { unpack(entries, 2) }
  elseif syntax.module_file and first.extra.requires then
    write(first.extra.requires.statement)
  end
  if syntax.header and first.extra.requires then
    write(first.extra.requires.statement)
    write("")
  end
  for _, tag in ipairs(entries) do
    while #stack > 0 and stack[#stack].name ~= tag.scope do
      close()
    end
    if
      #lines > 0
      and lines[#lines] ~= ""
      and (tag.documentation or syntax.after)
    then
      write("")
    end
    if not syntax.after then documentation(syntax, tag.documentation, write) end
    if syntax.module_file and tag.kind == "method" then
      tag.signature =
        tag.signature:gsub("^%(", "(self, "):gsub("^%(self, %)", "(self)")
    end
    local code, closing = render(syntax, tag)
    write(code)
    if syntax.after then
      if syntax.doc_result and tag.typeref then
        tag.documentation = (tag.documentation or "")
          .. "\nReturns: "
          .. tag.typeref
      end
      local indent = tag.kind == "property" and "" or "  "
      documentation(
        syntax,
        tag.documentation,
        function(s) write(indent .. s) end
      )
      if tag.kind ~= "property" and (not closing or not tag.documentation) then
        write("  ...")
      end
    end
    if
      closing
      and tag.container
      and not (syntax.package and tag.kind == "module")
    then
      stack[#stack + 1] = { name = tag.container, close = closing }
    end
  end
  while #stack > 0 do
    close()
  end
  return table.concat(lines, "\n") .. "\n"
end

---Group related declarations without conflating identically named types
---in separate packages. Owners always precede their members.
---@param syntax table
---@param entries table
function Writer.files(syntax, entries)
  local groups, files = {}, {}
  for _, tag in ipairs(entries) do
    local base = tag.scope and tag.scope:match("^[^.]+")
      or tag.container and tag.name
    local required = tag.extra.requires
    if syntax and syntax.file_by_import and required then
      base = syntax.file_by_import(required.module, base)
    elseif syntax and syntax.module_file and not required then
      base = "builtins"
    elseif syntax and syntax.requirement then
      base = required.module:gsub("%.h$", "")
    elseif not base and required then
      base = required.module:match("([^/]+)$")
    end
    local name = (base or "builtins"):gsub("[^%w_.%-]", "_")
    groups[name] = groups[name] or {}
    table.insert(groups[name], tag)
  end
  for group, items in pairs(groups) do
    local name = group
    if syntax then
      if syntax.filename then name = syntax.filename(name) end
      files[name .. "." .. syntax.extension] = Writer.source(syntax, items)
    else
      files[name .. ".api"] = Writer.annotations(items)
    end
  end
  return files
end
return Writer
