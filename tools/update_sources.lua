---Extract declarations from a checked-out standard library. The source
---packages are input data, never modules to execute or build.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local scanner = require "plugins.slp.scanners.scanner"
local Interfaces = require "plugins.slp.libraries.interfaces"
local Languages = require "plugins.slp.protocol.languages"
local Definitions = require "plugins.slp.protocol.definitions"
local Documentation = require "plugins.slp.protocol.documentation"
local json = require "core.json"
local sources = {}

---Trim the source fragment at both ends.
---@param s string
local function clean(s) return (s or ""):match("^%s*(.-)%s*$") end

---Normalize spacing after extracting source text.
---@param s string
local function compact(s) return (clean(s):gsub("%s+", " ")) end

---Read a source file with normalized line endings.
---@param path string
local function read(path) return (gen.read(path):gsub("\r\n", "\n")) end

---Visit matching source files in a stable order.
---@param path string
---@param pattern string
---@param visit function
local function walk(path, pattern, visit)
  local files = assert(system.list_dir(path))
  table.sort(files)
  for _, name in ipairs(files) do
    local file = path .. "/" .. name
    local info = assert(system.get_file_info(file))
    if not info.symlink then
      if info.type == "dir" then
        walk(file, pattern, visit)
      elseif name:match(pattern) then
        visit(file, read(file), name)
      end
    end
  end
end

---Convert source documentation markup into a readable summary.
---@param raw string
local function text(raw)
  return (
    compact(raw:gsub("<[^>]+>", ""))
      :gsub("&lt;", "<")
      :gsub("&gt;", ">")
      :gsub("&quot;", '"')
      :gsub("&apos;", "'")
      :gsub("&amp;", "&")
  )
end

