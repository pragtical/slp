---Read public Python stub declarations without importing modules or running
---version tests. Keep overloads from all branches of a conditional.

local tokenizer = require "tokenizer"

local opening = { ["("] = true, ["["] = true, ["{"] = true }
local syntax = {
  name = "Typeshed",
  patterns = {
    { pattern = "#.*", type = "comment" },
    { pattern = { '"""', '"""', "\\" }, type = "doc" },
    { pattern = { "'''", "'''", "\\" }, type = "doc" },
    { pattern = { '"', '"', "\\" }, type = "quoted" },
    { pattern = { "'", "'", "\\" }, type = "quoted" },
  },
  symbols = {},
}

---Protect literals while joining multiline headers and separating arguments.
---Commas, brackets and comment delimiters inside a string are data.
---@param text string
---@param visit function
local function headers(text, visit)
  local state, parts, strings, indent, depth = nil, {}, {}, 0, 0
  ---Restore quoted text after splitting the surrounding expression.
  ---@param s string
  local function restore(s)
    return (
      s:gsub("\1(%d+)\2", function(index) return strings[tonumber(index)] end)
    )
  end
  for line in (text .. "\n"):gmatch("([^\n]*)\n") do
    local tokens, after, resume
    repeat
      tokens, after, resume =
        tokenizer.tokenize(syntax, line .. "\n", state, resume)
    until not resume
    state = after
    local pieces = {}
    for i = 1, #tokens, 2 do
      local kind, value = tokens[i], tokens[i + 1]
      if kind == "quoted" then
        value = value:gsub("^%s+", "")
        if value:sub(1, 1) == '"' and not value:find("'", 1, true) then
          value = "'" .. value:sub(2, -2) .. "'"
        end
        strings[#strings + 1] = value
        pieces[#pieces + 1] = "\1" .. #strings .. "\2"
      elseif kind ~= "doc" and kind ~= "comment" then
        pieces[#pieces + 1] = value
      end
    end
    local code = table.concat(pieces):match("^%s*(.-)%s*$")
    if code ~= "" then
      if #parts == 0 then indent = #line:match("^%s*") end
      parts[#parts + 1] = code
      for delimiter in code:gmatch("[][(){}]") do
        depth = depth + (opening[delimiter] and 1 or -1)
      end
      if depth <= 0 then
        local header = table
          .concat(parts, " ")
          :gsub("%s+", " ")
          :gsub("([(%[]) ", "%1")
          :gsub(",? ([%)%]])", "%1")
          :gsub(" *= *", "=")
          :gsub(
            "=0[oO]([0-7]+)%f[^%w_]",
            function(n) return "=" .. tonumber(n, 8) end
          )
        visit(indent, header, restore)
        parts, strings, depth = {}, {}, 0
      end
    end
  end
end

---Split only at the outer level, skipping nested generics and calls.
---@param text string
local function arguments(text)
  local parts, first, depth = {}, 1, 0
  for pos, char in text:gmatch("()([][(){},])") do
    if char == "," then
      if depth == 0 then
        parts[#parts + 1], first = text:sub(first, pos - 1), pos + 1
      end
    else
      depth = depth + (opening[char] and 1 or -1)
    end
  end
  parts[#parts + 1] = text:sub(first)
  for i, part in ipairs(parts) do
    parts[i] = part:match("^%s*(.-)%s*$")
  end
  if parts[#parts] == "" then table.remove(parts) end
  return parts
end

---Parse a typed module or class attribute and restore its original spelling.
---@param header string
---@param restore function
local function attribute(header, restore)
  local name, hint = header:match("^([%a][%w_]*):%s*(.+)$")
  local value = header:match("^[%a][%w_]*[^=]*=(.+)$")
  if not name and value then name = header:match("^([%a][%w_]*)=") end
  if not name then return end
  if hint then hint = hint:match("^([^=]+)") end
  if value then value = restore(value) end
  if hint == "TypeAlias" then hint = value end
  if hint == "Final" or not hint then
    if value and value:match("^[+-]?%d+$") then
      hint = "int"
    elseif value and value:match("^['\"]") then
      hint = "str"
    elseif value and (value == "False" or value == "True") then
      hint = "bool"
    elseif value and value:match("^[%a_][%w_%.]*$") then
      hint = value
    else
      hint = "Any"
    end
  end
  hint = restore(hint):gsub("^Final%[(.*)%]$", "%1")
  local item = { name = name, kind = "property", typeref = hint }
  if value and value ~= "..." and #value < 140 and not value:find("`") then
    item.description = "Declared as `" .. name .. " = " .. value .. "`."
    if name:match("^[A-Z_0-9]+$") then
      item.description = item.description
        .. " Use the symbolic name because values can differ between platforms or releases."
    end
  end
  return item
end

---@param text string
---@param resolve? function
return function(text, resolve)
  local records, imports, exports = {}, {}, {}
  local private, bases_from = {}, {}
  ---Attach a declaration to its class or to the module.
  ---@param owner? table
  ---@param item table
  local function add(owner, item)
    local target = owner and owner.members or records
    target[#target + 1] = item
    if not owner then exports[item.name] = true end
  end
  local stack, property = {}, false
  headers(text, function(indent, header, restore)
    while #stack > 0 and indent <= stack[#stack].indent do
      table.remove(stack)
    end
    if header:sub(1, 1) == "@" then
      if header == "@property" then property = true end
      return
    end
    local is_property = property
    property = false
    local owner = stack[#stack]
    if not owner and resolve then
      local mod, list = header:match("^from ([%w_%.]+) import (.+)$")
      if mod then
        for _, part in ipairs(arguments(list:gsub("^%((.*)%)$", "%1"))) do
          local name, alias = part:match("^(%a[%w_]*) as ([%w_]+)$")
          if part:match("^_[%a][%w_]*$") then bases_from[part] = mod end
          if part == "*" or name and name == alias then
            imports[#imports + 1] = { mod, name or "*" }
          end
        end
        return
      end
    end
    local class = header:match("^class ([%w_]+)")
    local async = header:match("^async def ")
    local fn, args, tail = header
      :gsub("^async ", "")
      :gsub("^(def [%w_]+)%b[]", "%1")
      :match("^def ([%w_]+)%s*(%b())(.*)")
    if not class and not fn then
      if not owner or owner.members then
        local item = attribute(header, restore)
        if item then add(owner, item) end
      end
      return
    end
    local block = { indent = indent }
    stack[#stack + 1] = block
    if fn and fn:sub(1, 1) == "_" or (owner and not owner.members) then
      return
    end
    if class then
      local bases = {}
      for _, name in ipairs(arguments(header:match("%((.*)%)%s*:") or "")) do
        if name:match("^[%a_][%w_]*$") then bases[#bases + 1] = name end
      end
      block.members, block.seen, block.name = {}, {}, class
      if class:sub(1, 1) == "_" then
        private[class] = block.members
        return
      end
      add(owner, {
        name = class,
        kind = "class",
        members = block.members,
        inherits = table.concat(bases, ", "),
      })
      return
    end
    local params = arguments(args:sub(2, -2))
    local first = params[1] and params[1]:match("^[%w_]+")
    if owner and (first == "self" or first == "cls") then
      table.remove(params, 1)
      if params[1] == "/" then table.remove(params, 1) end
    end
    for i, param in ipairs(params) do
      -- Long union annotations often wrap across lines in parentheses.
      local prefix, annotation = param:match("^([%w_]+: )(%b())$")
      if annotation and annotation:find(" | ", 1, true) then
        local inner = annotation:sub(2, -2)
        if #arguments(inner) == 1 then params[i] = prefix .. inner end
      end
    end
    local result = restore(tail:match("^%s*%->%s*(.-)%s*:") or "")
    if result == "" then result = "Any" end
    if result == "Self" then result = owner and owner.name or fn end
    local signature = restore(table.concat(params, ", "))
    -- Widget configuration overloads have many keyword-only arguments.
    if signature:ulen() > 4096 then return end
    local kind = is_property and "property" or owner and "method" or "function"
    local item = { name = fn, kind = kind, typeref = result }
    if async then
      item.kind = "coroutine"
      if owner then
        signature = "self" .. (signature ~= "" and ", " .. signature or "")
      end
    end
    if is_property then
      item._order = { "name", "typeref", "kind" }
    else
      item.signature = "(" .. signature .. ")"
    end
    if owner then
      local key = table.concat({ fn, kind, item.signature or "", result }, "\0")
      if owner.seen[key] then return end
      owner.seen[key] = true
    end
    add(owner, item)
  end)
  -- Some public wrappers inherit a private implementation class. Copy
  -- its public API without exposing the private name as a completion.
  for _, item in ipairs(records) do
    if item.inherits then
      local bases, names = {}, {}
      for _, field in ipairs(item.members) do
        names[field.name] = true
      end
      for base in item.inherits:gmatch("[%w_]+") do
        local impl = private
        if bases_from[base] then impl = select(2, resolve(bases_from[base])) end
        if impl and impl[base] then
          for _, field in ipairs(impl[base]) do
            if not names[field.name] then
              item.members[#item.members + 1] = field
            end
          end
        else
          bases[#bases + 1] = base
        end
      end
      item.inherits = table.concat(bases, ", ")
    end
  end
  -- Expand only explicit exports. Keep the overloads from the same source
  -- together and never import the host module to resolve a re-export.
  for _, import in ipairs(imports) do
    local mod, name = import[1], import[2]
    local seen = {}
    if not exports[name] then
      for _, item in ipairs(resolve(mod)) do
        if (name == "*" or name == item.name) and not exports[item.name] then
          records[#records + 1] = item
          seen[item.name] = true
        end
      end
      if name ~= "*" and not seen[name] then
        add(nil, {
          name = name,
          kind = "property",
          typeref = mod .. "." .. name,
          description = "Re-exported from `"
            .. mod
            .. "`. Import `"
            .. name
            .. "` from this public module.",
        })
      end
      for key in pairs(seen) do
        exports[key] = true
      end
    end
  end
  return records, private
end
