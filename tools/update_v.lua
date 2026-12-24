---Extract public native V declarations and their adjacent documentation.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local Documentation = require "plugins.slp.protocol.documentation"
local scanner = require "plugins.slp.scanners.scanner"
local reader = require "plugins.slp.scanners.interface"
local syntax = require("plugins.slp.languages.v.rules").interface

-- Exclude compiler code, test fixtures, alternative backends, vendored
-- bindings and experimental modules from the portable runtime library.
local skip = {
  v = true,
  tests = true,
  testdata = true,
  examples = true,
  test = true,
  x = true,
  js = true,
  sokol = true,
  stbi = true,
  picohttpparser = true,
  pico_http_parser = true,
  wasm = true,
  thirdparty = true,
  third_party = true,
  dlmalloc = true,
  ios = true,
  macos = true,
}

---Visit the source files in each V module.
---@param path string
---@param module? string
---@param read function
local function visit(path, module, read)
  local files = assert(system.list_dir(path))
  table.sort(files)
  for _, file in ipairs(files) do
    local sub = path .. "/" .. file
    local info = assert(system.get_file_info(sub))
    if not info.symlink then
      if
        info.type == "dir"
        and not skip[file]
        and file:match("^[a-z][a-z_0-9]*$")
        and not file:find("_bare$")
      then
        visit(sub, module and module .. "." .. file or file, read)
      elseif
        module
        and file:find("%.v$")
        and not file:find("_test[%._]")
        and not file:find("%.js%.v$")
      then
        read(module, gen.read(sub))
      end
    end
  end
end

local constants = {
  math = {
    pi = "The ratio of a circle's circumference to its diameter. Multiply degrees by `math.pi / 180` to convert to radians.",
    pi_2 = "A quarter turn in radians, equal to half of `math.pi`.",
    pi_4 = "An angle of 45 degrees in radians.",
    e = "Euler's number, the base of the natural logarithm. Use `math.exp(x)` to compute its powers.",
    ln10 = "Natural logarithm of ten. Divide a natural logarithm by this value to convert it to base ten.",
    ln2 = "Natural logarithm of two. Divide a natural logarithm by this value to convert it to base two.",
    epsilon = "The gap between one and the next larger representable `f64` value.",
  },
  ["net.http"] = {
    default_server_port = "HTTP listener port used when the server configuration omits an explicit port.",
    default_https_server_port = "Default port for the HTTPS listener. Specify a port explicitly when deploying behind a proxy.",
  },
}

