---A declaration file uses a small subset of the source grammar. Compile its
---single-line forms once. Scope follows indentation, so a body, initializer
---or reference graph is never needed to read a standard library.

local M = {}

local captures = {
  name = "([^%s%(]+)",
  args = "(%b())",
  generics = "(%b())",
  result = "(.+)",
  base = "(.+)",
  owner = "([%w_%.]+)",
  receiver = "(.-)",
  arguments = "(.-)",
  signature = "(.+)",
  module = "(.-)",
}

---Escape fixed text before incorporating it into a declaration matcher.
---@param text string
local function literal(text) return (text:gsub("(%W)", "%%%1")) end

---Compile a declaration template into a Lua pattern and an ordered capture
---list.
---@param form table
local function compile(form)
  local pattern, fields, start = "^", {}, 1
  for pos, field, after in form[2]:gmatch("()%$(%w+)()") do
    pattern = pattern .. literal(form[2]:sub(start, pos - 1))
    if field == "name" then
      fields[#fields + 1] = "column"
      pattern = pattern .. "()"
    end
    fields[#fields + 1] = field
    pattern = pattern .. assert(captures[field], field)
    start = after
  end
  pattern = pattern .. literal(form[2]:sub(start)) .. "$"
  ---@param line string
  return function(line)
    local values = { line:match(pattern) }
    if #values == 0 then return end
    local item =
      { kind = form[1], static = form.static, container = form[3] ~= nil }
    for n, key in ipairs(fields) do
      item[key] = values[n]
    end
    return item
  end
end

---Match an interface line and recover the fields named by its template.
---@param syntax table
---@param line string
local function parse(syntax, line)
  if not syntax.matchers then
    syntax.matchers = {}
    for i, form in ipairs(syntax.forms) do
      syntax.matchers[i] = compile(form)
    end
  end
  for _, match in ipairs(syntax.matchers) do
    local item = match(line)
    if item then return item end
  end
end

---Normalize whitespace around a captured declaration field.
---@param text string
local function clean(text) return text:match("^%s*(.-)%s*$") end

---Decode escapes in a documented interface value.
---@param text string
local function unescape(text)
  return (text:gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("&amp;", "&"))
end

---Join the preceding documentation lines according to the package's comment
---syntax.
---@param lines string[]
---@param syntax table
local function description(lines, syntax)
  if #lines == 0 then return end
  local text = clean(table.concat(lines, "\n"))
  if syntax.xml then
    text = clean(unescape(text:gsub("^<summary>", ""):gsub("</summary>$", "")))
  end
  if text ~= "" then return text end
end

---The worker and the navigation index must agree on the public import
---spelling even when a stub has a different extension from the source.
---@param syntax table
---@param path string
function M.file_requirement(syntax, path)
  local stem = path:match("([^/\\]+)%.[^%.]+$")
  local lookup = syntax.module_file and syntax.finish_file or syntax.requirement
  return lookup and lookup(stem), stem
end

---Source comments can precede the signature, or follow it as a docstring.
---@param syntax table
---@param path string
---@param lines string[]
---@param checkpoint? function
function M.scan(syntax, path, lines, checkpoint)
  local required, stem = M.file_requirement(syntax, path)
  local prefix, blocks = syntax.comment, syntax.blocks or {}
  local tags, stack, docs = {}, {}, {}
  local containers, relative = {}, {}
  local block, after, last, package
  if syntax.module_file then
    if required then
      package = stem:match("([^.]+)$")
      tags[1] = {
        name = package,
        kind = "module",
        container = package,
        line = 1,
        col = 1,
        extra = {
          requires = required,
        },
      }
      last = tags[1]
    end
  end
  ---Match this line against the declaration forms for the active scope.
  ---@param line string
  ---@param n integer
  ---@param indent string|integer
  local function declaration(line, n, indent)
    local item = parse(syntax, line)
    if not item then
      if type(syntax.ignore) == "table" then
        if syntax.ignore[line] then return end
      elseif syntax.ignore and line:match(syntax.ignore) then
        return
      end
      error(
        ("Unrecognized interface declaration on line %d: %s"):format(
          n,
          line:sub(1, 100)
        )
      )
    end
    if item.kind == "import" then
      required = {
        module = syntax.finish_import and syntax.finish_import(item.module)
          or item.module,
        statement = line,
      }
      return
    end
    while #stack > 0 and stack[#stack].indent >= indent do
      table.remove(stack)
    end
    local parent = stack[#stack]
    local scope = parent and parent.name or package
    if item.owner then
      scope = (package and package .. "." or "") .. item.owner
    end
    local qualified = scope and scope .. "." .. item.name or item.name
    local tag = {
      name = item.name,
      kind = item.kind,
      scope = scope,
      line = n,
      col = item.column + indent,
      container = item.container and qualified or nil,
      inherits = item.base,
      signature = item.generics and (item.generics .. item.args)
        or item.args
        or item.signature,
      typeref = item.result,
      documentation = description(docs, syntax),
      extra = { static = item.static, requires = required },
    }
    -- SDKs may use the same declaration for instance-only interfaces,
    -- abstract classes and types with a public runtime constructor.
    if syntax.explicit_constructors then
      if tag.kind == "class" then tag.extra.constructible = false end
      if tag.kind == "constructor" and parent then
        parent.tag.extra.constructible = true
        tag.typeref = tag.typeref or parent.name
      end
    end
    if syntax.finish then syntax.finish(tag, item, stem) end
    if tag.scope and not tag.scope_kind then
      if parent and tag.scope == parent.name then
        tag.scope_kind = parent.kind
      elseif tag.scope == package then
        tag.scope_kind = "module"
      end
    end
    if item.module or item.kind == "module" and tag.extra.requires then
      required = tag.extra.requires
    end
    if syntax.relative_owners then
      if tag.container then containers[tag.container] = true end
      if item.owner and parent then
        relative[tag] = parent.name .. "." .. item.owner
      end
    end
    if tag.container then
      if syntax.package and tag.kind == "module" then
        package = tag.container
      else
        stack[#stack + 1] =
          { name = tag.container, kind = tag.kind, indent = indent, tag = tag }
      end
    end
    tags[#tags + 1], last, docs = tag, tag, {}
  end

  for n, raw in ipairs(lines) do
    if n % 256 == 0 and checkpoint and not checkpoint() then
      error("cancelled")
    end
    local line = clean(raw)
    if not block then
      for _, spec in ipairs(blocks) do
        if line:sub(1, #spec[1]) == spec[1] then
          block, after = spec, spec.after
          break
        end
      end
      if
        not block
        and syntax.block
        and line:sub(1, #syntax.block[1]) == syntax.block[1]
      then
        block, after = syntax.block, syntax.after
      end
      if block then line = line:sub(#block[1] + 1) end
    end
    if block then
      local done = line:sub(-#block[2]) == block[2]
      if done then line = line:sub(1, -#block[2] - 1) end
      if block[3] then line = line:gsub("^%* ?", "") end
      docs[#docs + 1] = line
      if done then
        block = nil
        if after and last then
          if syntax.doc_result then
            last.typeref = docs[#docs - 1]
              and docs[#docs - 1]:match("^Returns: (.+)")
            if last.typeref then table.remove(docs, #docs - 1) end
          end
          last.documentation, docs = description(docs, syntax), {}
        end
      end
    elseif prefix and line:sub(1, #prefix) == prefix then
      docs[#docs + 1] = line:sub(#prefix + 1):gsub("^ ", "")
    elseif line ~= "" then
      declaration(line, n, #raw:match("^%s*"))
    end
  end
  assert(not block, "Unterminated interface documentation")
  -- An extension can precede the declaration of its receiver. Leave
  -- extensions of types declared in other modules on their original owner.
  for tag, owner in pairs(relative) do
    if containers[owner] then tag.extra.outline_scope = owner end
  end
  return tags, {}, {}, {}
end

return M