---Append a declaration with an indented documentation block.
---@param lines string[]
---@param signature? string
---@param doc string
---@param indent? string
---@param leader? string
local function append(lines, signature, doc, indent, leader)
  indent, leader = indent or "", leader or "///"
  if doc and doc ~= "" then
    if #lines > 0 and not lines[#lines]:match("{$") then
      lines[#lines + 1] = ""
    end
    for line in (clean(doc) .. "\n"):gmatch("(.-)\n") do
      lines[#lines + 1] = (indent .. leader .. " " .. line):gsub("%s+$", "")
    end
  end
  lines[#lines + 1] = indent .. signature
end

---Preserve maintained prose only when the entire declaration matches.
---@param key string
---@param file string
local function previous_comments(key, file)
  local path = gen.languages .. "/" .. key .. "/libraries/stdlib/" .. file
  local docs, current = {}, {}
  if not system.get_file_info(path) then return docs end
  for line in read(path):gmatch("[^\n]+") do
    local prose = line:match("^%s*/// ?(.*)")
    if prose then
      current[#current + 1] = prose
    else
      if #current > 0 then docs[clean(line)] = table.concat(current, "\n") end
      current = {}
    end
  end
  return docs
end

---Convert the AngelScript SDK reference into add-on interfaces.
---@param root string
---@param emit function
function sources.angelscript(root, emit)
  local docs = root .. "/docs/manual/"
  local types = {
    array = "Resizable sequence. Use `array<int> values` and append with `values.insertLast(42)`.",
    string = "Text stored by the host string add-on. The default implementation uses byte offsets.",
    dictionary = "Store values by string key. Check `get` before using the output value.",
    ref = "Hold a reference to an object of any registered type. Use `cast<T>` to recover a typed handle and check it for null.",
    weakref = "Observe an object without extending its lifetime. Check the result of `get()` before accessing it.",
    datetime = "A calendar date and time. Check the return value of `setDate` before using user input.",
    file = "A file stream. Check `open` for a negative result and close the file when finished.",
    filesystem = "Inspect directories and manage files relative to a current path.",
    socket = "A network socket. Check connection status and close it when done.",
  }
  local headers = read(docs .. "doc_script_stdlib.html")
  for file, name in
    headers:gmatch('href="(doc_[%w_]+%.html)">([^<]+)</a>%s*</li>')
  do
    local source = read(docs .. file)
    local stem = types[name] and name or file:match("stdlib_(%w+).html")
    if stem then
      local lines, globals = {}, {}
      local maintained = previous_comments("angelscript", stem .. ".as")
      if types[name] then
        append(
          lines,
          "class " .. name .. " {",
          maintained["class " .. name .. " {"]
            or types[name]
              .. " Available when the host registers this SDK add-on."
        )
      end
      local member = types[name] ~= nil
      local docs = {}
      for line in (source .. "\n"):gmatch("([^\n]*)\n") do
        if line:match("^Functions</h") then member = false end
        local label = line:match("<b>(.-)</b>")
        if label then
          local signature =
            text(label):gsub(" const$", ""):gsub(" @([%a_])", "@ %1")
          local kind, property =
            signature:match("^(%w+) get_(%w+)%(%).* property$")
          if kind then signature = kind .. " " .. property end
          if signature:find("^[%w_<>@]+ [%w_]+%b()$") or kind then
            docs[#docs + 1] = { signature = signature .. ";", member = member }
          else
            docs[#docs + 1] = {}
          end
        elseif line:find("^<p>") and #docs > 0 and docs[#docs].signature then
          local doc = docs[#docs]
          local para = text(line)
          if #para > 0 and #para < 600 and not para:find("Generated by") then
            doc.help = (doc.help and doc.help .. "\n" or "") .. para
          end
        elseif line:find("^<h") then
          docs[#docs + 1] = {}
        end
      end
      -- A paragraph can follow a whole group of prototypes. Work back
      -- only to the start of that group. Do not borrow the next API's docs.
      local shared
      for i = #docs, 1, -1 do
        local doc = docs[i]
        if not doc.signature then
          shared = nil
        elseif doc.help then
          shared = doc.help
        else
          doc.help = shared
        end
      end
      for _, doc in ipairs(docs) do
        if doc.signature then
          local help = maintained[doc.signature] or doc.help
          assert(
            help and help ~= "",
            stem .. ": missing documentation for " .. doc.signature
          )
          append(
            doc.member and lines or globals,
            doc.signature,
            help,
            doc.member and "  " or ""
          )
        end
      end
      if types[name] then lines[#lines + 1] = "}" end
      if stem == "dictionary" then
        append(
          lines,
          "class dictionaryValue {\n}",
          "An entry accessed with the index operator. Convert it to the expected value type before use."
        )
      end
      if stem == "weakref" then
        append(
          lines,
          "class const_weakref {\n  /// Acquire a read-only handle to the target. Check for `null` because a weak reference\n  /// does not keep the object alive.\n  const T@ get();\n}",
          "Read-only weak handle. Check the result of `get()` for null."
        )
      end
      if #globals > 0 then
        if #lines > 0 then lines[#lines + 1] = "" end
        lines[#lines + 1] = table.concat(globals, "\n")
      end
      if #lines > 0 then emit(stem .. ".as", lines) end
    end
  end
  local page = read(docs .. "doc_license.html")
  local license = assert(page:match("<p>Copyright (.-)</ol>"))
  license = license
    :gsub("<li>", "\n")
    :gsub("</p>", "\n")
    :gsub("<[^>]*>", "")
    :gsub("&copy;", "©")
    :gsub("&ouml;", "ö")
  return "Adapted from the AngelScript SDK manual. These declaration files are modified excerpts.\nhttps://www.angelcode.com/angelscript/sdk/docs/manual/doc_script_stdlib.html\n\nCopyright "
    .. clean(license)
end

---Choose a compact paragraph from a longer comment.
---@param s string
local function paragraph(s)
  local body = clean(s)
  return compact(body:match("^(.-)\n%s*\n") or body)
end

---Collect documented Elm module exports.
---@param root string
---@param emit function
function sources.elm(root, emit)
  local metadata = json.decode(read(root .. "/elm.json"))
  for _, modules in pairs(metadata["exposed-modules"]) do
    for _, name in ipairs(modules) do
      local content = read(root .. "/src/" .. name:gsub("%.", "/") .. ".elm")
      local intro = paragraph(content:match("{%-%|(.-)%-}"))
      local exposed = {}
      local header = assert(content:match("exposing%s*(%b())"))
      for key in header:gmatch("[%a_][%w_]*") do
        exposed[key] = true
      end
      local lines =
        { "{-| " .. intro .. " -}", "module " .. name .. " exposing (..)" }
      for doc, key, signature in
        content:gmatch("{%-%|(.-)%-}%s*([%a_][%w_]*)%s*:%s*([^\n]+)")
      do
        local doc = clean(doc:match(".*{%-%|(.*)$") or doc)
        if doc == "" then
          local count = key:match("^map(%d)$")
          local combine = {
            Maybe = "Return Nothing if any input is absent.",
            Result = "Propagate the first error when any input fails.",
            List = "Combine corresponding elements up to the length of the shortest input.",
            Task = "Run the tasks in sequence and stop at the first failure.",
          }
          local operators = { lt = "<", gt = ">", le = "<=", ge = ">=" }
          if count and combine[name] then
            doc = "Apply a function to "
              .. count
              .. " inputs. "
              .. combine[name]
          elseif operators[key] then
            doc = "Compare two values using the `"
              .. operators[key]
              .. "` operator."
          end
        end
        if exposed[key] then
          lines[#lines + 1] = "\n  {-| " .. clean(doc) .. " -}"
          lines[#lines + 1] = "  " .. key .. " : " .. signature
        end
      end
      emit(name .. ".elm", lines)
    end
  end
  return read(root .. "/LICENSE")
end

---Extract public Nim declarations and their summaries.
---@param root string
---@param emit function
function sources.nim(root, emit)
  local entries = {}
  ---Filter internal modules before collecting public declarations.
  ---@param path string
  ---@param source string
  ---@param file string
  local function module(path, source, file)
    if
      path:find("/private/")
      or path:find("/includes/")
      or path:find("/deprecated/")
    then
      return
    end
    local name = file:sub(1, -5)
    local lines = entries[name] or {}
    if name ~= "system" and not entries[name] then
      lines[1] = "import std/" .. name
      local intro = {}
      for line in source:gmatch("[^\n]+") do
        local prose = line:match("^##%s*(.*)")
        if prose == "[" then
          intro = { paragraph(source:match("##%[(.-)%]##") or "") }
          break
        elseif prose and prose:find("^%.%. ") then
          break
        elseif prose and prose ~= "" then
          intro[#intro + 1] = prose
        elseif #intro > 0 or not line:match("^#") then
          break
        end
      end
      local summary = table.concat(intro, " ")
      if name == "strutils" then
        summary =
          "Search, split, join and transform strings. Import `std/strutils` for helpers such as `splitLines` and `strip`."
      elseif name == "math" then
        summary =
          "Mathematical operations and constants. Trigonometric functions take angles in radians."
      end
      if #summary > 420 then summary = summary:match("^(.-%.) ") or "" end
      append(lines, "module " .. name, summary, "", "##")
    end
    local start = #lines
    local indent = name == "system" and "" or "  "
    for kind, key, tail, after in
      source:gmatch("\n(%a+)%s+([%a_][%w_]*)%*([^\n]*)\n()")
    do
      if
        kind == "proc"
        or kind == "func"
        or kind == "iterator"
        or kind == "template"
        or kind == "macro"
      then
        local args, rest = tail:gsub("^%b[]", ""):match("^%s*(%b())(.*)")
        if args then
          local result = clean(rest:match("^%s*:%s*([^={]+)") or "")
          local docs = {}
          while true do
            local line, nextpos =
              source:match("^%s*##[ \t]?([^\n]*)\n()", after)
            if not line or #line == 0 then break end
            after = nextpos
            docs[#docs + 1] = clean(line)
            if #docs == 6 then break end
          end
          append(
            lines,
            kind
              .. " "
              .. key
              .. "*"
              .. args
              .. (result ~= "" and ": " .. result or ""),
            table.concat(docs, " "),
            indent,
            "##"
          )
        end
      end
    end
    if #lines > start then entries[name] = lines end
  end
  for _, directory in ipairs { "pure", "std", "core" } do
    walk(root .. "/lib/" .. directory, "%.nim$", module)
  end
  module("", read(root .. "/lib/system.nim"), "system.nim")
  for name, lines in pairs(entries) do
    emit(name .. ".nim", lines)
  end
  return read(root .. "/copying.txt")
end

-- Only use the first paragraph in the popup. Longer examples and exhaustive
-- argument lists remain in the original language reference.
-- Additional help for module classes without a description in the XML.
local godot_help = {
  FBXState = "Holds the intermediate scene data used by an FBX import.",
  GLTFSkin = "Maps glTF skin joints to bones and inverse bind transforms during scene conversion.",
  GLTFSkeleton = "Tracks joints and bone attachments during glTF conversion.",
  GLTFDocumentExtensionConvertImporterMesh = "Convert importer meshes to meshes suitable for a runtime scene.",
  GLTFAnimation = "Animation data held in a glTF document during import or export.",
  OggPacketSequencePlayback = "Read packets from an Ogg sequence using an independent playback cursor.",
  WebRTCPeerConnectionExtension = "Implement a WebRTC peer connection backend by overriding its virtual callbacks.",
  WebRTCDataChannelExtension = "Implement packet I/O and connection state for a custom WebRTC data channel.",
  WebRTCDataChannel = "Exchange packets over a WebRTC peer connection. Wait for the channel to open before sending.",
  ["OpenXRStructureBase._get_header"] = "Return the OpenXR structure header for use in a structure chain.",
  ["OpenXRSpatialEntityTracker.spatial_tracking_state_changed"] = "Emitted when this entity's tracking state changes.",
  ["OpenXRAction.OPENXR_ACTION_POSE"] = "Select a pose action to track position and orientation.",
  ["VisualShaderNodeRemap.op_type"] = "Select the scalar or vector type used for the remap operation.",
  ["GLTFAnimation.loop"] = "Enable repeated playback of the animation.",
  ["GLTFState.buffers"] = "Raw binary buffers referenced by buffer views in this document.",
  ["GLTFState.create_animations"] = "Enable animation creation when converting this document to a scene.",
  ["GLTFState.major_version"] = "Major version from the glTF asset version.",
  ["GLTFState.minor_version"] = "Minor version from the glTF asset version.",
  ["GLTFState.use_named_skin_binds"] = "Bind skin joints by name instead of numeric bone index.",
  ["GLTFSkin.godot_skin"] = "Godot skin corresponding to the glTF joint bindings.",
  ["GLTFSkin.joints"] = "Node indices used as joints after skeleton processing.",
  ["GLTFSkin.joints_original"] = "Original joint order from the glTF skin before skeleton processing.",
  ["GLTFSkin.non_joints"] = "Non-joint nodes included when building the skeleton hierarchy.",
  ["GLTFSkin.roots"] = "Root node indices of the joint hierarchy.",
  ["GLTFSkeleton.roots"] = "Root node indices of the skeleton.",
  ["GLTFSkeleton.joints"] = "Node indices used as joints in the skeleton.",
  ["GLTFSkin.skeleton"] = "Skeleton index in the current glTF state.",
  ["GLTFSkin.skin_root"] = "Node index of the skeleton root specified by the skin.",
}

---Read GDScript API entries from the engine's reference files.
---@param root string
---@param emit function
function sources.gdscript(root, emit)
  ---Read a named XML attribute.
  ---@param s string
  ---@param key string
  local function attr(s, key) return s:match("%s" .. key .. '="([^"]+)"') end
  ---Keep the first line of normalized documentation.
  ---@param content string
  local function summary(content)
    local s = clean(content):match("^[^\n]+") or ""
    return text(s)
      :gsub("%[code%](.-)%[/code%]", "`%1`")
      :gsub("%[/?[ibu]%]", "")
      :gsub("%[%w+ ([%w_%.]+)%]", "`%1`")
      :gsub("%[([%w_]+)%]", "`%1`")
  end
  -- Virtual extension hooks often have empty descriptions. Look up the
  -- corresponding operation on the base class in this same SDK snapshot.
  local inherited = {}
  ---Look up a member description in the base class documentation.
  ---@param base? string
  ---@param id? string
  local function base_description(base, id)
    if not base or not id then return end
    if not inherited[base] then
      local file = root .. "/doc/classes/" .. base .. ".xml"
      local docs = {}
      if not system.get_file_info(file) then
        for _, module in ipairs(assert(system.list_dir(root .. "/modules"))) do
          local path = root
            .. "/modules/"
            .. module
            .. "/doc_classes/"
            .. base
            .. ".xml"
          if system.get_file_info(path) then
            file = path
            break
          end
        end
      end
      if system.get_file_info(file) then
        local xml = read(file)
        for name, body in
          xml:gmatch('<method name="([^"]+)"[^>]*>(.-)</method>')
        do
          docs[name] = summary(body:match("<description>(.-)</description>"))
        end
      end
      inherited[base] = docs
    end
    return inherited[base][id]
  end
  ---Read a class and its members from a documentation file.
  ---@param path string
  ---@param xml string
  local function parse(path, xml)
    local header = xml:match("<class ([^>]+)>")
    if not header or header:find('api_type="editor"') then return end
    local name = attr(" " .. header, "name")
    local base = attr(header, "inherits")
    local global = name:sub(1, 1) == "@"
    local lines = {}
    local indent = global and "" or "  "
    if not global then
      append(
        lines,
        "class " .. name .. (base and " extends " .. base or "") .. ":",
        godot_help[name]
          or summary(xml:match("<brief_description>(.-)</brief_description>")),
        "",
        "##"
      )
    end
    ---Extract parameters from a method's XML body.
    ---@param body string
    local function parameters(body)
      local args = {}
      for param in body:gmatch("<param ([^>]+)/>") do
        local default = attr(param, "default")
        args[#args + 1] = attr(param, "name")
          .. ": "
          .. attr(param, "type")
          .. (default and " = " .. text(default) or "")
      end
      return args
    end
    for attrs, body in xml:gmatch("<method ([^>]+)>(.-)</method>") do
      local id = attr(" " .. attrs, "name")
      local result = body:match('<return type="([^"]+)"') or "void"
      local args = parameters(body)
      if attrs:find("vararg") then args[#args + 1] = "..." end
      local prefix = not global and attrs:find("static") and "static " or ""
      local sig = prefix
        .. "func "
        .. id
        .. "("
        .. table.concat(args, ", ")
        .. ") -> "
        .. result
        .. ": pass"
      local doc = summary(body:match("<description>(.-)</description>"))
      if doc == "" and attrs:find("virtual") then
        local operation = id:match("^_(.+)")
        local help = base_description(base, operation)
        if help and help ~= "" then
          local action = attrs:find("required")
              and "Required implementation of "
            or "Override for "
          doc = action .. "`" .. base .. "." .. operation .. "()`. " .. help
        end
      end
      if doc == "" and path:find("/modules/", 1, true) then
        local operation, subject = id:match("^(%a+)_(.+)$")
        doc = godot_help[name .. "." .. id]
        if not doc and (operation == "get" or operation == "set") then
          local action = operation == "get" and "Read" or "Set"
          doc = action
            .. " the "
            .. subject:gsub("_", " ")
            .. " for this `"
            .. name
            .. "`."
        end
        if not doc and attrs:find("virtual") then
          doc = "Implement `" .. id .. "` in a custom `" .. name .. "` backend."
        end
      end
      append(lines, sig, doc, indent, "##")
    end
    for id, body in xml:gmatch('<signal name="([^"]+)"[^>]*>(.-)</signal>') do
      local signature = "signal "
        .. id
        .. "("
        .. table.concat(parameters(body), ", ")
        .. ")"
      local doc = godot_help[name .. "." .. id]
        or summary(body:match("<description>(.-)</description>"))
      append(lines, signature, doc, indent, "##")
    end
    -- Expand empty overrides first so they cannot consume the next property.
    local members = xml:gsub("(<member [^>]-)/>", "%1></member>")
    for attrs, body in members:gmatch("<member ([^>]+)>(.-)</member>") do
      local id = attr(" " .. attrs, "name")
      local kind = attr(" " .. attrs, "type")
      local doc = summary(body)
      local inherited_from = attr(attrs, "overrides")
      if doc == "" and inherited_from then
        doc = "Overrides `"
          .. inherited_from
          .. "."
          .. id
          .. "` on `"
          .. name
          .. "`."
        local default = attr(attrs, "default")
        if default then
          doc = doc .. " Defaults to `" .. text(default) .. "`."
        end
      end
      if doc == "" then doc = godot_help[name .. "." .. id] end
      append(lines, "var " .. id .. ": " .. kind, doc, indent, "##")
    end
    for id, value, doc in
      xml:gmatch(
        '<constant name="([^"]+)" value="([^"]+)"[^>]*>(.-)</constant>'
      )
    do
      append(
        lines,
        "const " .. id .. " = " .. value,
        godot_help[name .. "." .. id] or summary(doc),
        indent,
        "##"
      )
    end
    -- Godot defines both @GDScript (globals) and GDScript (the resource).
    emit(name .. ".gd", lines)
  end
  walk(root .. "/doc/classes", "%.xml$", parse)
  for _, module in ipairs(assert(system.list_dir(root .. "/modules"))) do
    local dir = root .. "/modules/" .. module .. "/doc_classes"
    local info = system.get_file_info(dir)
    if info and info.type == "dir" then walk(dir, "%.xml$", parse) end
  end
  return "Adapted from Godot Engine class reference XML, https://github.com/godotengine/godot/tree/master/doc/classes\n\n"
    .. read(root .. "/LICENSE.txt")
end

---Collect Elixir module introductions and public declarations.
---@param root string
---@param emit function
function sources.elixir(root, emit)
  local modules, introductions = {}, {}
  ---Collect declarations from one source file.
  ---@param source string
  local function parse(_, source)
    local scope, doc, module_doc, block
    for line in source:gmatch("[^\n]*\n") do
      local code = clean(line)
      local name = line:match("^defmodule ([%w_.]+) do")
      if name then scope = name end
      if scope then
        if block then
          if code == '"""' then
            local prose = paragraph(table.concat(block, "\n"))
            if module_doc then
              introductions[scope] = prose
            else
              doc = prose
            end
            block = nil
          else
            block[#block + 1] = code
          end
        elseif
          code:match('^@doc .-"""$') or code:match('^@moduledoc .-"""$')
        then
          block, module_doc = {}, code:find("^@moduledoc")
        elseif code == "@doc false" then
          doc = nil
        elseif code:find('^@doc "') then
          doc = code:match('^@doc "(.-)"')
        elseif doc and code:find("^@doc since:") then
          local version = code:match('since:%s*"([%d.]+)"')
          if version then
            doc = doc .. " Available since Elixir " .. version .. "."
          end
        elseif code:find("^@spec ") then
          local key, args, result =
            code:match("^@spec ([%w_!?]+)(%b())%s*::%s*(.+)")
          if
            key
            and not result:match("[|,]$")
            and not result:find('"""', 1, true)
          then
            local module = modules[scope] or {}
            modules[scope] = module
            module[code] = doc or ""
          end
        elseif code:find("^def") then
          doc = nil
        end
      end
    end
  end
  walk(root .. "/lib/elixir/lib", "%.ex$", parse)
  for name, module in pairs(modules) do
    local lines = { "defmodule " .. name .. " do" }
    local intro = introductions[name]
    if intro and intro ~= "" and not intro:find('"""', 1, true) then
      lines[#lines + 1] = '  @moduledoc """\n  ' .. intro .. '\n  """'
    end
    for _, sig in ipairs(gen.keys(module)) do
      local doc = module[sig]
      if doc ~= "" and not doc:find('"""', 1, true) then
        lines[#lines + 1] = '\n  @doc """\n  ' .. doc .. '\n  """'
      end
      lines[#lines + 1] = "  " .. sig
    end
    lines[#lines + 1] = "end"
    emit(name .. ".ex", lines)
  end
  return "Adapted Elixir library specifications and doc comments. Copyright 2012-present The Elixir Team.\nhttps://github.com/elixir-lang/elixir\n\n"
    .. read(root .. "/LICENSE")
end

---Build Wren types and methods from the supplied runtime sources.
---@param root string
---@param emit function
function sources.wren(root, emit)
  local types = {
    System = { clock = "Num", print = "Null", write = "Null" },
    List = {
      filled = "List",
      new = "List",
      add = "Object",
      clear = "Null",
      count = "Num",
      indexOf = "Num",
      insert = "Object",
      removeAt = "Object",
      sort = "Null",
    },
    String = {
      count = "Num",
      contains = "Bool",
      startsWith = "Bool",
      endsWith = "Bool",
      indexOf = "Num",
      split = "List",
      trim = "String",
      trimStart = "String",
      trimEnd = "String",
      replace = "String",
      fromCodePoint = "String",
      fromByte = "String",
    },
    Map = {
      new = "Map",
      count = "Num",
      containsKey = "Bool",
      keys = "Sequence",
      values = "Sequence",
    },
    Sequence = {
      all = "Bool",
      any = "Bool",
      count = "Num",
      isEmpty = "Bool",
      contains = "Bool",
      join = "String",
      map = "Sequence",
      where = "Sequence",
      skip = "Sequence",
      take = "Sequence",
      toList = "List",
    },
    Fiber = { current = "Fiber", new = "Fiber", isDone = "Bool" },
  }
  walk(root .. "/doc/site/modules/core", "%.markdown$", function(_, source)
    local name = source:match("%^title ([%w_]+) Class")
    if not name then return end
    local base = source:match("Extends %[(%w+)%]")
    local lines = {}
    local intro = source:gsub("^%^[^\n]+\n", ""):gsub("^%s*Extends [^\n]+", "")
    intro = paragraph(intro)
      :gsub("%[([^%]]*)%]%b()", "%1")
      :gsub("%[([^%]]*)%]%b[]", "%1")
    local descriptions = {
      Class = "Inspect a class object through its name and supertype. Use value.type to obtain the class of an instance.",
      Object = "Common superclass of Wren objects. Use type to inspect the class of a value and toString to obtain a display string.",
      Num = "Double-precision number. Use Num.fromString(text) to parse input and handle null if conversion fails.",
      Null = "Type of the unique null value. Test for null before calling a method on an optional result.",
      List = "Mutable sequence with zero-based indices. Use add(item) to append and removeAt(index) to remove by position.",
      Map = "Associate keys with values. Use containsKey(key) to distinguish a missing key from a stored null.",
      Fiber = "Suspend and resume a computation. Use Fiber.new with a function and call the resulting fiber to start execution.",
      Fn = "Callable value that can capture its enclosing variables. Pass arguments through the call method.",
    }
    append(
      lines,
      "class " .. name .. (base and " is " .. base or "") .. " {",
      descriptions[name] or intro,
      "",
      "//"
    )
    local sections = source:gsub("\n### ", "\1")
    for label, body in sections:gmatch("\1([^\n]+)\n([^\1]*)") do
      local doc = paragraph(body):gsub("%[([^%]]*)%]%b()", "%1")
      local names = label:find("operator") and "" or label
      for prefix, method, pos in
        names:gmatch("([%w_%.]*)%*%*([%a_][%w_]*)%*%*()")
      do
        local params = label:match("^%b()", pos) or ""
        local static = prefix:find("%.") and "static " or ""
        local result = types[name] and types[name][method]
        local description = doc
        if name == "List" and method == "sort" then
          description = params == "()"
              and "Sort this list in place using the natural ordering of its elements."
            or "Sort this list in place. The comparator receives two elements and returns true when the first should come before the second."
        end
        if result then description = description .. "\n@return " .. result end
        append(
          lines,
          static .. method .. params .. " {}",
          description,
          "  ",
          "//"
        )
      end
    end
    lines[#lines + 1] = "}"
    emit(name .. ".wren", lines)
  end)
  return read(root .. "/LICENSE")
end

---Combine Haxe declarations with their descriptions.
---@param root string
---@param emit function
function sources.haxe(root, emit)
  local summaries = {
    HttpJs = "Browser implementation of HTTP requests. Prefer haxe.Http for code shared across targets.",
    MapKeyValueIterator = "Iterate over map entries as key and value pairs. Keep the underlying map unchanged during traversal.",
    Bytes = "A fixed-size binary buffer. Allocate with Bytes.alloc or encode text with Bytes.ofString, then access bytes by zero-based index.",
    BytesBuffer = "Append bytes from several sources, then call getBytes once to take the accumulated data.",
    BytesInput = "Read a byte buffer through the Input API. A position and length can restrict reads to a subrange.",
    BytesOutput = "Write values using the Output API and retrieve the serialized bytes with getBytes.",
    Sys = "Access the host process, environment, arguments and standard streams on system targets.",
    GenericStack = "Last-in, first-out collection. Use add to push a value and pop to remove the most recent one.",
    Math = "Floating-point functions and constants. Trigonometric functions use angles in radians.",
    Utf8 = "Legacy UTF-8 encoding helpers. Prefer the Unicode-aware APIs available on your target for new code.",
    Array = "Growable collection with zero-based indices. Use push to append and pop to remove the final item.",
    EventLoop = "Schedule callbacks and timers for execution on an event loop. Cancel unused events to allow the loop to finish.",
    PositionTools = "Build and inspect source positions in macros, for example when reporting an error at a particular expression.",
    Parser = "Parse XML text into a document tree. Malformed markup can raise an exception.",
    HashMapKeyValueIterator = "Traverse a hash map as key and value pairs. Iteration order depends on the map implementation.",
    SysTools = "Quote command arguments for a target shell. Choose the quoting function for the platform running the command.",
  }
  local header = read(root .. "/std/String.hx"):match("^/%*(.-)%*/")
  ---Derive the Haxe module from the source filename.
  ---@param path? string
  ---@param source string
  ---@param file string
  local function parse(path, source, file)
    local name = file:match("^(%w+)%.hx$")
    if not name or not source:match("class " .. name .. "%f[%W]") then
      return
    end
    local package = ("\n" .. source):match("\npackage ([%w_.]+);")
    local prefix = package and package .. "." or ""
    local lines = {}
    if package then lines[1] = "import " .. package .. "." .. name .. ";" end
    local classdoc = summaries[name]
    for doc, head in source:gmatch("/%*%*(.-)%*/%s*([^\n]+)") do
      if head:match("class " .. name .. "%f[%W]") then
        local intro = paragraph(clean(doc):gsub("%*$", ""))
        if intro ~= "" then classdoc = classdoc or intro end
        break
      end
    end
    if classdoc then lines[#lines + 1] = "/** " .. classdoc .. " */" end
    lines[#lines + 1] = "class " .. name .. " {"
    local external = source:find("extern class " .. name, 1, true)
    local seen = {}
    for doc, head in source:gmatch("/%*%*(.-)%*/%s*([^\n]+)") do
      local method, args, result =
        head:match("function%s+([%w_]+)%s*(%b())%s*:%s*([^;{]+)")
      local property, typename =
        head:gsub("%b()", ""):match("var%s+([%w_]+)%s*:%s*([^;=]+)")
      if
        (external or head:find("public"))
        and not head:find("private")
        and (method or property)
      then
        local static = head:find("static") and "static " or ""
        local sig = static
          .. (
            method and "function " .. method .. args .. ": " .. clean(result)
            or "var " .. property .. ": " .. clean(typename)
          )
        if not seen[sig] then
          local help = paragraph(clean(doc):gsub("%*$", ""))
          if help ~= "" then lines[#lines + 1] = "\n  /** " .. help .. " */" end
          lines[#lines + 1] = "  " .. sig
          seen[sig] = true
        end
      end
    end
    lines[#lines + 1] = "}"
    if next(seen) then emit(prefix .. name .. ".hx", lines) end
  end
  for _, file in ipairs(system.list_dir(root .. "/std")) do
    if file:find("%.hx$") then
      parse(nil, read(root .. "/std/" .. file), file)
    end
  end
  walk(root .. "/std/haxe", "%.hx$", parse)
  return "Declaration summaries derived from the Haxe standard library.\n\n"
    .. header
end

---Group public Odin declarations by package.
---@param root string
---@param emit function
function sources.odin(root, emit)
  local modules = {}
  local core = root .. "/core/"
  walk(core:sub(1, -2), "%.odin$", function(path, source, file)
    local pkg = path:sub(#core + 1):match("^(.+)/[^/]+$")
    if
      not pkg
      or pkg:find("example")
      or pkg:find("/_")
      or file:find("example")
      or file:find("_test")
      or file:find("_js%.")
      or pkg:find("testdata")
      or pkg:find("internal")
    then
      return
    end
    local name = ("\n" .. source .. "\n"):match(
      "\npackage[ \t]+([%w_]+)[ \t]*[\r\n]"
    )
    if not name or name == "main" then return end
    local m = modules[pkg] or { name = name, entries = {} }
    modules[pkg] = m
    local instructions = {}
    if pkg == "rexcode/ir/spirv" then
      for key, body in
        source:gmatch("\n([%w_]+) :: proc%(%s*b: %^Builder([^}]+)\n}")
      do
        local opcode = body:match("append_elem%(&b%.ops, inst_(Op[%w_]+)%(")
        if opcode then
          local help = "Append the SPIR-V instruction `"
            .. opcode
            .. "` to builder `b`."
          if
            body:find("r := alloc_id(b)", 1, true)
            and body:find("return r", 1, true)
          then
            help = help
              .. " Returns the new result ID for use as an operand in subsequent instructions."
          end
          instructions[key] = help
        end
      end
    end
    local private, comments, block = false, {}, false
    for line in (source .. "\n"):gmatch("([^\n]*)\n") do
      if block or line:find("^/%*") then
        local content = block and line or line:sub(3)
        block = not content:find("%*/")
        comments[#comments + 1] =
          clean(content:gsub("%*/.*", ""):gsub("^%s*%*%s?", ""))
      elseif line:find("^//") then
        comments[#comments + 1] = clean(line:sub(3))
      elseif line:find("^@") then
        private = private or line:find("private") or line:find("deprecated")
      else
        if file == "doc.odin" and line:find("^package%s") then
          local prose = table.concat(comments, "\n"):gsub("^%s*#+[^\n]*\n", "")
          m.documentation = paragraph(prose)
        end
        local key, rest = line:match("^([%a][%w_]*)%s*::%s*proc%s*(.+)")
        if key and not private then
          local args, result =
            rest:gsub('^"[^"]+"%s*', ""):match("^(%b())(.*)$")
          if args then
            result = clean(result:match("^%s*%->%s*([^#{/]*)"))
            local sig = key
              .. " :: proc"
              .. args
              .. (result ~= "" and " -> " .. result or "")
            local doc = paragraph(table.concat(comments, "\n"))
            if not Documentation.has_summary(doc) then
              doc = instructions[key] or ""
            end
            if not m.entries[sig] or #m.entries[sig] < #doc then
              m.entries[sig] = doc
            end
          end
        end
        private, comments = false, {}
      end
    end
  end)
  for path, m in pairs(modules) do
    if next(m.entries) then
      local lines = { 'import "core:' .. path .. '"', "" }
      append(lines, "package " .. m.name, m.documentation, "", "//")
      for _, sig in ipairs(gen.keys(m.entries)) do
        append(lines, sig, m.entries[sig], "  ", "//")
      end
      emit(path:gsub("/", ".") .. ".odin", lines)
    end
  end
  local notices = {
    "Adapted declarations from the Odin core library.",
    read(root .. "/LICENSE"),
  }
  walk(
    core,
    "^LICENSE",
    function(file, source)
      notices[#notices + 1] = file:sub(#core + 1) .. "\n" .. source
    end
  )
  return table.concat(notices, "\n\n")
end

local process_docs = {
  spawnProcess = "Start a child process and return its PID. Use `wait` to obtain the exit status. Supply a list for a program with arguments.",
  spawnShell = "Start a shell command asynchronously and return its PID. Pass only trusted shell text. Use `wait` to collect the result.",
  pipeProcess = "Run a program with redirected streams. Read the requested output pipes before waiting for the child to finish.",
  pipeShell = "Start a trusted shell command with redirected streams. Use the result's PID and streams to communicate with the child.",
  execute = "Run a program synchronously. Inspect the returned `status` and captured `output`. Pass an argument list to keep arguments separate.",
  executeShell = "Run trusted shell text and collect the exit status and output. Use `execute` for a program with a separate argument list.",
}

---Extract D standard library declarations by module.
---@param root string
---@param emit function
function sources.d(root, emit)
  local modules = {}
  local licenses = {
    "Adapted declarations and Ddoc summaries from Phobos, https://github.com/dlang/phobos",
    read(root .. "/LICENSE_1_0.txt"),
  }
  walk(root .. "/std", "%.d$", function(path, source)
    local mod = source:match("\nmodule (std%.[%w_.]+);")
    if not mod or path:find("/internal/") then return end
    local lines = modules[mod] or { "import " .. mod .. ";" }
    local docs, block, last_name, last_doc = {}, false
    for line in (source .. "\n"):gmatch("([^\n]*)\n") do
      if line:find("^/%*%*") or line:find("^/%+%+") then
        block = true
        docs = {}
      end
      if block or line:find("^///") then
        local body = line
          :gsub("^/[%*%+/]+", "")
          :gsub("[%*%+]+/.*", "")
          :gsub("^%s*[%*%+]%s*", "")
        docs[#docs + 1] = clean(body)
        if line:find("[%*%+]/") then block = false end
      elseif not line:find("^pragma%s*%(") then
        local result, name, args, tail =
          line:match("^([%w_%.%[%]%*]+)%s+([%a_][%w_]*)%s*(%b())(.*)")
        if
          name
          and name ~= "main"
          and result ~= "template"
          and result ~= "enum"
          and result ~= "private"
          and result ~= "return"
          and result ~= "else"
          and result ~= "static"
          and result ~= "version"
          and not tail:find("^%s*;")
        then
          local second = tail:match("^(%b())")
          local sig = result .. " " .. name .. args .. (second or "") .. ";"
          local doc = paragraph(table.concat(docs, "\n"))
            :gsub("%$%(HTTP[S]? [^,]+,%s*([^%)]+)%)", "%1")
            :gsub("%$%(%w+ ([^%(%)]+)%)", "`%1`")
          if doc:lower() == "ditto" then
            doc = name == last_name and last_doc or ""
          end
          doc = doc
            :gsub("%$%(PI%)", "π")
            :gsub("%$%(NAN%)", "`NaN`")
            :gsub("%$%(INFIN%)", "∞")
          if #doc > 600 or doc:find("$(", 1, true) then
            local first = doc:match("^(.-%.) ")
            doc = first and not first:find("$(", 1, true) and first or ""
          end
          last_name, last_doc = name, doc
          append(lines, sig, doc)
        end
        if line ~= "" then docs = {} end
      end
    end
    -- The process overloads use multiline parameter lists. Keep nested
    -- qualifiers such as const(char[]) intact while joining the lines.
    if mod == "std.process" then
      for result, name, args in source:gmatch("\n(%w+) (%w+)(%b())") do
        if process_docs[name] and args:find("\n", 1, true) then
          local signature = result .. " " .. name .. compact(args) .. ";"
          append(lines, signature, process_docs[name])
        end
      end
    end
    if #lines > 1 then
      modules[mod] = lines
      local copyright = source:match("[Cc]opyright:?%s*([^\n]+)")
      if copyright then
        licenses[#licenses + 1] = mod .. ": Copyright " .. clean(copyright)
      end
    end
  end)
  for name, lines in pairs(modules) do
    emit(name .. ".d", lines)
  end
  return table.concat(licenses, "\n")
end

---Read Clojure definitions from its library sources.
---@param root string
---@param emit function
function sources.clojure(root, emit)
  local dir = root .. "/src/clj/clojure/"
  local notices, modules = {}, {}
  walk(dir:sub(1, -2), "%.clj$", function(path, source)
    local stem = path:sub(#dir + 1, -5):gsub("/", "."):gsub("_", "-")
    if
      not source:find("Rich Hickey", 1, true)
      or not source:find("Eclipse Public License", 1, true)
    then
      return
    end
    stem = source:match("%(in%-ns%s+'clojure%.([%w%.%-]+)%)") or stem
    if stem:find("^core%-") or stem:match("%.impl$") then return end
    local core = stem == "core"
    local lines = modules[stem]
      or (core and {} or { "(ns clojure." .. stem .. ")" })
    modules[stem] = lines
    if not core and not lines[1]:match("^;;") then
      local intro = source:match('%(ns%s+%^%{.-:doc%s+"(.-)"')
        or source:match('%(ns%s+[%w%.%-]+%s+"(.-)"')
      if stem == "instant" then
        intro =
          "Read timestamp literals into date and time values. Choose the reader for the precision and representation your application needs."
      end
      if stem == "pprint" then
        intro =
          "Format Clojure data for readable output. Use pprint for nested structures and print-table for rows of maps."
      end
      if intro and #intro <= 3200 then
        table.insert(lines, 1, ";; " .. paragraph(intro))
      end
    end
    local prefix = source:match("^(.-)\n%s*\n")
    for chunk in source:gsub("\n%(def", "\1"):gmatch("\1([^\1]+)") do
      local kind, body = chunk:match("^(%w+)%s+(.+)")
      if kind == "n" or kind == "macro" then
        local result = body:match("^%^([%w.]+)%s+") or "Object"
        -- Return type hints can precede the function name or its argument
        -- vector. Operators and conversion functions use punctuation in names.
        local key, doc, tail = body
          :gsub("^%^[%w.]+%s+", "")
          :gsub('\\"', "\1")
          :match('^([^%s%(%)]+)%s+"(.-)"%s*(.*)')
        if key then
          doc = doc:gsub("\1", '\\"')
          tail = tail:gsub("^%b{}%s*", ""):gsub("^%(%s*", "")
          tail = tail:gsub("^;+[^\n]*\n%s*", "")
          result = tail:match("^%^([%w.$]+)%s+") or result
          tail = tail:gsub("^%^[%w.$]+%s*", "")
          local args = tail:match("^(%b[])")
          if args then
            args = args:gsub("%^[%w%.]+%s*", ""):gsub("%s+", " ")
            lines[#lines + 1] = (core and "" or "  ")
              .. "(defn ^"
              .. result
              .. " "
              .. key
              .. ' "'
              .. paragraph(doc)
              .. '" '
              .. args
              .. ")"
          end
        end
      end
    end
    if prefix and #prefix < 1600 then notices[prefix] = true end
  end)
  for stem, lines in pairs(modules) do
    if lines[#lines] and lines[#lines]:match("^%s*%(defn") then
      emit((stem == "core" and "builtins" or stem) .. ".clj", lines)
    end
  end
  return "Adapted Clojure public signatures and documentation.\nhttps://github.com/clojure/clojure\n\n"
    .. table.concat(gen.keys(notices), "\n\n")
    .. "\n\n"
    .. read(root .. "/epl-v10.html")
end

gen.main(function(args)
  local key, root = args[1], args[2]
  local generate = assert(
    sources[key],
    "Select a standard library: " .. table.concat(gen.keys(sources), ", ")
  )
  assert(root, "Pass the path of an upstream checkout")
  local catalog = assert(Definitions.load())
  Languages.configure(catalog)
  local language
  for _, entry in ipairs(catalog.entries) do
    if entry.rule == key then language = entry.spec.language end
  end
  local output = gen.languages .. "/" .. key .. "/libraries/stdlib/"
  local syntax = Languages.rules_for(language).interface
  local files, total = {}, 0
  local license = generate(root, function(file, lines)
    local source = table.concat(lines, "\n") .. "\n"
    local ok, tags = pcall(
      Interfaces.scan,
      language,
      file,
      scanner.lines(source),
      nil,
      "bundled"
    )
    if not ok then error(file .. ": " .. tags) end
    assert(
      not file:find("^%.") and not file:find("[/\\\\]"),
      "Invalid library file " .. file
    )
    assert(not files[file], "Duplicate module " .. file)
    files[file] = syntax
        and (syntax.comment or syntax.blocks)
        and gen.preserve(output .. file, source, syntax)
      or source
    total = total + #tags
  end)
  assert(total > 0, "No declarations found")
  for file, source in pairs(files) do
    gen.write(output .. file, source)
  end
  gen.write(output .. "LICENSE", clean(license) .. "\n")
  print(key, #gen.keys(files), total)
end)
