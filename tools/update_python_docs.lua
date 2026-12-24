---Fill missing docstrings from the matching CPython library reference.
---Neither the CPython checkout nor the generated stubs are executed.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local Definitions = require "plugins.slp.protocol.definitions"
local Languages = require "plugins.slp.protocol.languages"
local Interfaces = require "plugins.slp.libraries.interfaces"
local Scanner = require "plugins.slp.scanners.scanner"

---Read the first prose paragraph after a group of reference signatures.
---@param lines string[]
---@param start integer
---@param indent integer
local function summary(lines, start, indent)
  -- An RST directive can have several signatures, followed by an empty
  -- line and an indented paragraph. Don't include examples or directives.
  local first
  for i = start + 1, math.min(start + 10, #lines) do
    local line = lines[i]
    if line:match("^%s*$") then
      first = i + 1
      break
    end
    if #line:match("^%s*") <= indent then return end
  end
  if not first then return end
  local words = {}
  for i = first, math.min(first + 24, #lines) do
    local spaces, line = lines[i]:match("^(%s*)(.-)%s*$")
    if
      #spaces <= indent
      or line == ""
      or line:match("^%.%. ")
      or line:match("^:")
    then
      break
    end
    words[#words + 1] = line
  end
  local text = table
    .concat(words, " ")
    :gsub(":[%w:]+:`([^<>]-)%s*<[^>]+>`", "%1")
    :gsub(":[%w:]+:`~?([^`]+)`", "`%1`")
    :gsub("``", "`")
    :gsub("`([^<>]+)%s*<[^>]+>`_", "%1")
    :gsub("|[%w_%-]+|", "")
  if #text > 500 then text = text:sub(1, 500):match("^(.*%.)%s") or "" end
  if
    #text < 15
    or text:find('"""', 1, true)
    or text:find("\\", 1, true)
    or text:find(">>>", 1, true)
    or text:find("[:%s]$")
    or text:find("%.%.[%s]+[%w%-]+::")
    or text:find("^[%*%-] ")
  then
    return
  end
  return text
end

---Collect API documentation from one reference file.
---@param path string
---@param docs table
local function reference(path, docs)
  local lines = Scanner.lines(gen.read(path))
  local module, owner, depth
  for i, raw in ipairs(lines) do
    local indent, kind, name = raw:match("^(%s*)%.%. ([%w:]+)::%s*([%w_.]+)")
    if kind then
      kind = kind:gsub("^py:", "")
      if kind == "module" or kind == "currentmodule" then
        module, owner = name, nil
        docs[module] = docs[module]
          or lines[i + 1] and lines[i + 1]:match(":synopsis:%s*(.*%.)%s*$")
      elseif module then
        if owner and #indent <= depth then owner = nil end
        if name:sub(1, #module + 1) == module .. "." then
          name = name:sub(#module + 2)
        end
        if kind == "class" or kind == "exception" then
          owner, depth = name, #indent
        elseif
          kind == "method"
          or kind == "attribute"
          or kind == "classmethod"
          or kind == "staticmethod"
        then
          if not name:find(".", 1, true) then
            name = owner and owner .. "." .. name
          end
        elseif
          kind ~= "function"
          and kind ~= "coroutine"
          and kind ~= "data"
          and kind ~= "attribute"
        then
          name = nil
        end
        if name then
          local key = module .. "." .. name
          docs[key] = docs[key] or summary(lines, i, #indent)
        end
      end
    end
  end
end

---The reference uses instance names (such as loop.run_forever) while
---Typeshed declares the method on its class. Read the first paragraph of
---matching CPython class and function docstrings without importing modules.
---@param lib string
---@param module string
---@param docs table
local function implementation(lib, module, docs)
  local stem = lib .. module:gsub("%.", "/")
  local path = stem .. ".py"
  if not system.get_file_info(path) then path = stem .. "/__init__.py" end
  if not system.get_file_info(path) then return end
  local lines = Scanner.lines(gen.read(path))
  local class
  for n, line in ipairs(lines) do
    if line:match("^[%w_]") then class = nil end
    local owner = line:match("^class ([%w_]+)")
    local indent, fn =
      line:gsub("^(%s*)async def ", "%1def "):match("^(%s*)def ([%w_]+)")
    local name = owner or fn
    if owner then class = owner end
    if name and (owner or indent == "" or class and indent == "    ") then
      local key = module
        .. "."
        .. (fn and indent ~= "" and class .. "." or "")
        .. name
      for i = n + 1, math.min(n + 12, #lines) do
        local text = lines[i]:match('^%s*[ru]?"""(.*)')
        if text then
          local paragraph = {}
          for j = i, math.min(i + 10, #lines) do
            local part = j == i and text or lines[j]
            local chunk = (part:match('^(.-)"""') or part):match("^%s*(.-)%s*$")
            if chunk == "" and #paragraph > 0 then break end
            if chunk ~= "" then paragraph[#paragraph + 1] = chunk end
            if part:find('"""', 1, true) then break end
          end
          local help = table.concat(paragraph, " ")
          if
            #help > 10
            and #help <= 550
            and not help:find("\\", 1, true)
            and not help:match(">>>")
            and not help:match("[:%s]$")
            and not help:match("^TODO")
          then
            docs[key] = docs[key] or help
          end
          break
        end
        if lines[i - 1]:match(":%s*$") or lines[i]:match("^%S") then break end
      end
    end
  end
end

---Format a usage example for a module or class member.
---@param module string
---@param owner? string
---@param tag table
---@param line string
local function usage(module, owner, tag, line)
  local name = tag.name
  local path = module == "builtins" and "" or module .. "."
  local label = path .. (owner ~= "" and owner .. "." or "") .. name
  local result = tag.typeref or "Any"
  if tag.kind == "property" then
    if module == "ast" and owner ~= "" then
      local field = "On an `ast." .. owner .. "` node, `node." .. name .. "` "
      if result:find("^list%[") then
        return field
          .. "contains the ordered children of type `"
          .. result:sub(6, -2)
          .. "`. Iterate over them when visiting this node."
      end
      return field
        .. "has type `"
        .. result
        .. "`."
        .. (
          result:find("None")
            and " Check for `None` before visiting this optional field."
          or " Preserve this field when rewriting the node."
        )
    elseif module == "socket" and name:match("^SO_") then
      return "Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket."
        .. name
        .. ")`. Availability depends on the operating system."
    elseif module == "socket" and name:match("^IPV6_") then
      return "IPv6 protocol constant. Check `hasattr(socket, '"
        .. name
        .. "')` before using it on a platform without full IPv6 support."
    elseif module == "errno" and name:match("^E") then
      return "Compare `exc.errno` with `errno."
        .. name
        .. "` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message."
    elseif
      (module == "token" or module == "tokenize") and name:match("^[A-Z_]+$")
    then
      return "Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release."
    elseif module == "termios" then
      return "Terminal control constant. Check `hasattr(termios, '"
        .. name
        .. "')` before relying on this platform's terminal driver."
    elseif owner ~= "" then
      local example = "Read `value."
        .. name
        .. "` on a `"
        .. owner
        .. "` instance."
      if result:find("None", 1, true) then
        return example .. " Handle `None` before using the value."
      end
      if result:find("^ClassVar") then
        return "Class attribute. Access it on the class with `" .. label .. "`."
      end
      return example .. " The annotated type is `" .. result .. "`."
    elseif name:match("^[A-Z][A-Z_0-9]*$") then
      return "Reference `"
        .. label
        .. "` by name instead of assuming a particular numeric value. Check availability with `hasattr("
        .. module
        .. ", '"
        .. name
        .. "')` on other platforms."
    end
    return "Access `"
      .. label
      .. "` as a `"
      .. result
      .. "` value after importing `"
      .. module
      .. "`."
  end
  if tag.kind == "class" then
    local base = tag.inherits and " Base types: `" .. tag.inherits .. "`." or ""
    return "Use `"
      .. label
      .. "` in annotations or in `isinstance(value, "
      .. label
      .. ")` for runtime classes."
      .. base
  end
  local call = (owner == "" and path or "obj.") .. name
  local params = {}
  for arg in (tag.signature or ""):gmatch("[(,]%s*([%w_]+)%s*:") do
    params[#params + 1] = arg
  end
  local example = (line:match("^%s*async ") and "await " or "")
    .. call
    .. "("
    .. table.concat(params, ", ")
    .. ")"
  local help = "Call `"
    .. example
    .. "`"
    .. (owner ~= "" and " on a `" .. owner .. "` instance" or "")
    .. "."
  if result == "None" then return help .. " The operation returns no value." end
  if result:find("None") then
    return help .. " Check for `None` before using the result."
  end
  return help .. " The annotated result is `" .. result .. "`."
end

---Fill missing declaration summaries from matching reference entries.
---@param file string
---@param source string
---@param docs table
local function enrich(file, source, docs)
  local module = file:sub(1, -5)
  local short = module:match("[^.]+$")
  ---Parse the candidate interface using the same scanner as the indexer.
  ---@param text string
  local function scan(text)
    return Interfaces.scan("Python", file, Scanner.lines(text), nil, "bundled")
  end
  local tags = scan(source)
  local insert = {}
  local lines = Scanner.lines(source)
  local header
  for _, tag in ipairs(tags) do
    if tag.kind == "module" and not tag.documentation then
      local names = {}
      for _, item in ipairs(tags) do
        if item.scope == short and #names < 4 then
          names[#names + 1] = "`" .. item.name .. "`"
        end
      end
      header = docs[module]
        or (
          "Import `"
          .. module
          .. "` to access "
          .. table.concat(names, ", ")
          .. "."
        )
    end
    if not tag.documentation and tag.kind ~= "module" then
      local owner = tag.scope or ""
      if owner == short then
        owner = ""
      elseif owner:sub(1, #short + 1) == short .. "." then
        owner = owner:sub(#short + 2)
      end
      local key = module
        .. "."
        .. (owner == "" and "" or owner .. ".")
        .. tag.name
      local doc = docs[key]
      if not doc then
        local parent = module:match("^([^.]+)%.")
        if parent then doc = docs[parent .. key:sub(#module + 1)] end
        if
          not doc
          and module:match("^asyncio")
          and owner:match("EventLoop$")
        then
          doc = docs["asyncio.loop." .. tag.name]
        end
      end
      if not doc then
        doc = usage(module, owner, tag, lines[tag.line])
          :gsub('"""', '" " "')
          :gsub("\\", "\\\\")
      end
      if doc then
        insert[tag.line] = { doc = doc, property = tag.kind == "property" }
      end
    end
  end
  if not next(insert) and not header then return end
  local result, count = {}, 0
  if header then result[1] = '"""' .. header .. '"""' end
  for line in source:gmatch("([^\n]*)\n") do
    count = count + 1
    result[#result + 1] = line
    local item = insert[count]
    if item then
      local indent = line:match("^%s*") .. (item.property and "" or "  ")
      result[#result + 1] = indent .. '"""' .. item.doc .. '"""'
    end
  end
  local output = table.concat(result, "\n") .. "\n"
  local verified = scan(output)
  assert(#verified == #tags, file)
  for i, tag in ipairs(tags) do
    if insert[tag.line] and tag.kind ~= "module" then
      assert(
        verified[i].documentation == insert[tag.line].doc,
        file .. " " .. tag.name
      )
    end
  end
  return output
end

gen.main(function(args)
  local ref = assert(args[1], "Pass a CPython source checkout")
    .. "/Doc/library/"
  Languages.configure(assert(Definitions.load()))
  local docs = {}
  local files = assert(system.list_dir(ref))
  table.sort(files)
  for _, name in ipairs(files) do
    if name:match("%.rst$") then reference(ref .. name, docs) end
  end
  assert(docs["ast.FunctionDef"], "Incomplete CPython reference")
  local root = gen.languages .. "/python/libraries/stdlib/"
  -- Reuse the exact upstream descriptions of re-exports such as
  -- asyncio.tasks.sleep and compression.gzip.open.
  local updates = {}
  local filenames = system.list_dir(root)
  table.sort(filenames)
  for _, file in ipairs(filenames) do
    if file:match("%.pyi$") then
      local module = file:sub(1, -5)
      local short = module:match("[^.]+$")
      implementation(args[1] .. "/Lib/", module, docs)
      local tags = Interfaces.scan(
        "Python",
        file,
        Scanner.lines(gen.read(root .. file)),
        nil,
        "bundled"
      )
      for _, tag in ipairs(tags) do
        local key = (tag.scope and tag.scope .. "." or "") .. tag.name
        if
          tag.documentation
          and not tag.documentation:find("[\r\n]")
          and not tag.documentation:find('"""', 1, true)
        then
          if module == short or key:sub(1, #short + 1) == short .. "." then
            docs[key] = docs[key] or tag.documentation
          end
        end
      end
    end
  end
  for _, name in ipairs(filenames) do
    if name:match("%.pyi$") then
      updates[name] = enrich(name, gen.read(root .. name), docs)
    end
  end
  for name, text in pairs(updates) do
    gen.write(root .. name, text)
  end
  print("Python modules updated", #gen.keys(updates))
end)
