---Generate offline API snapshots from the installed SDKs.
---pragtical run tools/update_api.lua [meson go ...]

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local core = require "core"
local json = require "core.json"
local regex = require "regex"

local run = gen.run
local sources = {}

---Remove whitespace from the boundaries of an extracted field.
---@param text string
local function trim(text) return text:match("^%s*(.-)%s*$") end

---Normalize internal whitespace in a signature.
---@param text string
local function compact(text) return trim(text:gsub("%s+", " ")) end

---Build a method record for the current owner.
---@param name string
---@param args string
---@param result? string
---@param kind? string
local function method(name, args, result, kind)
  return {
    name = name,
    kind = kind or "method",
    signature = args,
    typeref = result,
  }
end

---Build a container record with members and optional import metadata.
---@param name string
---@param members table
---@param module? string
---@param statement? string
---@param kind? string
---@param parent? string
local function group(name, members, module, statement, kind, parent)
  local item = {
    name = name,
    members = members,
    kind = kind or "class",
    inherits = parent,
  }
  if module and module ~= json.null and module ~= "" then
    item.requires = { module = module, statement = statement }
  end
  return item
end

---Find a local SDK package, honoring the explicit environment override.
---@param variable string
---@param path string
local function package_dir(variable, path)
  local override = os.getenv(variable)
  if override and override ~= "" then return override end
  local ok, output = pcall(run, "npm", "root", "-g")
  for _, root in ipairs {
    ok and trim(output) or "",
    "/usr/lib/node_modules",
    "/usr/local/lib/node_modules",
  } do
    if root ~= "" and system.get_file_info(root .. "/" .. path) then
      return root .. "/" .. path
    end
  end
  error(
    "Could not locate " .. path .. ". Set " .. variable .. " to its directory."
  )
end

---Generate Python interfaces from public stub declarations.
function sources.python()
  local root = package_dir("TYPESHED", "pyright/dist/typeshed-fallback/stdlib")
  local declarations = dofile(dir .. "typeshed.lua")
  local cache, private = {}, {}
  ---Cache public and private module declarations separately.
  ---@param mod string
  local function read(mod)
    if cache[mod] then return cache[mod], private[mod] end
    cache[mod] = {}
    if not mod:match("^[%a_][%w_%.]*$") or mod:find("..", 1, true) then
      return {}
    end
    local stem = root .. "/" .. mod:gsub("%.", "/")
    local package = system.get_file_info(stem .. "/__init__.pyi")
    local path = stem .. (package and "/__init__.pyi" or ".pyi")
    if not system.get_file_info(path) then return {} end
    ---Resolve leading dots against the enclosing Python package.
    ---@param name string
    local function resolve(name)
      local dots, suffix = name:match("^(%.*)(.*)$")
      if dots == "" then return read(name) end
      local base = package and mod or mod:match("^(.*)%.[^.]+$")
      for _ = 2, #dots do
        base = base and base:match("^(.*)%.[^.]+$")
      end
      return base and read(base .. "." .. suffix) or {}
    end
    cache[mod], private[mod] = declarations(gen.read(path), resolve)
    return cache[mod], private[mod]
  end
  local symbols = read("builtins")
  ---Visit the package tree in reproducible filename order.
  ---@param directory string
  ---@param prefix string
  local function walk(directory, prefix)
    local files = assert(system.list_dir(directory))
    table.sort(files)
    for _, name in ipairs(files) do
      local path = directory .. "/" .. name
      local info = assert(system.get_file_info(path))
      if not info.symlink and name:match("^[%a]") and info.type == "dir" then
        walk(path, prefix .. name .. ".")
      elseif name:match("^[%a][%w_]*%.pyi$") or name == "__init__.pyi" then
        local mod = prefix .. name:sub(1, -5)
        if name == "__init__.pyi" then mod = prefix:sub(1, -2) end
        if mod ~= "builtins" and mod ~= "typing_extensions" then
          local items = read(mod)
          if #items > 0 then
            symbols[#symbols + 1] = group(
              mod:match("([^.]+)$"),
              items,
              mod,
              "import " .. mod,
              "module"
            )
          end
        end
      end
    end
  end
  walk(root, "")
  return symbols
end

---Build the JavaScript interfaces from the SDK declaration inventory.
function sources.javascript()
  local ts = package_dir("TYPESCRIPT", "typescript")
  return assert(
    json.decode(
      run(
        "node",
        gen.tools .. "/typescript.cjs",
        assert(system.absolute_path(ts))
      )
    )
  )
end