---Read a module introduction from its library directory.
---@param root string
---@param name string
local function introduction(root, name)
  local path = root .. "/vlib/" .. name:gsub("%.", "/") .. "/README.md"
  if not system.get_file_info(path) then return "" end
  local lines = {}
  for raw in gen.read(path):gmatch("[^\r\n]*\n") do
    local line = raw:match("^%s*(.-)%s*$")
    if line == "" or line:match("^#") then
      if #lines > 0 then break end
    elseif line:match("^[!>%[<%-|]") or line:find("```", 1, true) then
      break
    else
      lines[#lines + 1] = line
    end
  end
  local doc = table.concat(lines, " "):gsub("%[([^%]]+)%]%([^%)]+%)", "%1")
  if #doc < 18 or #doc > 540 or doc:match(":$") then return "" end
  return doc
end

---Recognize a literal initializer that can be shown in the interface.
---@param code string
local function literal(code)
  local value = code:match("%s=%s+(.+)")
  if
    value
    and #value < 110
    and (
      value:match("^[%d.+%-xXabcdefABCDEF_ */]+$")
      or value == "true"
      or value == "false"
    )
  then
    return value
  end
end

local factory_notes = {
  ["Matrix.identity"] = "Return the identity transform. Applying it leaves point coordinates unchanged.",
  ["Matrix.scale"] = "Scale horizontal coordinates by `sx` and vertical coordinates by `sy`.",
  ["Matrix.translate"] = "Translate points by `dx` horizontally and `dy` vertically.",
  ["Transform.new"] = "Create a canvas transform from the supplied matrix.",
}

---Parse documented public declarations from one V source file.
---@param module string
---@param text string
---@param emit function
local function parse(module, text, emit)
  local comments, public, owner, pending, deprecated = {}, false
  for line in (text .. "\n"):gmatch("([^\n]*)\n") do
    local line = line
    if pending then
      line = pending .. " " .. line:gsub("^%s+", "")
      pending = nil
    end
    if line:match("^%s*//") then
      comments[#comments + 1] = line:gsub("^%s*// ?", "")
    elseif line:find("^@%[") then
      deprecated = deprecated or line:find("deprecated")
    else
      local code, hint = line:match("^(.-)%s+//%s*(.*)")
      code = (code or line):gsub("%s+$", "")
      local name = code:match("^pub struct ([%w_]+)")
      local kind = code:match("^pub (%w+) ")
      local declaration, field
      if name then
        owner, public = name, false
        declaration = "pub struct " .. owner .. " {"
      elseif owner and code:find("^pub.*:$") then
        public = true
      elseif owner and code:find("^[%a ]+:$") then
        public = false
      elseif code:find("^}") then
        owner, public = nil, false
      elseif owner and public then
        local key, value = code:match("^%s+([%a_][%w_]*)%s+(.+)")
        if key then
          field = owner
          declaration = key
            .. " "
            .. value:gsub("%s+=.*", ""):gsub("%s+@%[.*", "")
        end
      elseif kind == "fn" then
        local head = code:sub(8)
        local recv = head:match("^(%b())%s+")
        if recv then head = head:sub(#recv + 1):gsub("^%s+", "") end
        local fn, rest = head:match("^([%w_]+)(.*)")
        local class, method, tail = head:match("^([%u][%w_]*)%.([%w_]+)(.*)")
        if class and class ~= "C" and class ~= "JS" then
          fn, rest = class .. "." .. method, tail
        end
        if fn then
          rest = rest:gsub("^%b[]", "")
          local args, result = rest:match("^(%b())(.*)")
          if args then
            result = result:gsub("%s*{.*$", "")
            local prefix = "pub fn "
            if recv then
              local object = recv:gsub("%b[]", ""):match("([%w_]+)%)$")
              if object then
                prefix = prefix .. "(s " .. object .. ") "
              else
                fn = nil
              end
            end
            if fn then declaration = prefix .. fn .. args .. result end
          elseif #line < 2048 and rest:find("^%(") then
            pending = code
          end
        end
      elseif
        kind == "const"
        or kind == "enum"
        or kind == "interface"
        or kind == "type"
      then
        local id = code:match("^pub %w+ ([%a_][%w_]*)")
        if id then declaration = "pub " .. kind .. " " .. id end
      end
      if declaration and not deprecated then
        if module == "gg.canvas" then
          local factory = declaration:match("^pub fn ([%w_]+%.[%w_]+)%(")
          if factory_notes[factory] then
            comments[1] = factory_notes[factory]
          end
        end
        if hint then comments[#comments + 1] = hint end
        if kind == "const" and #comments == 0 then
          local key = declaration:match("^pub const ([%w_]+)")
          local help = constants[module] and constants[module][key]
          if help then comments[1] = help end
          local value = literal(code)
          if value and module ~= "builtin" then
            comments[#comments + 1] = "Use `"
              .. module:match("[^.]+$")
              .. "."
              .. key
              .. "` for the declared value `"
              .. value
              .. "`."
          end
        elseif field and #comments == 0 then
          local value = literal(code)
          if value then
            comments[1] = "Defaults to `"
              .. value
              .. "` when omitted from the `"
              .. field
              .. "` initializer."
          end
        end
        emit(declaration, field, table.concat(comments, "\n"))
      end
      if not pending then
        comments, deprecated = {}, false
      end
    end
  end
end

---Render one V module with its introduction and declarations.
---@param name string
---@param entries table
---@param intro? string
local function render(name, entries, intro)
  local lines = {}
  local indent = name == "builtin" and "" or "  "
  ---Preserve indentation when emitting a documented declaration.
  ---@param decl string
  ---@param doc string
  ---@param spaces string
  local function write(decl, doc, spaces)
    if Documentation.has_summary(doc) then
      lines[#lines + 1] = ""
      for line in (doc .. "\n"):gmatch("([^\n]*)\n") do
        lines[#lines + 1] = (spaces .. "// " .. line):gsub("%s+$", "")
      end
    end
    lines[#lines + 1] = spaces .. decl
  end
  if name ~= "builtin" then
    write("module " .. name:match("([^.]+)$"), intro, "")
  end
  for _, decl in ipairs(gen.keys(entries.main)) do
    write(decl, entries.main[decl], indent)
    local owner = decl:match("^pub struct ([%w_]+)")
    if owner then
      local fields = entries[owner] or {}
      if next(fields) then lines[#lines + 1] = indent .. "pub:" end
      for _, key in ipairs(gen.keys(fields)) do
        write(key, fields[key], indent .. "  ")
      end
      lines[#lines + 1] = indent .. "}"
    end
  end
  return table.concat(lines, "\n"):gsub("^\n", "") .. "\n"
end

gen.main(function(args)
  local root = assert(args[1], "Expected a V source checkout")
  local license = gen.read(root .. "/LICENSE")
  assert(license:find("MIT License", 1, true), "Check the V license")
  local groups, files, count = {}, {}, 0
  visit(root .. "/vlib", nil, function(module, text)
    parse(module, text, function(decl, owner, doc)
      local group = groups[module] or { main = {} }
      local key = owner or "main"
      group[key] = group[key] or {}
      if not group[key][decl] or #group[key][decl] < #doc then
        group[key][decl] = doc
      end
      groups[module] = group
    end)
  end)
  assert(groups.builtin and groups.os and groups.math, "Missing V modules")
  groups.builtin.main["pub fn typeof(value) type"] =
    "Inspect a value's type at compile time. Use `typeof(value).name` for its name."
  for module, entries in pairs(groups) do
    local file = (module == "builtin" and "builtins" or module) .. ".v"
    local code = render(module, entries, introduction(root, module))
    local ok, tags = pcall(reader.scan, syntax, file, scanner.lines(code))
    if not ok then error(file .. ": " .. tags) end
    files[file] = code
    count = count + #tags
  end
  local output = gen.languages .. "/v/libraries/stdlib/"
  for file, code in pairs(files) do
    gen.write(output .. file, gen.preserve(output .. file, code, syntax))
  end
  local notices = { license }
  for _, path in ipairs {
    "crypto/ed25519/LICENSE",
    "image/LICENSE",
    "semver/LICENSE.md",
    "uuid/LICENSE",
  } do
    notices[#notices + 1] = path .. "\n" .. gen.read(root .. "/vlib/" .. path)
  end
  gen.write(output .. "LICENSE", table.concat(notices, "\n\n"))
  print("V", #gen.keys(files), count)
end)
