---Build C3 declaration files from a local c3c release. No project or
---library code is run. Only top-level declarations are considered.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local common = require "core.common"
local scanner = require "plugins.slp.scanners.scanner"
local reader = require "plugins.slp.scanners.interface"
local syntax = require("plugins.slp.languages.c3.rules").interface

local examples = {
  ["std::core::string"] = {
    String = "A slice of bytes used for text. A substring may share the original buffer. Use `ZString` when a C function requires a terminating zero.",
    ["String.trim"] = 'Strip characters from both ends. For example, `"  OK ".trim()` yields `"OK"`.',
    ["String.contains"] = 'Test whether the substring occurs anywhere in the receiver. Use `name.contains(".")` to test for a dot.',
    tformat = 'Use `string::tformat("%d items", count)` for a temporary string. Copy it before the temporary allocator is reset.',
  },
  ["std::collections::list"] = {
    List = "A growable sequence. For example, declare `List{int} values`, call `values.tinit()` and append with `values.push(42)`.",
    ["List.push"] = "Append one element. Growth may move the backing storage, so reacquire any pointers into the list afterwards.",
    ["List.init"] = "Initialize with an allocator. Pair `values.init(mem)` with `defer values.free()`.",
  },
  ["std::io"] = {
    printfn = 'Example: `io::printfn("count = %d", count);`',
    printf = 'Example: `io::printf("name: %s", name);`',
    File = "An open stream. Use `file::open` with a filename and mode. Close the stream when finished.",
  },
  ["std::io::file"] = {
    open = 'Open a file by name. In a function that propagates failures, use `File f = file::open("data.txt", "r")!;` followed by `defer f.close();`.',
    open_path = 'Open a `Path` using a file mode such as `"rb"`. Propagate or handle the optional result before using the file.',
    ["File.close"] = "Release the file handle. Use `defer f.close();` after a successful open to close it on all exits.",
    exists = "Check a path before displaying it. Still handle errors from `file::open`, since the file may change between calls.",
  },
  ["std::math"] = {
    sqrt = "Compute the principal square root. For example, `math::sqrt(9.0)` yields `3.0`. Vector inputs are processed element by element.",
    pow = "Raise `x` to the power `exp`. For example, `math::pow(2.0, 3)` yields `8.0`.",
    abs = "Return the magnitude of a numerical value. With a vector, take the absolute value of each component.",
    PI = "The ratio of a circle's circumference to its diameter. A half turn is `math::PI` radians.",
  },
}

local random_methods = {
  set_seed = "Initialize the generator from the supplied bytes. Reuse a seed with the same generator to reproduce its sequence.",
  next_byte = "Advance the generator and return eight pseudorandom bits. Use `next_bytes` to fill a buffer.",
  next_short = "Advance the generator and return a pseudorandom 16-bit unsigned value.",
  next_int = "Advance the generator and return a pseudorandom 32-bit unsigned value.",
  next_long = "Advance the generator and return a pseudorandom 64-bit unsigned value.",
  next_int128 = "Advance the generator and return a pseudorandom 128-bit unsigned value.",
  next_bytes = "Fill the supplied byte slice in place, advancing the generator's state. Seed the generator before the first call.",
}