---Build TypeScript interfaces with their type declarations.
function sources.typescript()
  local ts = package_dir("TYPESCRIPT", "typescript")
  local declarations = json.decode(
    run(
      "node",
      gen.tools .. "/typescript.cjs",
      assert(system.absolute_path(ts)),
      "typescript"
    )
  )
  local files = {}
  for _, item in ipairs(declarations) do
    local file = item.file == "es5" and "builtins" or item.file
    local entries = files[file] or {}
    files[file] = entries
    local args = item.params and "<" .. item.params .. ">" or ""
    local help = item.description:gsub("%*/", "* /")
    entries[#entries + 1] = "/**\n * "
      .. help
      .. "\n */\ntype "
      .. item.name
      .. args
      .. " = "
      .. item.result
      .. ";\n"
  end
  local root = gen.languages .. "/typescript/libraries/stdlib/"
  for file, entries in pairs(files) do
    gen.write(root .. file .. ".d.ts", table.concat(entries, "\n"))
  end
end

---Collect the Ruby runtime APIs for the bundled library.
function sources.ruby()
  return assert(json.decode(run("ruby", gen.tools .. "/ruby_api.rb")))
end

---Convert the .NET public API into C# declarations.
function sources.csharp()
  local pack = assert(
    os.getenv("DOTNET_REF"),
    "Set DOTNET_REF to the targeting pack's ref/netX.Y directory"
  )
  local cecil = os.getenv("MONO_CECIL") or "Mono.Cecil.dll"
  local program = core.temp_filename(".exe")
  local ok, output = pcall(function()
    run(
      "csc",
      "-nologo",
      "-r:" .. cecil,
      "-out:" .. program,
      gen.tools .. "/DotNetApi.cs"
    )
    return run("mono", program, pack)
  end)
  os.remove(program)
  assert(ok, output)

  local Languages = require "plugins.slp.protocol.languages"
  local Definitions = require "plugins.slp.protocol.definitions"
  local Interfaces = require "plugins.slp.libraries.interfaces"
  local Scanner = require "plugins.slp.scanners.scanner"
  Languages.configure(assert(Definitions.load()))
  local root = gen.languages .. "/csharp/libraries/stdlib/"
  local count = 0
  -- Validate all files before publishing. The SDK helper separates types
  -- with a form feed, which cannot occur in XML documentation text.
  local pattern = "\f([^\n]+)\n([^\f]+)"
  for file, text in output:gmatch(pattern) do
    assert(file:match("^[%w_][%w_/%-]*%.cs$"), file)
    local valid, err =
      pcall(Interfaces.scan, "C#", file, Scanner.lines(text), nil, "bundled")
    if not valid then error(file .. ": " .. err) end
    count = count + 1
  end
  assert(count > 0, "No .NET declarations")
  for file, text in output:gmatch(pattern) do
    local parent = root .. (file:match("^(.+)/") or "")
    if not system.get_file_info(parent) then
      assert(require("core.common").mkdirp(parent))
    end
    gen.write(root .. file, text)
  end
  print("csharp", count)
end

---Collect exported Go declarations grouped by package.
function sources.go()
  local command = { "go", "run", gen.tools .. "/GoApi.go" }
  for path in run("go", "list", "std"):gmatch("%S+") do
    if
      path ~= "builtin"
      and not path:match("^vendor/")
      and not path:match("%f[%w]internal%f[%W]")
    then
      command[#command + 1] = path
    end
  end
  local modules = assert(json.decode(run(table.unpack(command))))
  for _, module in ipairs(modules) do
    for _, entry in ipairs(module.members or {}) do
      for _, fn in ipairs(entry.members or { entry }) do
        if fn.signature then
          fn.signature, fn.typeref = fn.signature:match("^(%b())%s*(.*)$")
        end
      end
    end
  end
  return modules
end

---Write the public Java API in source form.
function sources.java()
  local command = { os.getenv("JAVA") or "java", gen.tools .. "/JavaApi.java" }
  local entries = {}
  local members
  for row in run(table.unpack(command)):gmatch("[^\n]+") do
    local kind, owner, name, info, help =
      row:match("^([^\t]+)\t([^\t]+)\t([^\t]+)\t([^\t]*)\t(.*)$")
    assert(kind, row)
    help = help:gsub("\30", "\n")
    if kind == "class" or kind == "interface" then
      local bases = {}
      for base in info:gsub("%b<>", ""):gmatch("[%w_]+") do
        if base ~= name then bases[#bases + 1] = base end
      end
      members = {}
      local required = owner ~= "java.lang" and owner .. "." .. name or nil
      local item = group(
        name,
        members,
        required,
        "import " .. owner .. "." .. name .. ";",
        kind,
        table.concat(bases, ", ")
      )
      item.description = help ~= "" and help or nil
      entries[#entries + 1] = item
    elseif kind == "static-field" or kind == "field" or kind == "constant" then
      members[#members + 1] = {
        name = name,
        kind = kind == "constant" and "constant" or "field",
        typeref = owner,
        static = kind ~= "field",
        description = help ~= "" and help or nil,
      }
    else
      local item = method(name, info, owner)
      if kind == "static" then item.static = true end
      if kind == "constructor" then item.kind = kind end
      if help ~= "" then item.description = help end
      members[#members + 1] = item
    end
  end
  -- Source overrides often inherit their Javadoc from a public interface.
  local by_name = {}
  for _, entry in ipairs(entries) do
    by_name[entry.name] = entry
  end
  ---Follow inherited members without revisiting a base class.
  ---@param entry table
  ---@param item table
  ---@param seen? table
  local function inherited(entry, item, seen)
    seen = seen or {}
    if seen[entry] then return end
    seen[entry] = true
    for base in (entry.inherits or ""):gmatch("[%w_]+") do
      local parent = by_name[base]
      if parent then
        for _, candidate in ipairs(parent.members) do
          if
            candidate.name == item.name
            and candidate.signature == item.signature
            and candidate.description
          then
            return candidate.description
          end
        end
        local text = inherited(parent, item, seen)
        if text then return text end
      end
    end
  end
  for _, entry in ipairs(entries) do
    for _, item in ipairs(entry.members) do
      if not item.description then item.description = inherited(entry, item) end
    end
  end
  for i, entry in ipairs(entries) do
    if entry.name == "AbstractStringBuilder" then
      for _, name in ipairs({ "StringBuffer", "StringBuilder" }) do
        local target = by_name[name]
        local known = {}
        for _, item in ipairs(target.members) do
          known[item.name .. (item.signature or "")] = true
        end
        for _, item in ipairs(entry.members) do
          if not known[item.name .. (item.signature or "")] then
            target.members[#target.members + 1] = item
          end
        end
      end
      table.remove(entries, i)
      break
    end
  end
  for _, entry in ipairs(entries) do
    if entry.inherits == "AbstractStringBuilder" then entry.inherits = nil end
  end
  return entries
end

---Extract public Rust standard library declarations.
function sources.rust()
  local root = trim(run("rustc", "--print", "sysroot"))
    .. "/lib/rustlib/src/rust/library/"
  local files = {
    { "Vec", "alloc/src/vec/mod.rs" },
    { "String", "alloc/src/string.rs" },
    { "Option", "core/src/option.rs" },
    { "Result", "core/src/result.rs" },
    { "str", "core/src/str/mod.rs" },
    { "slice", "core/src/slice/mod.rs" },
    { "HashMap", "std/src/collections/hash/map.rs", "collections" },
    { "HashSet", "std/src/collections/hash/set.rs", "collections" },
    { "Path", "std/src/path.rs", "path" },
    { "PathBuf", "std/src/path.rs", "path" },
    { "File", "std/src/fs.rs", "fs" },
  }
  local fn = assert(
    regex.compile(
      [[^()    pub (?:const )?fn (\w+)(?:<[^\n]+?>)?(\([^{};]*?\))\s*(?:->\s*([^;{]+?))?\s*(?:where\b|{)]],
      "m"
    )
  )
  local symbols = {}
  for _, file in ipairs(files) do
    local name, source, module = table.unpack(file)
    local text = gen.read(root .. source):gsub("\r\n", "\n")
    local impl = assert(
      regex.compile(
        [[^impl(?:<[^\n]*>)?\s+]] .. name .. [[(?:<[^\n]+>)?\s*\{(.*?)^}]],
        "ms"
      )
    )
    local members = {}
    for body in impl:gmatch(text) do
      local previous = 1
      for pos, fun, args, result in fn:gmatch(body) do
        local attributes = body:sub(previous, pos - 1):gsub("^.*\n    }", "")
        previous = pos
        local args = compact(args)
        if
          #args < 260
          and not args:find("#[", 1, true)
          and not regex.match(
            [[(?m)^    #\[(unstable|deprecated)\b]],
            attributes
          )
        then
          local result = result == 0 and "()"
            or compact(result):gsub("%f[%w_]Self%f[^%w_]", name)
          members[#members + 1] = method(fun, args, result)
        end
      end
    end
    local path = module and "std::" .. module .. "::" .. name
    if #members > 0 then
      symbols[#symbols + 1] =
        group(name, members, path, path and "use " .. path .. ";")
    end
  end
  return symbols
end

---Produce the Zig standard library interfaces.
function sources.zig() dofile(dir .. "zig.lua")(gen) end

---Build CMake command and variable documentation.
function sources.cmake() dofile(dir .. "cmake.lua")(gen) end

---Collect the Meson built-ins and their argument and result types.
function sources.meson()
  local manual = os.getenv("MESON_REFERENCE")
    or "/usr/share/doc/meson/reference_manual.json"
  local data = gen.read(manual)
  local docs = {
    dependency = "Look up an external library. With **required: false**, check the result with `found()`.",
    declare_dependency = "Bundle include paths, link targets and other dependencies for consumers.",
    get_compiler = "Select a project compiler for feature checks. Use **native: true** for the build machine.",
    has_header = "Check whether this compiler can include the named header.",
    has_function = "Check that a function is available to the compiler and linker.",
    executable = "Build a program from sources. Pass external libraries in `dependencies:`.",
    project = "Start a project and enable the listed languages. This must be the first call in the root build file.",
    configure_file = "Generate a file from a template, a command or a copy of the input.",
    configuration_data = "Collect substitutions for `configure_file()` before generating a file.",
    found = "Return whether lookup succeeded. Check this before using an optional result.",
    test = "Register a command to run with `meson test`.",
    subdir = "Process the build file in a child directory using the current variables.",
    files = "Resolve file names relative to the current source directory.",
    find_program = "Locate a tool to run during configuration, builds or tests.",
    get_option = "Read a built-in or project option. Its type depends on the option.",
    full_path = "Return the absolute path of this build output or program.",
  }

  ---Clean the first paragraph of an API description.
  ---@param description? string
  local function paragraph(description)
    if type(description) ~= "string" then return end
    local text = compact(description:match("^(.-)\n%s*\n") or description)
    text = text
      :gsub("%[%[([^%]]+)%]%]", "`%1`")
      :gsub("%[([^%]]+)%]%([^)]*%.md[^)]*%)", "%1")
    if #text > 600 then text = text:match("^(.-%.)%s") or text end
    return text
  end

  -- Meson's positional arguments are JSON object entries in declaration
  -- order. SQLite's json_each preserves this order even for nested objects.
  local conn = assert(require("db").open(":memory:"))
  ---Read the requested collection of JSON entries.
  ---@param text string
  ---@param field string
  local function entries(text, field)
    return assert(
      conn:query(
        "SELECT key, value FROM json_each(?, ?) WHERE type = 'object'",
        { text, "$." .. field }
      )
    )
  end
  ---Convert one entry and its arguments to a catalog declaration.
  ---@param text string
  ---@param kind string
  local function entry(text, kind)
    local f = assert(json.decode(text))
    local args, keywords = {}, {}
    ---@param a table
    ---@param field string
    local function add(a, field)
      local item = { name = a.name, typeref = a.type_str, default = a.default }
      if field == "kwargs" then
        keywords[#keywords + 1] = item
      else
        local prefix = field == "varargs" and "..." or ""
        item.label = prefix .. a.name .. ": " .. a.type_str
        args[#args + 1] = item
      end
    end
    for _, field in ipairs { "posargs", "optargs", "varargs", "kwargs" } do
      if field == "varargs" then
        if type(f.varargs) == "table" then add(f.varargs, field) end
      else
        for row in entries(text, field) do
          add(assert(json.decode(row.value)), field)
        end
      end
    end
    return {
      _order = {
        "kind",
        "name",
        "parameters",
        "typeref",
        "description",
        "keywords",
      },
      kind = kind,
      name = f.name,
      parameters = args,
      typeref = f.returns_str,
      description = docs[f.name] or paragraph(f.description),
      keywords = #keywords > 0 and keywords or nil,
    }
  end

  local symbols = {}
  for row in entries(data, "functions") do
    symbols[#symbols + 1] = entry(row.value, "function")
  end
  local kinds = { BUILTIN = "object", MODULE = "module" }
  for row in entries(data, "objects") do
    local obj = assert(json.decode(row.value))
    local members = {}
    for m in entries(row.value, "methods") do
      members[#members + 1] = entry(m.value, "method")
    end
    local kind = kinds[obj.object_type] or "class"
    -- Opaque objects still document the return type of the producer.
    local module = kind == "module" and row.key or obj.defined_by_module
    local statement = module and module .. " = import('" .. module .. "')"
    local item = group(row.key, members, module, statement, kind, obj.extends)
    item.description = paragraph(obj.description)
    symbols[#symbols + 1] = item
  end
  assert(conn:close())
  return symbols
end

gen.main(function(targets)
  local available = gen.keys(sources)
  if #targets == 0 then targets = available end
  for _, key in ipairs(targets) do
    assert(
      sources[key],
      "Unknown API target "
        .. key
        .. ". Choose from "
        .. table.concat(available, ", ")
    )
  end
  for _, key in ipairs(targets) do
    local entries = sources[key]()
    if entries then gen.catalog(key, entries) end
  end
end)
