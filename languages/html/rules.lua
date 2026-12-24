---Project script, style and inline attribute regions and expose CSS selectors.

---Choose a guest language for a script type.
---@param kind string
local function script(kind)
  if
    kind == ""
    or kind == "module"
    or kind == "js"
    or kind == "javascript"
    or kind:match("^text/x?%-?javascript[%d%.]*$")
    or kind:match("^application/x?%-?javascript$")
    or kind:match("^%a+/ecmascript$")
  then
    return "JavaScript"
  end
  if kind == "ts" or kind == "typescript" or kind:match("^%a+/typescript$") then
    return "TypeScript"
  end
  if
    kind == "json"
    or kind == "importmap"
    or kind == "speculationrules"
    or kind:match("/json$")
    or kind:match("%+json$")
  then
    return "JSON"
  end
end

---Choose a guest language for a style type.
---@param kind string
local function style(kind)
  if kind == "" or kind == "css" or kind == "text/css" then return "CSS" end
  if kind == "scss" or kind == "sass" or kind == "text/scss" then
    return "Sass"
  end
end

local empty = {
  area = true,
  base = true,
  br = true,
  col = true,
  embed = true,
  hr = true,
  img = true,
  input = true,
  link = true,
  meta = true,
  param = true,
  source = true,
  track = true,
  wbr = true,
}

local stylesheets = { "CSS", "Sass" }
local markers = { class = ".", id = "#" }
local attribute_name = { hidden = true, fold = true }

---Check whether this attribute can participate in selector completion.
---@param name string
local function selectable(name)
  return name
    and #name <= 128
    and name:match("^[%a_%-\128-\255][%w_%-\128-\255]*$")
end