---Find a usage summary for a public C3 declaration.
---@param module string
---@param name string
---@param line string
local function declaration_help(module, name, line)
  if name == "void*.hash" then
    return "Hash the address of the pointer. The result depends on the address rather than the contents of the allocation."
  end
  if module == "std::math::random" then
    local method = name:match("%.([%w_]+)$")
    if random_methods[method] then return random_methods[method] end
  end
  local vector, op = name:match("^(.-%b[])%.([%w_]+)$")
  if vector then
    local expression = line:match("=>%s*(.-);")
    local params = line:match("%b()") or "()"
    local args = {}
    for part in params:sub(2, -2):gmatch("[^,]+") do
      args[#args + 1] = part:match("([%w_]+)%s*$")
    end
    local receiver = table.remove(args, 1) or "value"
    local hint = "Call `"
      .. receiver
      .. "."
      .. op
      .. "("
      .. table.concat(args, ", ")
      .. ")` on a `"
      .. vector
      .. "` receiver."
    if expression and #expression < 160 then
      hint = hint .. " Computes `" .. expression .. "`."
    end
    return hint
  end
  local target = line:match("^alias%s+[%w_]+%s*=%s*([^;]+);")
  if target and #target < 180 and not target:find("@") then
    return "Alias for `" .. target .. "` in `" .. module .. "`."
  end
end

---Visit source files beneath the supplied standard library directory.
---@param root string
---@param visit function
local function walk(root, visit)
  local files = assert(system.list_dir(root))
  table.sort(files)
  for _, name in ipairs(files) do
    local path = root .. "/" .. name
    local info = assert(system.get_file_info(path))
    if
      not info.symlink
      and not name:find("^_")
      and name ~= "private"
      and name ~= "experimental"
    then
      if info.type == "dir" then
        walk(path, visit)
      elseif name:find("%.c3$") and not name:find("_private%.c3$") then
        visit(path)
      end
    end
  end
end

---Check whether a declaration is part of the exported API.
---@param path string
---@param line string
local function public(path, line)
  if not path or line:find("@private") or line:find("@local") then
    return false
  end
  if
    path:find("::experimental")
    or path:find("::nolibc")
    or path:find("::internal")
  then
    return false
  end
  return path:find("^std::") or path == "libc" or path:find("^libc::")
end

local types = {
  struct = true,
  bitstruct = true,
  enum = true,
  union = true,
  alias = true,
  typedef = true,
  interface = true,
  constset = true,
}

---Identify a declaration that can appear in an interface.
---@param line string
local function declaration(line)
  if
    line:find("@private")
    or line:find("@local")
    or line:find("@test")
    or line:find("@deprecated")
  then
    return
  end
  local kind, tail = line:match("^(%a+)%s+(.+)")
  if kind == "fn" or kind == "macro" then
    -- Keep the argument list intact, including default values, callbacks
    -- and variadic arguments. Exclude trailing attributes and bodies.
    local head, args = tail:match("^(.-)(%b())")
    if not args then return end
    head = head:gsub("%s+$", ""):gsub("%s+", " ")
    local name = head:match("([^ ]+)$")
    if not name then return end
    local bare = name:gsub("%b[]%.", "."):gsub("%*%.", ".")
    if not bare:match("^@?[%a][%w_%.@]*$") then return end
    return name, kind .. " " .. head .. args .. ";"
  elseif types[kind] then
    local name = tail:match("^([%a][%w_]*)")
    if name then return name, kind .. " " .. name .. ";" end
  elseif kind == "const" then
    local label = tail:gsub("%s+@feat%b()", ""):match("^(.-)%s*=")
    local name = label and label:match("([%u][%u%d_]*)$")
    if name and not label:find("@") then
      return name, "const " .. label .. ";"
    end
  end
end

---Gather public declarations and introductions by module.
---@param root string
local function collect(root)
  local modules, introductions = {}, {}
  local availability = {}
  ---Create missing parent modules before recording their children.
  ---@param path string
  local function ensure(path)
    if modules[path] then return modules[path] end
    local parent = path:match("^(.*)::")
    if parent then ensure(parent) end
    modules[path] = {}
    return modules[path]
  end
  walk(root, function(file)
    local module, block, docs, feature
    local source = (gen.read(file) .. "\n"):gmatch("([^\n]*)\n")
    for raw in source do
      local line = raw
      line = line:gsub("%s+$", "")
      if block or line:find("^<%*") then
        if not block then block = {} end
        line = line:gsub("^<%*", ""):gsub("^%s+", "")
        local done = line:find("%*>$")
        block[#block + 1] = line:gsub("%s*%*>$", "")
        if done then
          docs = table.concat(block, "\n"):match("^%s*(.-)%s*$")
          block = nil
        end
      elseif line:find("^module ") then
        local path = line:match("^module ([%w_:]+)")
        module = public(path, line) and path or nil
        feature = line:match("@feat(%b())")
        if
          module
          and docs
          and not docs:find("@")
          and not introductions[module]
        then
          introductions[module] = docs
        end
        docs = nil
      elseif module and line:match("^excuse%f[%W]") then
        while not line:find("[};]") do
          local more = source()
          if not more then break end
          line = line .. " " .. more:gsub("//.*", "")
        end
        local entries = ensure(module)
        local notes = {}
        line = line:gsub(
          "<%*%s*(.-)%s*%*>%s*([A-Z][A-Z0-9_]*)",
          function(text, name)
            notes[name] = text
            return name
          end
        )
        for name in
          line:gsub("<%*.-%*>", ""):gmatch("%f[%w_][A-Z][A-Z0-9_]+%f[^%w_]")
        do
          local description = notes[name]
            or "Failure indicating "
              .. name:lower():gsub("_", " ")
              .. ". Match `"
              .. name
              .. "` when handling an optional result from `"
              .. module
              .. "`."
          entries["excuse " .. name .. ";"] = description
        end
        docs = nil
      elseif module and line ~= "" then
        if line:match("^fn ") or line:match("^macro ") then
          while line:find("%(") and not line:find("%b()") do
            local more = source()
            if not more then break end
            line = line:gsub("//.*", "") .. " " .. more:gsub("^%s+", "")
          end
        end
        local name, text = declaration(line)
        if name then
          local extra = examples[module] and examples[module][name]
          local notes = {}
          if extra then notes[#notes + 1] = extra end
          if docs and docs ~= "" then notes[#notes + 1] = docs end
          if #notes == 0 then
            notes[1] = declaration_help(module, name, line)
          end
          local conditions = {}
          if feature then conditions[#conditions + 1] = "@feat" .. feature end
          for flag in line:gmatch("@feat%b()") do
            conditions[#conditions + 1] = flag
          end
          local key = module .. "\n" .. text
          if #conditions > 0 then
            availability[key] = availability[key] or {}
            availability[key][table.concat(conditions, " ")] = true
          end
          if
            #notes == 0 and (module:match("::os") or module:match("^libc"))
          then
            local value = line:match("=%s*([^;]+);$")
            local api = module:match("[^:]+$") .. "::" .. name
            if text:match("^const ") then
              notes[1] = "Use the named platform constant `" .. api .. "`."
              if value and #value < 110 then
                notes[1] = notes[1]
                  .. " A target definition is `"
                  .. value
                  .. "`."
              end
            elseif text:find("%(") then
              notes[1] = "Call `"
                .. name
                .. "` from `"
                .. module
                .. "`. Check the target feature before relying on this platform API."
            else
              notes[1] = "Platform type from `"
                .. module
                .. "`. Use `"
                .. api
                .. "` for the target ABI instead of assuming a fixed layout."
            end
          end
          local entries = ensure(module)
          local comment = table.concat(notes, "\n\n")
          if not entries[text] or #comment > #entries[text] then
            entries[text] = comment
          end
        end
        docs = nil
      end
    end
  end)
  return modules, introductions, availability
end

gen.main(function(args)
  local root =
    assert(args[1], "Expected the root directory of a c3c source checkout")
  local license = gen.read(root .. "/LICENSE")
  assert(
    license:find("Permission is hereby granted", 1, true),
    "Review the C3 license before updating"
  )
  local modules, introductions, availability = collect(root .. "/lib/std")
  assert(
    modules["std::io"]
      and modules["std::collections::list"]
      and modules["std::math"],
    "Incomplete C3 tree"
  )
  local out = gen.languages .. "/c3/libraries/stdlib"
  local files, count = {}, 0
  for path, entries in pairs(modules) do
    local lines = {}
    if
      not introductions[path] and (path:match("::os") or path:match("^libc"))
    then
      introductions[path] = "Use `import "
        .. path
        .. ";` to access the target-specific declarations supported by your build."
    end
    if introductions[path] then
      lines[1] = "<*\n" .. introductions[path] .. "\n*>"
    end
    lines[#lines + 1] = "module " .. path .. ";"
    for _, signature in ipairs(gen.keys(entries)) do
      local doc = entries[signature]
      local flags = availability[path .. "\n" .. signature]
      if flags then
        doc = doc
          .. (#doc > 0 and "\n\n" or "")
          .. "Availability: `"
          .. table.concat(gen.keys(flags), "` or `")
          .. "`."
      end
      if #doc > 0 then
        lines[#lines + 1] = "\n  <*\n    "
          .. doc:gsub("\n", "\n    "):gsub(" +\n", "\n")
          .. "\n  *>"
      end
      lines[#lines + 1] = "  " .. signature
      count = count + 1
    end
    local name = path:gsub("^std::", ""):gsub("::", "/")
    local file = out .. "/" .. name .. ".c3i"
    local text = table.concat(lines, "\n") .. "\n"
    text = gen.preserve(file, text, syntax)
    local ok, err = pcall(reader.scan, syntax, file, scanner.lines(text))
    if not ok then error(file .. ": " .. err) end
    files[file] = text
  end
  for path, text in pairs(files) do
    if not system.get_file_info(common.dirname(path)) then
      assert(common.mkdirp(common.dirname(path)))
    end
    gen.write(path, text)
  end
  gen.write(out .. "/LICENSE", license)
  print(("C3: %d modules, %d declarations"):format(#gen.keys(files), count))
end)