---Emit class and ID names at their original attribute positions.
---@param offer function
---@param attr string
---@param text string
---@param pos integer
---@param stop integer
local function selectors(offer, attr, text, pos, stop)
  local value = text:sub(pos, stop - 1)
  -- Use whole attribute tokens. Templates and punctuation that would need
  -- a CSS escape must not turn into a collection of unrelated selectors.
  if attr == "id" and value:find("%s") or value:find("[{}]") then return end
  for offset, name in value:gmatch("()(%S+)") do
    if
      #name <= 256
      and name:match("^[%a_%-\128-\255][%w_%-\128-\255]*$")
      and not name:match("^%-%d")
      and name ~= "-"
    then
      local first = pos + offset - 1
      offer(stylesheets, attr, first, first + #name, markers[attr])
    end
  end
end

---Record attribute values and project any embedded code inside them.
---@param state table
---@param lower string
---@param pos integer
---@param stop integer
---@param emit function
---@param offer function
local function attribute(state, lower, pos, stop, emit, offer)
  local name = state.attr
  -- Keep the whole literal for exact and substring tests. Never index
  -- partial template expressions, code, or fragments of multiline values.
  if
    selectable(name)
    and name ~= "style"
    and name ~= "srcdoc"
    and not name:match("^on%a+$")
    and not state.continued
    and stop > pos
    and stop - pos <= 256
    and not lower:sub(pos, stop - 1):find("[{}<>%c]")
  then
    offer(stylesheets, "attribute", pos, stop, nil, { detail_for = name })
  end
  if markers[name] then
    selectors(offer, name, lower, pos, stop)
  elseif name == "style" then
    -- A final semicolon is optional. Keep the declaration list separate
    -- from other attributes and stylesheets, even on the same line.
    state.region = state.region or { kind = "declarations" }
    emit(pos, stop, "CSS", state.region)
  elseif name:match("^on%a+$") then
    emit(pos, stop, "JavaScript")
  elseif name == "type" or name == "lang" then
    state[name] = ((state[name] or "") .. lower:sub(pos, stop - 1)):sub(1, 128)
  end
end

---An unrecognized data block stays opaque until the matching end tag.
---@param spec table
---@param text string
---@param previous? table
---@param emit function
---@param offer? function
---@param group function
local function scan(spec, text, previous, emit, _, _, _, offer, group)
  local state, pos = {}, 1
  for key, value in pairs(previous or {}) do
    state[key] = value
  end
  local lower = text:lower()
  while pos <= #text do
    if state.raw then
      local first, last = lower:find(state.raw, pos)
      if state.language then
        local a, b = pos, first or #text + 1
        if spec.cdata then
          a = text:match("^%s*<!%[CDATA%[()", pos) or a
          b = text:sub(1, b - 1):match("()%]%]>%s*$") or b
        end
        emit(a, math.max(a, b), state.language)
      end
      if not first then
        if
          previous
          and previous.raw == state.raw
          and previous.language == state.language
        then
          return previous
        end
        return state
      end
      if state.element then group(stylesheets, state.element) end
      pos, state = last + 1, {}
    elseif state.quote then
      local stop = text:find(state.quote, pos, true)
      attribute(state, lower, pos, stop or #text + 1, emit, offer)
      if not stop then
        state.continued = true
        return state
      end
      pos, state.quote, state.attr, state.continued = stop + 1, nil, nil, nil
      state.region = nil
    elseif state.tag then
      local char = text:sub(pos, pos)
      if char:find("%s") then
        pos = text:find("%S", pos) or #text + 1
      elseif char == ">" then
        local tag = state.tag
        local target = spec.elements[tag]
        local kind = (state.type or state.lang or "")
          :match("^%s*([^;]*)")
          :gsub("%s+$", "")
        state = {}
        if
          text:sub(pos - 1, pos - 1) == "/" or (not spec.cdata and empty[tag])
        then
          group(stylesheets, tag)
        elseif target then
          state.element = tag
          state.raw = "</" .. tag .. "%f[%s/>]"
          if type(target) == "function" then state.language = target(kind) end
        end
        pos = pos + 1
      elseif state.value then
        state.value = nil
        if char == "'" or char == '"' then
          state.quote, pos = char, pos + 1
        else
          local stop = text:find("[%s>]", pos) or #text + 1
          attribute(state, lower, pos, stop, emit, offer)
          state.region = nil
          state.attr, pos = nil, stop
        end
      elseif char == "=" and state.attr then
        state.value, pos = true, pos + 1
      else
        local name = lower:match("^[^%s=/>]+", pos)
        if selectable(name) then
          offer(stylesheets, "attribute", pos, pos + #name, nil, attribute_name)
        end
        state.attr, pos = name, pos + (name and #name or 1)
      end
    else
      local start = lower:find("<", pos, true)
      if not start then return end
      local name = lower:match("^<([%a][%w_:%-%.]*)", start)
      if name then
        group(stylesheets, name, "element", start + 1)
        state.tag, pos = name, start + 1 + #name
      elseif lower:sub(start, start + 1) == "</" then
        local closing = lower:match("^</([%a][%w_:%-%.]*)", start)
        if closing then group(stylesheets, closing) end
        pos = start + 2
      elseif text:sub(start, start + 3) == "<!--" then
        state.raw, pos = "%-%->", start + 4
      elseif text:sub(start, start + 8) == "<![CDATA[" then
        state.raw, pos = "%]%]>", start + 9
      else
        pos = start + 1
      end
    end
  end
  if next(state) then return state end
end

local embeddings = {
  scan = scan,
  elements = { script = script, style = style, title = true, textarea = true },
}

-- Template packages that emit HTML share its element rules.
return require("plugins.slp.scanners.language").build {
  name = "HTML",
  embeddings = embeddings,
  style = "markup",
  block = { "<!--", "-->" },
  markup = {
    fold = true,
    id = "id",
    attributes = { class = true },
    ---Choose an outline label from the element name and its attributes.
    ---@param name string
    ---@param attrs table
    label = function(name, attrs)
      local label = name
      if attrs.id then
        label = label
          .. (
            attrs.id:match("^[%w_%-]+$") and "#" .. attrs.id
            or '[id="' .. attrs.id .. '"]'
          )
      end
      -- Template expressions are not static class names.
      if attrs.class and not attrs.class:find("[^%w_%-%s]") then
        for class in attrs.class:gmatch("%S+") do
          label = label .. "." .. class
        end
      end
      if label ~= name then return label end
    end,
    empty = empty,
    raw = { script = true, style = true, title = true, textarea = true },
  },
}
