---Read published source trees as text. No language runtime or project code
---runs here. Keep output grouped by import or owner.

local tools = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(tools .. "generator.lua")
local common = require "core.common"
local sources = {}

---Trim whitespace at the edges of an extracted field.
---@param s string
local function clean(s) return s:match("^%s*(.-)%s*$") end

---Collapse layout whitespace in a declaration.
---@param s string
local function compact(s) return clean((s:gsub("%s+", " "))) end

---Split a source file into lines for lookahead.
---@param source string
local function lines(source)
  local result = {}
  for line in (source:gsub("\r", "") .. "\n"):gmatch("(.-)\n") do
    result[#result + 1] = line
  end
  return result
end

---Visit matching source files under a directory.
---@param dir string
---@param suffix string
---@param fn function
---@param prefix? string
local function each(dir, suffix, fn, prefix)
  local paths = assert(system.list_dir(dir))
  table.sort(paths)
  for _, name in ipairs(paths) do
    local path, relative = dir .. "/" .. name, (prefix or "") .. name
    local info = assert(system.get_file_info(path))
    if not info.symlink and name:sub(1, 1) ~= "." then
      if info.type == "dir" then
        each(path, suffix, fn, relative .. "/")
      elseif name:sub(-#suffix) == suffix then
        fn(relative, gen.read(path))
      end
    end
  end
end

---Choose useful declaration text when the source lacks a summary.
---@param comment? string
---@param text string
---@param indent? string
local function describe(comment, text, indent)
  indent = indent or ""
  local out = {}
  for _, line in ipairs(lines(clean(text))) do
    out[#out + 1] = indent .. comment .. (line ~= "" and " " .. line or "")
  end
  return table.concat(out, "\n")
end

---Append the documented entry to its output group.
---@param out string|table
---@param comment? string
---@param doc? string
---@param signature string
---@param indent? string
local function emit(out, comment, doc, signature, indent)
  indent = indent or ""
  assert(doc and clean(doc) ~= "", signature)
  out[#out + 1] = describe(comment, doc, indent) .. "\n" .. indent .. signature
end

---Write grouped declarations under the selected output directory.
---@param path string
---@param data string|table
local function write(path, data)
  local dir = common.dirname(path)
  if not system.get_file_info(dir) then assert(common.mkdirp(dir)) end
  gen.write(
    path,
    type(data) == "table" and (table.concat(data, "\n\n") .. "\n") or data
  )
end

-- Retain type-level parameters, linearity markers and nested result types.
local bend_notes = {
  ["List.map"] = "Apply `f` to every element in order, producing a list of results. Supply the input and output types before the function.",
  ["List.length"] = "Count the elements in a list. The empty list has length zero.",
  ["List.reverse"] = "Reverse the element order. For example, reversing `[1, 2, 3]` gives `[3, 2, 1]`.",
  ["IO.bind"] = "Sequence two effects. The continuation receives the first computation's result and returns the next IO action.",
  ["IO.pure"] = "Lift an ordinary value into an IO action without performing any external work.",
  ["File.open"] = "Open a path with the supplied mode. Handle the error branch before using the file handle.",
  ["Pair.fst"] = "Project the left value of the pair.",
  ["Pair.snd"] = "Project the right value of the pair.",
  ["String.length"] = "Count the elements of a string. Use the result as a natural number.",
}

---Extract Bend declarations from its standard library.
---@param root string
---@param out string|table
function sources.bend(root, out)
  local rows = lines(gen.read(root .. "/bend2/base.bend"))
  local groups, docs = {}, {}
  local i = 1
  while i <= #rows do
    local line = rows[i]
    local kind, name = line:match("^(%a+) ([%w_.]+)")
    if kind == "def" or kind == "type" or kind == "law" then
      while not line:match(":$") do
        i = i + 1
        line = line .. " " .. clean(assert(rows[i], name))
      end
      local owner = name:match("^[^.]+")
      local group = groups[owner] or {}
      groups[owner] = group
      local doc = bend_notes[name] or table.concat(docs, "\n")
      if kind == "law" then
        local args = {}
        while rows[i + 1] and rows[i + 1]:match("^ ") do
          i = i + 1
          local value = compact(rows[i])
          local arg = value:match("^for (.+)")
          if arg then
            args[#args + 1] = arg
          else
            if doc == "" then
              doc = "Runtime primitive provided by the selected Bend backend."
            end
            doc = doc
              .. "\n"
              .. (#args > 0 and "Inputs in order: `" .. table.concat(args, ", ") .. "`.\n" or "")
              .. "Result: `"
              .. value
              .. "`."
          end
        end
      elseif kind == "type" then
        local ctors = {}
        while rows[i + 1] and rows[i + 1]:match("^ ") do
          i = i + 1
          ctors[#ctors + 1] = compact(rows[i])
        end
        if #ctors > 0 then
          doc = doc
            .. "\nPattern match on `"
            .. table.concat(ctors, "`, `")
            .. "`."
        end
      end
      if doc == "" then
        local args, ret = line:match("(%b()) %-> (.-):$")
        if args then
          local input = {}
          local depth, start = 0, 2
          for pos = 2, #args do
            local c = args:sub(pos, pos)
            if depth == 0 and (c == "," or c == ")") then
              local arg = args:sub(start, pos - 1):match("^%s*[-+~]*([%w_]+)")
              if arg then input[#input + 1] = arg end
              start = pos + 1
            elseif c == "(" or c == "<" or c == "[" then
              depth = depth + 1
            elseif
              c == ")"
              or c == "]"
              or (c == ">" and args:sub(pos - 1, pos - 1) ~= "-")
            then
              depth = depth - 1
            end
          end
          doc = "Returns `"
            .. ret
            .. "`. Call as `"
            .. name
            .. "("
            .. table.concat(input, ", ")
            .. ")`."
        elseif kind == "def" then
          doc = "Use `"
            .. line:sub(5, -2)
            .. "` with the types specified by the corresponding law."
        else
          doc = "Use `"
            .. name
            .. "` as a type in a declaration or a generic argument."
        end
      end
      emit(group, "#", doc, line)
      docs = {}
    elseif line:match("^# ") and not line:match("^# [%s=-]+$") then
      docs[#docs + 1] = line:sub(3)
    else
      docs = {}
    end
    i = i + 1
  end
  for name, data in pairs(groups) do
    write(out .. name .. ".bend", data)
  end
end

---C-style documentation immediately above a declaration. Keep paragraph
---breaks and examples, discard source attribution from the API summary.
---@param rows string[]
---@param i integer
local function above(rows, i)
  local doc = {}
  i = i - 1
  if i > 0 and rows[i]:match("%*/%s*$") then
    repeat
      local line =
        clean(rows[i]):gsub("%*/$", ""):gsub("^/%*+", ""):gsub("^%*%s?", "")
      if not line:match("^@copyright") then table.insert(doc, 1, line) end
      if rows[i]:find("/*", 1, true) then break end
      i = i - 1
    until i == 0
  else
    while i > 0 and rows[i]:match("^%s*///") do
      table.insert(doc, 1, (rows[i]:gsub("^%s*/// ?", "")))
      i = i - 1
    end
  end
  return clean(table.concat(doc, "\n"))
end

---Select a usable description or the supplied fallback.
---@param doc string
---@param fallback string
local function purpose(doc, fallback)
  if not doc:match("%a") or doc:sub(1, 1) == "@" then
    doc = clean(fallback .. "\n" .. doc)
  end
  return doc
end

---Read Blade native registrations from the virtual machine source.
---@param root string
---@param out string|table
local function blade_native(root, out)
  local vm = gen.read(root .. "/src/vm.c")
  local methods = {}
  for kind, name in vm:gmatch("\n  DEFINE_([A-Z_]+)%(([%w_]+)%)") do
    local owner = kind:match("^(%u+)_METHOD$") or "native"
    methods[owner] = methods[owner] or {}
    methods[owner][name] = true
  end
  for owner, items in pairs(methods) do
    local file = owner == "STRING" and "bstring" or owner:lower()
    local source = gen.read(root .. "/src/" .. file .. ".c")
    if owner == "native" then
      source = source
        .. "\n"
        .. gen.read(root .. "/src/file.c")
        .. "\n"
        .. gen.read(root .. "/src/bytes.c")
    end
    local rows, data = lines(source), {}
    local indent = ""
    if owner ~= "native" then
      emit(
        data,
        "/**",
        "Methods available on `"
          .. file:gsub("^bstring$", "string")
          .. "` values. */",
        "class " .. owner:lower() .. " {"
      )
      indent = "  "
    end
    for i, line in ipairs(rows) do
      local name = line:match(
        "^DECLARE_"
          .. (owner == "native" and "NATIVE" or owner .. "_METHOD")
          .. "%(([%w_]+)%)"
      )
      if name and items[name] then
        items[name] = nil
        local doc = above(rows, i)
        local args = doc:match("^[^(\n]*(%b())")
        if args then doc = clean(doc:gsub("^[^\n]+", "", 1)) end
        local body = source:match("DECLARE_[%u_]+%(" .. name .. "%)%s*{(.-)\n}")
          or ""
        local count = body:match("ENFORCE_ARG_COUNT%([^,]+,%s*(%d+)")
        if not args then
          local params = {}
          for n = 1, tonumber(count) or 0 do
            local typ = body:match(
              "ENFORCE_ARG_TYPE%([^,]+,%s*" .. (n - 1) .. ",%s*IS_(%u+)"
            )
            params[n] = (typ or "value"):lower()
              .. (tonumber(count) > 1 and n or "")
          end
          args = count and "(" .. table.concat(params, ", ") .. ")" or "(...)"
        end
        local usage = (owner == "native" and "" or "value.") .. name .. args
        local result = body:match("RETURN_(%u+)%(")
        local summary = purpose(
          doc,
          "Use `"
            .. usage
            .. "`."
            .. (result and " Returns `" .. result:lower() .. "`." or "")
        )
        data[#data + 1] = indent
          .. "/**\n"
          .. describe(" *", summary, indent)
          .. "\n"
          .. indent
          .. " */\n"
          .. indent
          .. (owner == "native" and "def " or "")
          .. name
          .. args
          .. " {}"
      end
    end
    assert(
      not next(items),
      owner .. ": " .. table.concat(gen.keys(items), ", ")
    )
    if indent ~= "" then data[#data + 1] = "}" end
    write(out .. "runtime/" .. owner:lower() .. ".b", data)
  end
end

---Combine Blade's native and source-level declarations.
---@param root string
---@param out string|table
function sources.blade(root, out)
  blade_native(root, out)
  each(root .. "/libs", ".b", function(path, source)
    local module = path:sub(1, -3):gsub("/index$", ""):gsub("/", ".")
    local rows, data = lines(source), {}
    local in_class = false
    ---End the preceding class before emitting a new declaration.
    local function close()
      if in_class then
        data[#data + 1] = "}"
        in_class = false
      end
    end
    for i, line in ipairs(rows) do
      if line:match("^}") then close() end
      local indent = in_class and "  " or ""
      local declaration = line:match("^" .. indent .. "([%w_].*)")
      if declaration then
        local head = in_class and declaration:gsub("^static ", "")
          or declaration
        local kind, name = head:match("^(%a+) ([%a][%w_]*)")
        local method = head:match("^([%a][%w_]*)%s*%(")
        if
          in_class
          and method
          and not ({ ["if"] = 1, ["for"] = 1, ["while"] = 1 })[method]
        then
          kind, name = "method", method
        end
        if
          name
          and (
            kind == "def"
            or kind == "var"
            or kind == "class"
            or kind == "method"
          )
        then
          local doc = above(rows, i)
          local signature = kind .. " " .. name
          if kind == "var" and declaration:match("^static ") then
            signature = "static " .. signature
          end
          local usage = module:match("([^.]+)$") .. "." .. name
          if kind == "def" or kind == "method" then
            local j = i
            while
              not declaration:match("%b()")
              and rows[j + 1]
              and j < i + 20
            do
              j = j + 1
              declaration = declaration .. " " .. clean(rows[j])
            end
            local args = assert(declaration:match("%b()"), path .. ":" .. i)
            signature = declaration:match("^(.-%b())"):gsub("%s+%(", "(", 1)
              .. " {}"
            usage = (in_class and "instance." .. name or usage) .. args
          elseif kind == "class" then
            signature = clean(declaration:match("^(.-){") or signature) .. " {"
            in_class = true
          end
          doc =
            purpose(doc, "Import `" .. module .. "` and use `" .. usage .. "`.")
          data[#data + 1] = indent
            .. "/**\n"
            .. describe(" *", doc, indent)
            .. "\n"
            .. indent
            .. " */\n"
            .. indent
            .. signature
        end
      end
    end
    close()
    if #data > 0 then
      table.insert(data, 1, "import " .. module)
      write(out .. path, data)
    end
  end)
end

---Join a multiline Buzz function signature.
---@param rows string[]
---@param i integer
---@param text string
local function buzz_function(rows, i, text)
  local j = i
  while
    not text:match("fun [%w_:<>]+%s*%b()")
    or text:match("!?>%s*$")
    or text:match(",%s*$")
    or (rows[j + 1] or ""):match("^%s*!>")
  do
    j = j + 1
    text = text .. " " .. clean(assert(rows[j], text))
  end
  local signature, tail = text:match("^(.-fun [%w_:<>]+%s*%b())(.*)")
  local result = tail:gsub("%s+{.*$", ""):match("^%s*>%s*([^!;]+)")
  if tail:match("^%s*>%s*{") then result = tail:match("^%s*>%s*(%b{}%??)") end
  local throws = tail:match("!>%s*([^;{]+)")
  if not result then result = tail:match("=>%s*mut%s+([%w_]+){") end
  return signature:gsub("%(%s+", "("):gsub("%s+%)", ")")
    .. (result and " > " .. clean(result) or "")
    .. ";",
    throws
end

---Collect exported Buzz objects, fields and functions by module.
---@param root string
---@param out string|table
function sources.buzz(root, out)
  each(root .. "/src/lib", ".buzz", function(path, source)
    local module = assert(source:match("namespace (%w+);"))
    local data, rows, aliases = {}, lines(source), {}
    for original, alias in source:gmatch("export (%w+) as (%w+);") do
      aliases[original] = alias
    end
    emit(
      data,
      "///",
      'Import `"buzz:'
        .. module
        .. '"` to access this namespace with `'
        .. module
        .. "\\`.",
      "namespace " .. module .. ";"
    )
    local owner, kind
    for i, line in ipairs(rows) do
      local decl = line:match("^export (.*)")
        or owner and line:match("^    (%S.*)")
      if owner and line:match("^}") then
        data[#data + 1] = "}"
        owner, kind = nil, nil
      elseif decl then
        local doc = above(rows, i)
        local container, name = decl:match("^(%w+)%S* ([%w_]+) {")
        local fun = decl:match("^.-fun ([%w_]+)")
        local indent = owner and "  " or ""
        local prefix = owner and "" or "export "
        if doc:find("@private", 1, true) then
          -- The implementation also exposes internal storage to the compiler.
        elseif container == "enum" or container == "object" then
          owner, kind = name, container
          emit(
            data,
            "///",
            purpose(
              doc,
              "Use `"
                .. module
                .. "\\"
                .. owner
                .. "` as a "
                .. kind
                .. " type."
            ),
            prefix .. kind .. " " .. owner .. " {"
          )
          if decl:find("{}", 1, true) then
            data[#data + 1] = "}"
            owner, kind = nil, nil
          end
        elseif fun then
          local signature, throws =
            buzz_function(rows, i, decl:gsub("^extern ", ""))
          local public = aliases[fun] or fun
          signature = signature:gsub("fun " .. fun, "fun " .. public)
          doc = purpose(
            doc,
            "Call `"
              .. (owner and owner .. "." or module .. "\\")
              .. public
              .. "`."
          )
          if throws then
            doc = doc .. "\nMay raise `" .. clean(throws) .. "`."
          end
          emit(data, "///", doc, prefix .. signature, indent)
        elseif decl:match("^final ") then
          local var = decl:match("^final (%w+)")
          local typ = decl:match(": (%w+)") or decl:match("= mut (%w+)")
          emit(
            data,
            "///",
            purpose(
              doc,
              "Read `"
                .. module
                .. "\\"
                .. var
                .. "` as a shared `"
                .. typ
                .. "` value."
            ),
            "export final " .. var .. ": " .. typ .. ";"
          )
        elseif kind == "object" and decl:match("^[%w_]+: ") then
          local field, typ = decl:match("^([%w_]+): ([^=]+)")
          emit(
            data,
            "///",
            purpose(
              doc,
              "Read `" .. field .. "` on a `" .. owner .. "` instance."
            ),
            field .. ": " .. clean(typ):gsub(",$", "") .. ",",
            indent
          )
        elseif kind == "enum" and decl:match("^[%w_]+") then
          local field = decl:match("^[%w_]+")
          emit(
            data,
            "///",
            purpose(
              doc,
              "Match `"
                .. owner
                .. "."
                .. field
                .. "` when handling `"
                .. module
                .. "\\"
                .. owner
                .. "`."
            ),
            field .. ",",
            indent
          )
        end
      end
    end
    write(out .. path, data)
  end)
end

---Gather consecutive documentation lines above a declaration.
---@param rows string[]
---@param i integer
---@param prefix string
local function preceding(rows, i, prefix)
  local doc = {}
  i = i - 1
  while i > 0 and clean(rows[i]):sub(1, #prefix) == prefix do
    table.insert(doc, 1, clean(clean(rows[i]):sub(#prefix + 1)))
    i = i - 1
  end
  return clean(table.concat(doc, "\n"))
end

---Read declarations from Carbon's core library.
---@param root string
---@param out string|table
function sources.carbon(root, out)
  each(root .. "/core", ".carbon", function(path, source)
    if path:match("%.impl%.carbon$") then return end
    local rows, data, owner = lines(source), {}
    for i, line in ipairs(rows) do
      local kind, name = line:gsub("^abstract ", ""):match("^(%a+) ([%w_.]+)")
      local doc = preceding(rows, i, "//")
      if doc:find("TODO", 1, true) then doc = "" end
      if owner and line:match("^}") then
        data[#data + 1] = "}"
        owner = nil
      elseif kind == "namespace" then
        emit(
          data,
          "//",
          purpose(doc, "Qualify the C++ interop types with `" .. name .. ".`."),
          line
        )
      elseif kind == "class" or kind == "interface" or kind == "constraint" then
        owner = name
        local head = assert(line:match("^(.-){"), line)
        emit(
          data,
          "//",
          purpose(
            doc,
            "Use `" .. clean(head) .. "` from the implicit Core prelude."
          ),
          head .. "{"
        )
        if line:find("}", 1, true) then
          if line:match("fn Op%(%)") then
            emit(
              data,
              "//",
              "Produce the default value of this type.",
              "fn Op() -> Self;",
              "  "
            )
          end
          data[#data + 1] = "}"
          owner = nil
        end
      elseif kind == "alias" then
        emit(
          data,
          "//",
          purpose(
            doc,
            "Built-in type alias supplied by the Core prelude. Use `"
              .. name
              .. "` in a type position."
          ),
          line
        )
      elseif kind == "fn" or owner and line:match("^  fn ") then
        local signature = clean(line):gsub("%s*[={;].*$", "")
        local fn = signature:match("^fn ([%w_]+)")
        local usage = (owner or "Core") .. "." .. fn
        local result = signature:match("%-> (.*)")
        local summary = "Call `"
          .. usage
          .. "`"
          .. (
            result and " to obtain `" .. result .. "`."
            or " for its side effects."
          )
        if path == "io.carbon" then
          summary = ({
            Print = "Write an integer to standard output, for example `Core.Print(42)`.",
            PrintChar = "Write a character and return the result of the output operation.",
            PrintStr = "Write the supplied string to standard output.",
            ReadChar = "Read the next character. Compare the result with `Core.EOF()` before conversion.",
            EOF = "Return the end-of-input sentinel used by `Core.ReadChar()`.",
          })[fn] or summary
        end
        if fn == "Get" and owner == "Optional" then
          summary =
            "Return the contained value. Check `HasValue()` before calling this method."
        end
        if fn == "HasValue" then
          summary =
            "Test whether the optional contains a value before calling `Get()`."
        end
        if fn == "Size" and owner == "String" then
          summary =
            "Return the size of the string in bytes. Use the result to bound byte indices."
        end
        if fn == "Op" then
          summary = "Implement the `" .. owner .. "` operation for this type."
        end
        emit(
          data,
          "//",
          purpose(doc, summary),
          signature .. ";",
          owner and "  " or ""
        )
      elseif owner and line:match("^  let ") then
        emit(
          data,
          "//",
          purpose(doc, "Associated type required by `" .. owner .. "`."),
          clean(line),
          "  "
        )
      end
    end
    if #data > 0 then
      if path == "io.carbon" then
        table.insert(data, 1, 'import Core library "io";')
      end
      write(out .. path, data)
    end
  end)
end

---Since CUE 0.18 the pkg.cue files are the public interfaces tested by
---the SDK against each Go registration. Keep validator alternatives intact.
---@param root string
---@param out string|table
function sources.cue(root, out)
  each(root .. "/pkg", "pkg.cue", function(path, source)
    local module = assert(path:match("^(.-)/pkg%.cue$"))
    local rows, data, owner = lines(source), {}
    for i, line in ipairs(rows) do
      local name = line:match("^package ([%w_]+)")
      local doc = preceding(rows, i, "//")
      if name then
        emit(
          data,
          "//",
          purpose(
            doc,
            "The "
              .. name
              .. " package provides constraints and definitions from `"
              .. module
              .. "`."
          )
            .. '\nImport with `import "'
            .. module
            .. '"`.',
          line
        )
      elseif line == "}" and owner then
        owner = nil
        data[#data + 1] = "}"
      else
        local field, value = line:match("^([#%a_][%w_]*)%??:%s*(.+)$")
        if not field and owner then
          field, value = line:match("^\t([#%a_][%w_]*)%??:%s*(.+)$")
        end
        if field then
          local summary = "Use `"
            .. (owner or module:match("[^/]+$"))
            .. "."
            .. field
            .. "`"
          if value ~= "{" then
            summary = summary .. " with the constraint `" .. value .. "`"
          end
          emit(
            data,
            "//",
            purpose(doc, summary .. "."),
            clean(line),
            owner and "  " or ""
          )
          if value == "{" and not owner then owner = field end
        end
      end
    end
    write(out .. module .. ".cue", data)
  end)
end

---Normalize the text of a Dart documentation fragment.
---@param html string
local function dart_plain(html)
  return compact(
    (
      html
        :gsub("<.->", "")
        :gsub("&lt;", "<")
        :gsub("&gt;", ">")
        :gsub("&amp;", "&")
        :gsub("&quot;", '"')
        :gsub("&#39;", "'")
        :gsub("&nbsp;", " ")
        :gsub(" ", " ")
    )
  )
end

---Find the Dart description associated with a declaration.
---@param html string
---@param item table
---@param fallback string
local function dart_doc(html, item, fallback)
  local desc = html:match('<section class="desc markdown">(.-)</section>') or ""
  local doc = {}
  for p in desc:gmatch("<p>(.-)</p>") do
    local text = dart_plain(p:gsub("</?code>", "`"))
    if #text > 0 then doc[#doc + 1] = text end
    if #doc == 2 then break end
  end
  if #doc == 0 and item.desc and item.desc ~= "" then doc[1] = item.desc end
  local example = desc:match("<pre><code[^>]*>(.-)</code></pre>")
  if example and #example < 400 then
    doc[#doc + 1] = "```dart\n"
      .. clean(
        example
          :gsub("&lt;", "<")
          :gsub("&gt;", ">")
          :gsub("&amp;", "&")
          :gsub("&#39;", "'")
          :gsub("&quot;", '"')
      )
      .. "\n```"
  end
  local version = html:match("@Since%.new%(&quot;([%d.]+)&quot;%)")
  if version then doc[#doc + 1] = "Available since Dart " .. version .. "." end
  return purpose(table.concat(doc, "\n\n"), fallback)
end

local dart_types =
  { [3] = "class", [5] = "enum", [6] = "extension", [7] = "extension type" }

---Recover the documented signature and its containing type.
---@param item table
---@param html string
---@param owner? string
local function dart_signature(item, html, owner)
  local kind, name = item.kind, item.name
  local decl = html:match(
    '<section class="multi%-line%-signature">(.-)</section>'
  ) or ""
  decl = decl:gsub('<ol class="annotation%-list">.-</ol>', "")
  local line = dart_plain(decl)
  local crumb = html:match('<li class="self%-crumb">(.-)</li>') or ""
  local static = crumb:find(" static ", 1, true) and "static " or ""
  if kind == 2 then
    local parameters = assert(line:match("(%b())"), line)
    return name:gsub("%.new$", "")
      .. parameters:gsub("^%( ", "("):gsub(" %)$", ")")
      .. ";"
  elseif kind == 21 then
    return "typedef "
      .. name
      .. " = "
      .. (line:match("= (.*)$") or "dynamic")
      .. ";"
  end
  local prefix, suffix =
    decl:match('^(.-)<span class="name [^"]*">.-</span>(.*)$')
  local result = dart_plain(prefix or "")
    :gsub(" get$", "")
    :gsub(" set$", "")
    :gsub(" const$", "")
  if result == "" then result = "dynamic" end
  if kind == 10 or kind == 8 then
    local args = dart_plain(suffix or ""):match("(%b())")
    if not args then args = assert(line:match("(%b())"), item.href) end
    local generic = dart_plain(suffix or ""):match("^(%b<>)") or ""
    return static
      .. result
      .. " "
      .. name
      .. generic
      .. args:gsub("^%( ", "("):gsub(" %)$", ")")
      .. ";"
  end
  if kind == 1 or kind == 19 then
    return (owner and "static " or "")
      .. "const "
      .. result
      .. " "
      .. name
      .. ";"
  end
  return static .. result .. " " .. name .. ";"
end

---Build Dart library interfaces from the SDK documentation index.
---@param root string
---@param out string|table
function sources.dart(root, out)
  local index =
    assert(require("core.json").decode(gen.read(root .. "/index.json")))
  local groups, files = {}, {}
  for _, item in ipairs(index) do
    local lib = item.qualifiedName:match("^(dart:[%w_]+)")
    local path = lib:sub(6)
    local kind = dart_types[item.kind]
    local parent = item.enclosedBy
    local owner = parent and parent.kind ~= 9 and parent.name or nil
    local file = path
      .. "/"
      .. (kind and item.name or owner or "_library")
      .. ".dart"
    local group = groups[file] or { lib = lib, items = {} }
    groups[file] = group
    if kind then
      group.container = item
    else
      group.items[#group.items + 1] = item
    end
  end
  local count = 0
  for _, file in ipairs(gen.keys(groups)) do
    local group = groups[file]
    local data, owner = {}, group.container and group.container.name
    local lib = group.lib
    if lib ~= "dart:core" then data[1] = "import '" .. lib .. "';" end
    if owner then
      local item = group.container
      local html = gen.read(root .. "/" .. item.href)
      local relation = html:match("<dt>Inheritance</dt>(.-)</dd>") or ""
      local interfaces = html:match("<dt>Implemented types</dt>(.-)</dd>") or ""
      local base
      for parent in relation:gmatch('class.html">([%w_]+)') do
        base = parent
      end
      local kind = dart_types[item.kind]
      local declaration = kind .. " " .. owner
      local implements = {}
      for parent in interfaces:gmatch("<li><a [^>]*>([%w_]+)") do
        implements[#implements + 1] = parent
      end
      if kind == "class" and base and base ~= owner and base ~= "Object" then
        declaration = declaration .. " extends " .. base
      end
      if #implements > 0 and kind == "class" then
        declaration = declaration
          .. " implements "
          .. table.concat(implements, ", ")
      end
      local doc = dart_doc(
        html,
        item,
        "Use `" .. owner .. "` from `" .. lib .. "` as a " .. kind .. " type."
      )
      emit(data, "///", doc, declaration .. " {")
      count = count + 1
    end
    for _, item in ipairs(group.items) do
      local html = gen.read(
        root .. "/" .. item.href .. (item.kind == 9 and "index.html" or "")
      )
      if item.kind == 9 then
        table.insert(
          data,
          1,
          describe(
            "///",
            dart_doc(html, item, "Dart SDK library `" .. lib .. "`.")
          )
            .. "\nlibrary "
            .. lib:sub(6)
            .. ";"
        )
      else
        local signature = dart_signature(item, html, owner)
        local summary = "Declared by `" .. lib .. "`. Use `" .. signature .. "`"
        if owner then summary = summary .. " on `" .. owner .. "`" end
        local doc = dart_doc(html, item, summary .. ".")
        emit(data, "///", doc, signature, owner and "  " or "")
      end
      count = count + 1
    end
    if owner then data[#data + 1] = "}" end
    local lower = file:lower()
    if files[lower] then file = file:gsub("%.dart$", "_type.dart") end
    assert(not files[file:lower()], file)
    files[file:lower()] = true
    write(out .. file, data)
  end
  assert(count == #index)
  print(count .. " Dart SDK entries")
end

---Collect public Fennel functions and their documentation.
---@param root string
---@param out string|table
function sources.fennel(root, out)
  local path = root .. "/src/fennel/"
  local known = {}
  for name in gen.read(out .. "builtins.api"):gmatch("@function ([^%(]+)") do
    known[name] = true
  end
  ---Add a documented form once, skipping previously collected built-ins.
  ---@param data string[]
  ---@param name string
  ---@param args string
  ---@param doc? string
  local function form(data, name, args, doc)
    if known[name] or not doc then return end
    known[name] = true
    local params = args:sub(2, -2):gsub('[:"]', ""):gsub("%s+", ", ")
    if name == "macros" then params = "macro-table" end
    doc = doc:gsub("\\n", " ")
    emit(
      data,
      "---",
      compact(doc):gsub('\\"', '"'),
      "---@function " .. name .. "(" .. params .. ")\n---@return macro"
    )
  end
  local special = {}
  local text = gen.read(path .. "specials.fnl")
  for name, args, doc in
    text:gmatch('%(doc%-special ([^%s]+)%s+(%b[])%s*"(.-)"[%s%)]')
  do
    local literal = name:match('^"(.*)"$') or name:match("^:(.+)$")
    if literal then form(special, literal, args, doc) end
  end
  -- Operators are registered through helpers. The doc-special argument
  -- in those helpers is a variable, not the public spelling.
  local operators = {
    ["+"] = "Add the operands. For example, `(+ 1 2 3)` returns 6.",
    ["-"] = "Negate a single operand or subtract later operands from the first.",
    ["*"] = "Multiply the operands. For example, `(* 2 3 4)` returns 24.",
    ["/"] = "Divide the first operand by the rest. `(/ x)` returns the reciprocal.",
    ["//"] = "Divide and round down. Requires a Lua target with floor division.",
    ["%"] = "Return the remainder after floor division. `(% 5 2)` returns 1.",
    ["^"] = "Raise a base to a power. For example, `(^ 2 3)` returns 8.",
    ["<"] = "Test that the arguments are strictly increasing.",
    [">"] = "Test that the arguments are strictly decreasing.",
    ["<="] = "Test that each argument is at most the next one.",
    [">="] = "Test that each argument is at least the next one.",
    ["="] = "Test whether all operands are equal. Use `(= x y)` to compare two values.",
    ["not="] = "Return true if any two adjacent arguments differ.",
  }
  for kind, token in text:gmatch("%(define%-(%w+)%-special ([^%s%)]+)") do
    local name = token:match('^"(.*)"$') or token:match("^:(.+)$")
    if name and (kind == "arithmetic" or kind == "comparator") then
      form(special, name, "[a b ...]", operators[name])
    end
  end
  write(out .. "specials.api", special)
  for _, file in ipairs({ "macros", "match" }) do
    local source = gen.read(path .. file .. ".fnl")
    local data = {}
    for alias, name in
      (source:match(".*\n({:.*)$") or ""):gmatch(":([^%s]+) ([^%s}]+)")
    do
      local pattern = "%(fn "
        .. name:gsub("(%W)", "%%%1")
        .. ' (%b[])%s*"(.-)"\n'
      local args, doc = source:match(pattern)
      if args then form(data, alias, args, doc) end
    end
    if #data > 0 then write(out .. file .. ".api", data) end
  end
end

---Read the native API declarations used by Lobster.
---@param root string
---@param out string|table
function sources.lobster(root, out)
  local source = gen.read(root .. "/docs/builtin_functions_reference.html")
  for module, section in
    (source:gsub("<h3>", "\n@module<h3>") .. "\n@module"):gmatch(
      "<h3>([%w_]+)</h3>(.-)\n@module"
    )
  do
    local data = {}
    for name, tail, summary in
      section:gmatch('<tt><b>([^<]+)</b>(.-)</tt></td><td class="a">(.-)</td>')
    do
      local args, result = dart_plain(tail):match("^(%b())(.*)$")
      if args and name:match("^[%w_.]+$") then
        local doc = dart_plain(summary)
        local ret = result:gsub("^%s*%->%s*", "")
        emit(
          data,
          "//",
          purpose(
            doc,
            "Call `" .. name .. args .. "` from the " .. module .. " built-ins."
          ),
          "def " .. name .. args .. (ret ~= "" and " -> " .. ret or "") .. ":"
        )
      end
    end
    if #data > 0 then write(out .. module .. ".lobster", data) end
  end
end

local tau_notes = {
  ["strings.Contains"] = "Check whether `sub` occurs as a contiguous substring of `str`.",
  ["strings.ContainsAny"] = "Test whether at least one character from `chars` occurs in `str`.",
  ["strings.Count"] = "Count non-overlapping occurrences of `sub`.",
  ["strings.Cut"] = "Split once at the separator. Inspect `Found` before using the `Before` and `After` fields.",
  ["strings.Split"] = 'Split text at every separator. For example, `strings.Split("a,b", ",")` returns two strings.',
  ["strings.Join"] = "Insert a separator between successive string elements. The original list is unchanged.",
  ["strings.Index"] = "Find the byte offset of the first match. Check for a negative result before slicing.",
  ["strings.TrimSpace"] = "Remove leading and trailing whitespace. Interior spaces are preserved.",
}

---Group Tau standard library declarations by module.
---@param root string
---@param out string|table
function sources.tau(root, out)
  each(root .. "/stdlib", ".tau", function(path, source)
    if path:match("_test%.tau$") then return end
    local module = assert(path:match("^(.+)/[^/]+$"))
    local rows, data = lines(source), {}
    local pkg = module:match("[^/]+$")
    for i, line in ipairs(rows) do
      local name, args = line:match("^([A-Z][%w_]*) = fn(%b())")
      local constant, value = line:match("^([A-Z][%w_]*) = ([%d%.]+)$")
      if name or constant then
        local doc = preceding(rows, i, "#")
        if #data == 0 then
          emit(
            data,
            "#",
            "Import `"
              .. module
              .. "` and use `"
              .. pkg
              .. ".` to access its exports.",
            pkg .. ' = import("' .. module .. '")'
          )
        end
        local summary = tau_notes[pkg .. "." .. (name or constant)]
          or purpose(
            doc,
            "Use `"
              .. pkg
              .. "."
              .. (name or constant)
              .. (args or "")
              .. "` after importing `"
              .. module
              .. "`."
          )
        emit(
          data,
          "#",
          summary,
          name and name .. " = fn" .. args .. " {}"
            or constant .. " = " .. value
        )
      end
    end
    if #data > 0 then write(out .. path, data) end
  end)
end

---Extract Umka declarations from its standard library source.
---@param root string
---@param out string|table
function sources.umka(root, out)
  local language = gen.read(root .. "/doc/lang.md")
  local intrinsics =
    assert(language:match("#### Built%-in functions(.-)\n### Primary"))
  local source = "## Library: `intrinsics.um`\n"
    .. intrinsics
    .. "\n"
    .. gen.read(root .. "/doc/lib.md")
    .. "\n## End\n"
  source = source:gsub("```[ \t]+\n", "```\n")
  for module, body in
    (source:gsub("\n## ", "\n@library## ")):gmatch(
      "## [^\n]-`([%w_]+)%.um`(.-)\n@library"
    )
  do
    local data = {}
    local pos = 1
    while true do
      local first, last, code = body:find("```\n(.-)\n```", pos)
      if not first then break end
      pos = last + 1
      local nextblock = body:find("```", pos, true) or #body + 1
      local following = clean(body:sub(pos, nextblock - 1))
      local after = following:match("^[^\n]*")
      for line in code:gmatch("[^\n]+") do
        local receiver, name, args, ret =
          line:match("^fn (%b()) ([%w_]+)%*?%s*(%b())(.*)$")
        if not name then
          name, args, ret = line:match("^fn ([%w_]+)%*?%s*(%b())(.*)$")
        end
        local kind, typeref, base = line:match("^(%w+) ([%w_]+)%* = (.+)")
        if
          name and not ret:match("{%s*$")
          or kind == "type"
          or kind == "const"
        then
          local decl
          if name then
            decl = "fn "
              .. (receiver and receiver .. " " or "")
              .. name
              .. (module ~= "intrinsics" and "*" or "")
              .. args
              .. clean(ret:gsub("//.*$", ""))
          else
            decl = kind .. " " .. typeref .. "* = " .. base:gsub(" {$", " {}")
          end
          local inline = line:match("//%s*(.-)%s*$")
          local number = inline and inline:match("^%((%d+)%)$")
          local detail = inline or after
          if number then
            detail =
              assert(following:match("%(" .. number .. "%)%s*([^\n]+)"), line)
          end
          if detail:match("^#") then detail = "" end
          if typeref == "pi" then
            detail =
              "The ratio of a circle's circumference to its diameter. Multiply by two for a full turn in radians."
          elseif typeref == "randMax" then
            detail =
              "Largest integer returned by the standard pseudo-random number generator."
          end
          local summary = purpose(
            detail,
            "Use `" .. (name or typeref) .. "` in the " .. module .. " API."
          )
          local fields = code:match("struct {\n(.-)\n}")
          if fields and kind == "type" then
            emit(data, "//", summary, (decl:gsub(" {}$", " {")))
            for names, field_type in fields:gmatch("([%w_, ]+): ([^\n]+)") do
              for field in names:gmatch("[%w_]+") do
                local meaning = {
                  code = "Error code. Zero indicates success.",
                  msg = "Diagnostic message for the caller.",
                  sender = "Value identifying the error source.",
                  trace = "Stack of call sites recorded for this error.",
                  func = "Function containing the call.",
                  file = "Path of the source file.",
                  line = "Source line at this call.",
                  isDST = "Whether daylight saving time is in effect.",
                }
                emit(
                  data,
                  "//",
                  meaning[field]
                    or "Calendar component `"
                      .. field
                      .. "` of this date and time.",
                  field .. ": " .. field_type,
                  "    "
                )
              end
            end
            data[#data + 1] = "}"
          elseif kind == "type" and base:match("^enum") then
            emit(data, "//", summary, (decl:gsub(" {}$", " {")))
            for member, value, note in
              code:gmatch("([%w_]+)%s*=%s*(%d+)%s*//%s*([^\n]+)")
            do
              emit(data, "//", note, member .. " = " .. value, "    ")
            end
            data[#data + 1] = "}"
          else
            emit(data, "//", summary, decl)
          end
        end
      end
    end
    if #data > 0 then write(out .. module .. ".um", data) end
  end
end

---Read the Nelua library's documented API.
---@param root string
---@param out string|table
function sources.nelua(root, out)
  local text = gen.read(root .. "/docs/pages/libraries.md"):gsub("\r", "")
  local total = 0
  local blocks = {}
  local pkg
  for line in (text .. "\n"):gmatch("([^\n]*)\n") do
    local name = line:match("^## ([%w_.]+)$")
    if name then
      pkg = name
      blocks[pkg] = {}
    elseif pkg then
      table.insert(blocks[pkg], line)
    end
  end
  for module, rows in pairs(blocks) do
    local data = {}
    if module ~= "builtins" then data[1] = "require '" .. module .. "'" end
    local section = "\n" .. table.concat(rows, "\n") .. "\n### "
    local start = 1
    while true do
      local _, last, label = section:find("\n### ([%w_.:]+)\n", start)
      if not label then break end
      start = assert(section:find("\n### ", last + 1, true))
      local block = section:sub(last + 1, start - 1)
      local signature, comment = block:match("^%s*```nelua\n(.-)\n```%s*(.+)")
      assert(signature, label)
      signature = compact(signature:gsub("@record%b{}", "@record{}")):gsub(
        "%)%s*:%s*",
        "): "
      )
      comment = clean(comment:gsub("{:.-}", ""))
      local detail = comment:match("^(.-)\n\n") or comment
      local rest = comment:match("^.-\n\n(.-)\n\n")
      if rest and not rest:find("```") and #rest < 300 then
        detail = detail .. "\n\n" .. rest
      end
      emit(data, "---", detail, signature)
      total = total + 1
    end
    write(out .. "reference/" .. module:gsub("%.", "/") .. ".nelua", data)
  end
  assert(total == 422, "Unexpected Nelua library inventory: " .. total)
end

---Collect distinct GLSL built-in declarations.
---@param root string
---@param out string|table
function sources.glsl(root, out)
  local seen = {}
  each(root .. "/gl4", ".xml", function(path, xml)
    local stem = path:match("^([%w_]+)%.xml$")
    if not stem or stem:match("^gl[A-Z]") then return end
    local body = {}
    local desc = xml:match('<refsect1 xml:id="description">(.-)</refsect1>')
      or ""
    local purpose = dart_plain(xml:match("<refpurpose>(.-)</refpurpose>") or "")
    local summary =
      dart_plain(desc:match("<para>(.-)</para>") or ""):gsub("%$", "")
    if #summary < 12 or #summary > 720 then summary = purpose end
    if summary == "" then return end
    ---Emit each distinct signature once.
    ---@param signature string
    local function declare(signature)
      if not seen[signature] then
        seen[signature] = true
        emit(
          body,
          "///",
          summary
            .. "\n[GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/"
            .. stem
            .. ".xhtml)",
          signature .. ";"
        )
      end
    end
    for function_xml in xml:gmatch("<funcprototype[^>]*>(.-)</funcprototype>") do
      local prefix =
        dart_plain(function_xml:match("<funcdef>(.-)</funcdef>") or "")
      local args = {}
      for arg in function_xml:gmatch("<paramdef>(.-)</paramdef>") do
        args[#args + 1] = dart_plain(arg)
      end
      if prefix ~= "" then
        declare(prefix .. "(" .. table.concat(args, ", ") .. ")")
      end
    end
    for field in xml:gmatch("<fieldsynopsis>(.-)</fieldsynopsis>") do
      local name = field:match("<varname>([%w_]+)</varname>")
      local typename = field:match("<type>([%w_]+)</type>")
      if name and typename then declare(typename .. " " .. name) end
    end
    if #body > 0 then write(out .. "reference/" .. stem .. ".glsl", body) end
  end)
  return [[
Declaration summaries adapted from the OpenGL 4 Reference Pages.
Copyright 2006-2024 Khronos Group. Each entry links to its source.
The original XML has been condensed to signatures and documentation for
editor use. Distributed under the Open Publication License, version 1.0,
8 June 1999, https://opencontent.org/openpub/.
https://github.com/KhronosGroup/OpenGL-Refpages/tree/main/gl4
]]
end

local hlsl_notes = {
  Sample = "Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.",
  SampleLevel = "Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.",
  SampleBias = "Add the supplied bias to the computed mip level before sampling.",
  SampleGrad = "Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.",
  SampleCmp = "Compare the sampled values with a reference using the comparison sampler, then filter the results.",
  Load = "Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.",
  Store = "Write data to the specified resource address. Use the matching Load operation to retrieve it.",
  GetDimensions = "Write resource dimensions into output parameters. For mipmapped textures select the level first.",
  Gather = "Read the selected component from four neighboring texels in one operation.",
}

---Normalize shader type spellings for signature generation.
---@param s string
local function shader_types(s)
  return compact(
    s:gsub("%$match%b<>%s*", "")
      :gsub("%$classT", "T")
      :gsub("%$funcT", "T")
      :gsub("%$type(%d+)", "T%1")
      :gsub("void<4>", "T4")
      :gsub("(%w+)<(%d)>", "%1%2")
      :gsub("<>", "")
      :gsub("any_sampler", "SamplerState")
      :gsub("uint_only", "uint")
  )
end

---Pair HLSL intrinsics with their usage descriptions.
---@param root string
---@param out string|table
function sources.hlsl(root, out)
  local summary = {}
  for label, text, version in
    gen
      .read(root .. "/overview.md")
      :gmatch("|%s*%[%*%*([%w_]+)%*%*%]%b()%s*|([^|]+)|([^|\n]+)|")
  do
    summary[label:lower()] = clean(text)
      .. " Minimum shader model: "
      .. clean(version)
      .. "."
  end
  local source =
    gen.read(root .. "/utils/hct/gen_intrin_main.txt"):gsub("//[^\n]*", "")
  for namespace, body in source:gmatch("namespace%s+([%w_]+)%s*{(.-)}") do
    local data = {}
    local owner = namespace:match("^(.-)Methods$")
    if owner then
      emit(
        data,
        "///",
        "HLSL resource type `"
          .. owner
          .. "`. Access these operations on a bound resource.",
        "class " .. owner .. " {"
      )
    end
    for output, name, inputs in
      body:gmatch("([^%s;]+)%s*%[%[[^%]]*%]%]%s*([%w_]+)%s*(%b())")
    do
      local label = (owner and owner .. "." or "") .. name
      local args = shader_types(inputs)
      local result = shader_types(output)
      local desc = hlsl_notes[name]
        or summary[name:lower()]
        or hlsl_notes[name:match("^Gather")]
      if not desc then
        desc = "Use `"
          .. label
          .. args
          .. "`"
          .. (
            result == "void" and " for its side effects."
            or " to obtain `" .. result .. "`."
          )
      end
      if result == "T4" and name:match("^Gather") then
        desc = desc
          .. " Returns four samples of the selected resource component."
      elseif result:match("^T%d$") then
        desc = desc .. " The result matches argument " .. result:sub(2) .. "."
      end
      emit(
        data,
        "///",
        desc,
        result .. " " .. name .. args .. ";",
        owner and "  " or ""
      )
    end
    if owner then data[#data + 1] = "}" end
    if #data > 0 then
      write(out .. "reference/" .. (owner or namespace) .. ".hlsl", data)
    end
  end
  return "Signatures adapted from Microsoft's DirectX Shader Compiler intrinsic table.\n"
    .. gen.read(root .. "/LICENSE.TXT")
    .. "\nSummaries adapted from Microsoft Learn, copyright Microsoft, under CC BY 4.0.\nhttps://learn.microsoft.com/windows/win32/direct3dhlsl/dx-graphics-hlsl-intrinsic-functions\n"
    .. gen.read(root .. "/doc.license")
end

-- Typst's public declarations use the func and elem attributes. Only
-- elements registered in a scope belong in the public interface.
local typst_names = {
  Dict = "dictionary",
  Str = "str",
  i64 = "int",
  f64 = "float",
  Dir = "direction",
  RootedPath = "path",
  Func = "function",
  usize = "int",
  NonZeroUsize = "int",
  u32 = "int",
  EcoString = "str",
  NoneValue = "none",
  DecNum = "decimal",
  Caseable = "value",
  CounterState = "array",
  Readable = "value",
  OutlineEntry = "outline.entry",
  SpotColorant = "colorant",
}

---Map a Typst implementation name to its public spelling.
---@param name string
local function typst_name(name)
  return typst_names[name]
    or name
      :gsub("Elem$", "")
      :gsub("^r#", "")
      :gsub("_$", "")
      :gsub("_", "-")
      :lower()
end

---Convert the documented result to an interface type.
---@param text string
local function typst_result(text)
  if not text then return "none" end
  local inner = text:match("^%w*Result<([%w_]+)>") or text
  local name = inner:match("^([%w_]+)")
  if not name then return "none" end
  if name == "Vec" then return "array" end
  if name == "Self" or name == "Option" or name:match("Result$") then
    return "value"
  end
  return typst_name(name)
end

---Recover positional and named arguments of a Typst call.
---@param body string
---@param element? boolean
local function typst_args(body, element)
  local args, opts = {}, {}
  for line in (body .. "\n"):gmatch("([^\n]*)\n") do
    local flags = line:match("^%s*#%[(.*)%]")
    if flags then
      opts[#opts + 1] = flags
    else
      local name = line:match("^%s*pub ([%w_]+):%s")
      if not element then
        name = line:match("^%s*([%w_]+):%s")
        -- Rust supplies the execution environment and the argument stream.
        if
          line:find("&mut Engine", 1, true)
          or line:find("&mut Args", 1, true)
          or line:find("Tracked<Context>", 1, true)
          or line:find(": Span,", 1, true)
        then
          name = nil
        end
      end
      if name then
        local attr = table.concat(opts, " ")
        if
          not attr:find("internal")
          and not attr:find("synthesized")
          and not attr:find("ghost")
        then
          local label = typst_name(name)
          if attr:find("variadic") then
            label = ".." .. label
          elseif
            attr:find("named")
            or element
              and not attr:find("required")
              and not attr:find("positional")
          then
            label = label .. ": " .. label
          end
          args[#args + 1] = label
        end
        opts = {}
      end
    end
  end
  return "(" .. table.concat(args, ", ") .. ")"
end

---Extract Typst elements and functions from the source tree.
---@param root string
---@param out string|table
function sources.typst(root, out)
  local src = root .. "/crates/typst-library/src"
  local exposed, groups = {}, {}
  each(src, ".rs", function(path, text)
    for name in text:gmatch("define_elem::<([%w_]+)>") do
      exposed[name] = true
    end
  end)
  each(src, ".rs", function(path, text)
    local rows = lines(text)
    local impl
    local unit = path:match("^([^/]+)") or "global"
    for i, line in ipairs(rows) do
      impl = line:match("^impl ([%w_]+) {") or impl
      local attr = line:match("^%s*#%[(%w+)")
      if attr == "func" or attr == "elem" then
        local j = i
        while rows[j] and not rows[j]:match("%]%s*$") do
          j = j + 1
        end
        local flags = table.concat(rows, " ", i, j)
        j = j + 1
        while rows[j] and rows[j]:match("^%s*#") do
          j = j + 1
        end
        local head = rows[j] or ""
        local raw = head:match("fn ([%w_]+)") or head:match("struct ([%w_]+)")
        local elem = attr == "elem"
        if
          raw
          and (not elem or exposed[raw])
          and not flags:find("internal")
        then
          local name = flags:match('name%s*=%s*"([^"]+)"') or typst_name(raw)
          local scope
          if line:match("^%s") and impl then
            scope = typst_name(impl)
          elseif path == "foundations/calc.rs" then
            scope = "calc"
          elseif unit == "math" then
            scope = "math"
          end
          if flags:find("constructor") and scope then
            name, scope = scope, nil
          end
          local stop = j
          while
            rows[stop]
            and not (
              elem and rows[stop] == "}"
              or not elem
                and rows[stop]:find(" {", 1, true)
                and not rows[stop]:match("^%s*[/#]")
            )
          do
            stop = stop + 1
          end
          if rows[stop] then
            local decl = table.concat(rows, "\n", j, stop)
            local body = elem and decl
              or decl:match("%((.*)%)%s*%-%>")
              or decl:match("%((.*)%)%s*{")
              or ""
            local result = elem and "content"
              or typst_result(decl:match("%)%s*%-%>%s*([^%s]+)"))
            local args = typst_args(body, elem)
            local docs = preceding(rows, i, "///")
            local summary = compact(docs:match("^(.-)\n\n") or docs):gsub(
              "%[`(.-)`%]%b()",
              "`%1`"
            )
            local example = docs:match("```example[^\n]*\n(.-)\n```")
            if #summary < 8 then
              summary = "Use `"
                .. (scope and scope .. "." or "")
                .. name
                .. args
                .. "` in Typst code."
            end
            if example and #example < 170 then
              summary = summary .. "\n```typst\n" .. example .. "\n```"
            end
            local file = scope and "members/" .. scope or "globals/" .. unit
            if not groups[file] then groups[file] = { owner = scope } end
            emit(
              groups[file],
              "///",
              summary,
              "#let " .. name .. args .. " = " .. result,
              scope and "  " or ""
            )
          end
        end
      end
    end
  end)
  for file, data in pairs(groups) do
    if data.owner then
      local owner = data.owner
      table.insert(
        data,
        1,
        "/// Typst operations available through `"
          .. owner
          .. ".`.\n#let "
          .. owner
          .. " = ("
      )
      data[#data + 1] = ")"
    end
    write(out .. "reference/" .. file .. ".typ", data)
  end
end

---Read the built-in Inno Setup declarations.
---@param root string
---@param out string|table
function sources.iss(root, out)
  local data = {}
  local document = gen.read(root .. "/ISHelp/isxfunc.xml")
  for group in document:gmatch("<category>(.-)</category>") do
    local category =
      compact(group:match("<description>(.-)</description>") or "Script")
    local filename = category:gsub("[^%w]+", "_")
    for fn in group:gmatch("<function>(.-)</function>") do
      local name = fn:match("<name>(.-)</name>")
      local doc = compact(
        (fn:match("<description>(.-)</description>") or "")
          :gsub("<.->", " ")
          :gsub("&lt;", "<")
          :gsub("&gt;", ">")
          :gsub("&amp;", "&")
      )
      for prototype in fn:gmatch("<prototype>(.-)</prototype>") do
        local text = compact(prototype)
        local kind, id, tail = text:match("^(%a+) ([%w_]+)(.*);$")
        if id and (kind == "procedure" or kind == "function") then
          if tail:sub(1, 1) ~= "(" then tail = "()" .. tail end
          if #doc < 4 then
            doc = "Call `"
              .. (name or id)
              .. "` from Pascal Script in the `[Code]` section."
          end
          data[filename] = data[filename] or {}
          emit(data[filename], "///", doc, kind .. " " .. id .. tail .. ";")
        end
      end
    end
  end
  for module, entries in pairs(data) do
    write(out .. "reference/" .. module .. ".iss", entries)
  end
  return "Modified for SLP from the Inno Setup Pascal Script reference.\n"
    .. gen.read(root .. "/license.txt")
end

---Collect Tcl command usage and descriptions.
---@param root string
---@param out string|table
function sources.tcl(root, out)
  local data = {}
  each(root .. "/doc", ".n", function(path, text)
    local title = text:match('%.SH "?NAME"?%s*\n([^\n]+)')
    if not title or path == "Tcl.n" then return end
    local name, description = title:match("^([%w_:]+)%s+\\%-%s+(.+)")
    if not name then return end
    local synopsis = text:match('%.SH "?SYNOPSIS"?%s*\n(.-)\n%.BE') or ""
    local signatures = {}
    for _, source in ipairs(lines(synopsis)) do
      local line = compact(
        source
          :gsub("\\f[%w]", "")
          :gsub("\\%-", "-")
          :gsub("\\&", "")
          :gsub("\\e", "\\")
      )
      local args = line:match("^" .. name .. "%s+(.+)$")
      if args and #args < 160 and not args:find("\\") then
        signatures[#signatures + 1] = "--- "
          .. description
          .. ". Use `"
          .. line
          .. "`.\n---@function "
          .. name
          .. "("
          .. args
          .. ")\n---@syntax "
          .. line
      end
    end
    if #signatures == 0 then
      signatures[1] = "--- "
        .. description
        .. ". See `"
        .. name
        .. "` in the Tcl command manual.\n---@function "
        .. name
        .. "()"
    end
    data[#data + 1] = table.concat(signatures, "\n\n")
  end)
  write(out .. "commands.api", data)
  return "Adapted from the Tcl 9.0 command manuals.\n"
    .. gen.read(root .. "/license.terms")
end

-- Some exported bindings in the runtime interface lack a doc block.
local rescript_help = {
  ["Array.lastIndexOfOpt"] = "Find the final index of a matching element. Return `None` if the array contains no match.",
  ["Int.compare"] = "Order two integers. For example, `Int.compare(2, 5)` returns the ordering for a smaller first argument.",
  ["Nullable.equal"] = "Test two nullable values. Supply a predicate for comparing two present values, such as `Int.equal`.",
  ["Nullable.compare"] = "Order two nullable values. Pass a comparison function such as `Int.compare` for non-null payloads.",
}

---Extract public interfaces from ReScript packages.
---@param root string
---@param out string|table
function sources.rescript(root, out)
  each(root .. "/packages/@rescript/runtime", ".resi", function(path, text)
    local owner = path:match("^Stdlib_([%w_]+)%.resi$")
    if not owner then return end
    local data = {}
    local labelled = text
      :gsub("([^\n]+)", function(line)
        local key = line:match("^external%s+([%w_]+):")
          or line:match("^let%s+([%w_]+):")
        local help = key and rescript_help[owner .. "." .. key]
        if help then return "/** " .. help .. " */\n" .. line end
      end)
      :gsub("/%*%*", "\n@doc/**")
    for raw, after in (labelled .. "\n@doc"):gmatch("/%*%*(.-)%*/(.-)\n@doc") do
      local name, signature = after:match("external%s+([%w_]+):%s*([^\n]+)")
      if not name then
        name, signature = after:match("let%s+([%w_]+):%s*([^\n]+)")
      end
      if name then
        local spec = compact(signature:gsub('%s+=%s+".-$', ""))
        local args, result = spec:match("^(%b())%s*=>%s*(.+)$")
        if not args then
          local one, res = spec:match("^([^=]+)%s*=>%s*(.+)$")
          if one then
            args, result = "(" .. clean(one) .. ")", res
          end
        end
        if args and result ~= "" and not result:match(",$") then
          local docs = clean(raw)
          local desc = compact(docs:match("^(.-)\n\n") or docs)
          if desc ~= "" then
            if #data == 0 then
              data[1] = "/** Use `"
                .. owner
                .. "` from the ReScript standard library. */\nmodule "
                .. owner
                .. ": {"
            end
            data[#data + 1] = "  /** "
              .. desc
              .. " */\n  let "
              .. name
              .. ": "
              .. args
              .. " => "
              .. result
          end
        end
      end
    end
    if #data > 0 then
      data[#data + 1] = "}"
      write(out .. "reference/" .. owner .. ".resi", data)
    end
  end)
  return gen.read(root .. "/LICENSE.MIT")
end

---Collect Hare declarations by module and remove duplicates.
---@param root string
---@param out string|table
function sources.hare(root, out)
  local modules, seen = {}, {}
  each(root, ".ha", function(path, text)
    local dir = path:match("^(.+)/[^/]+$")
    if
      not dir
      or dir:match("^cmd/")
      or dir:match("^scripts/")
      or path:match("test%.ha$")
    then
      return
    end
    local platform = dir:match("/([%+%-][^/]+)")
    local base = dir:gsub("/[%+%-][^/]+", "")
    local owner = base:match("[^/]+$")
    local module = base:gsub("/", "::")
    local rows = lines(text)
    for i, line in ipairs(rows) do
      if line:match("^export fn ") then
        local name, args, tail
        -- A default argument can itself contain an equals sign. Stop at
        -- the function body marker after the balanced parameter list.
        local decl = ""
        for j = i, math.min(i + 48, #rows) do
          decl = clean(decl .. " " .. rows[j]:gsub("//.*$", ""))
          name, args, tail = decl:match("^export fn ([%w_]+)(%b())%s+(.+)")
          if name and (tail:find(" =") or tail:match(";%s*$")) then break end
        end
        if name then
          local result =
            clean(tail:match("^(.-)%s+=") or tail:match("^(.-);$") or "")
          local summary = preceding(rows, i, "//")
          if name == "getdents" and summary:match("^TODO") then
            summary =
              "Read directory entries into the supplied buffer. Check the error result before using the number of bytes returned."
          end
          args = compact(args:gsub("^%(%s*", "("):gsub(",?%s*%)$", ")"))
          result = compact(result)
          local key = dir .. ":" .. name .. args .. result
          if not seen[key] and result ~= "" and #result < 200 then
            if not modules[dir] then
              modules[dir] = {
                "use " .. module .. ";",
                "// Import `"
                  .. module
                  .. "` to use these exported functions.\nexport namespace "
                  .. owner
                  .. " {",
              }
            end
            local docs = purpose(
              summary,
              "Use `"
                .. owner
                .. "::"
                .. name
                .. args
                .. "` after importing `"
                .. module
                .. "`. The result has type `"
                .. result
                .. "`."
            )
            docs = docs:gsub("%[%[([^%]]+)%]%]", "`%1`")
            if platform then
              docs = docs .. "\nBuild selector `" .. platform .. "`."
            end
            emit(
              modules[dir],
              "//",
              docs,
              "export fn " .. name .. args .. " " .. result .. ";",
              "  "
            )
            seen[key] = true
          end
        end
      end
    end
  end)
  for dir, data in pairs(modules) do
    data[#data + 1] = "}"
    write(out .. "reference/" .. dir .. "/module.ha", data)
  end
  return "Hare authors, https://harelang.org. Modified source interfaces under MPL 2.0.\n"
    .. gen.read(root .. "/COPYING")
end

---Convert Starlark reference entries into callable declarations.
---@param root string
---@param out string|table
function sources.starlark(root, out)
  local docs = assert(
    gen
      .read(root .. "/spec.md")
      :match("## Built%-in constants and functions\n(.-)\n## Grammar reference")
  )
  local signatures = {
    abs = "(x)",
    any = "(iterable)",
    all = "(iterable)",
    bool = "(x=False)",
    bytes = "(x)",
    hash = "(x)",
    print = '(*args, sep=" ")',
    zip = "(*iterables)",
    set = "(iterable=())",
    tuple = "(iterable=())",
    ["string.split"] = "(sep=None, maxsplit=-1)",
    ["string.rsplit"] = "(sep=None, maxsplit=-1)",
    ["list.pop"] = "(i=-1)",
    ["dict.popitem"] = "()",
  }
  local members = {}
  local existing = {}
  for _, owner in ipairs({ "list", "dict", "string", "builtins" }) do
    for name in gen.read(out .. owner .. ".bzl"):gmatch("def (%w+)%(") do
      existing[owner .. "." .. name] = true
    end
  end
  local sections = docs:gsub("\n### ", "\n@chapter### ")
  for key, body in
    (sections .. "\n@chapter"):gmatch("### ([^\n]+)\n(.-)\n@chapter")
  do
    local owner, name = key:match("^(%w+)·([%w_]+)$")
    if not name then
      name, owner = key, "builtins"
    end
    local id = owner .. "." .. name
    if name:match("^[a-z_]+$") and not existing[id] then
      local args = signatures[id]
        or signatures[name]
        or body:match(name .. "(%b())")
        or "()"
      args = compact(args):gsub("%[,%s*", ", "):gsub("[%[%]]", "")
      if name == "lstrip" or name == "rstrip" then
        args = "(cutset=None)"
      elseif name == "splitlines" then
        args = "(keepends=False)"
      end
      local doc = compact(clean(body):match("^(.-)\n\n") or body)
      local example = body:match("```python\n([^\n]+)")
      if example then
        doc = doc .. "\n`" .. clean(example):gsub("%s*#.*", "") .. "`"
      end
      local indent = owner == "builtins" and "" or "  "
      if not members[owner] then
        members[owner] = {}
        if owner ~= "builtins" then
          members[owner][1] = owner
            .. ' = struct(\n  """Built-in operations on Starlark `'
            .. owner
            .. '` values."""\n  ...'
        end
      end
      local declaration = indent
        .. "def "
        .. name
        .. args
        .. ":\n"
        .. indent
        .. '  """\n'
        .. indent
        .. "  "
        .. doc:gsub("\n", "\n" .. indent .. "  ")
        .. "\n"
        .. indent
        .. '  """\n'
        .. indent
        .. "  ..."
      table.insert(members[owner], declaration)
    end
  end
  for owner, data in pairs(members) do
    if owner ~= "builtins" then data[#data + 1] = ")" end
    write(out .. "reference/" .. owner .. ".bzl", data)
  end
end

---Collect documentation preceding a Swift declaration.
---@param rows string[]
---@param i integer
local function swift_docs(rows, i)
  local start = i
  while start > 1 and rows[start - 1]:match("^%s*[@#]") do
    start = start - 1
  end
  local text = preceding(rows, start, "///")
  if text == "" then return end
  local summary = compact(text:match("^(.-)\n\n") or text)
  if not summary:match("%a") or #summary > 540 then return end
  local example = text:match("\n    ([^\n]+)")
  if example and #example < 110 then
    summary = summary .. "\n```swift\n" .. example .. "\n```"
  end
  return summary
end

---Group public Swift declarations by their enclosing type.
---@param root string
---@param out string|table
function sources.swift(root, out)
  local owners, seen = {}, {}
  each(root .. "/stdlib/public/core", ".swift", function(path, text)
    local rows = lines(text)
    local owner
    for i, line in ipairs(rows) do
      if line:match("^}") then owner = nil end
      local typ = line:match("^extension ([%u][%w_]*)")
        or line:match("^public [a-z]+ ([%u][%w_]*)")
      if typ and not line:match("}%s*$") then owner = typ end
      if line:match("^%s*public ") then
        local name = line:match("func ([a-zA-Z][%w_]*)")
        local field = line:match("var ([a-zA-Z][%w_]*)%s*:")
        local scope = line:match("^  public") and owner
        if (name or field) and (scope or line:match("^public")) then
          local docs = swift_docs(rows, i)
          local decl, static
          if name then
            local j = i
            while
              rows[j]
              and j < i + 18
              and not (rows[j]:match("{%s*$") or rows[j]:find(" {", 1, true))
            do
              j = j + 1
            end
            local source = compact(
              table
                .concat(rows, "\n", i, math.min(j, #rows))
                :gsub("//[^\n]*", "")
            )
            local params, tail =
              source:match("func " .. name .. "%s*%b<>%s*(%b())(.-)%s*{")
            if not params then
              params, tail =
                source:match("func " .. name .. "%s*(%b())(.-)%s*{")
            end
            if params and #params < 650 and not params:find("//") then
              params = params
                :gsub("__owned ", "")
                :gsub("__shared ", "")
                :gsub("^%(%s*", "(")
                :gsub("%s*%)$", ")")
              local result = tail:match("%-%>%s*(.+)") or "Void"
              result = clean(result:gsub("%s+where%s+.*", ""))
              if #result < 180 then
                decl = "func " .. name .. params .. " -> " .. result
              end
            end
          elseif field then
            local definition = line
            if line:match(":%s*$") and rows[i + 1] then
              definition = line .. " " .. rows[i + 1]
            end
            local result = definition:match("var " .. field .. ":%s*([^={]+)")
            if result then decl = "var " .. field .. ": " .. clean(result) end
          end
          if decl then
            static = line:find("static ", 1, true)
            if static then decl = "static " .. decl end
            local key = scope or "globals"
            if not docs then
              local qualified = (scope and scope .. "." or "")
                .. (name or field)
              local result = decl:match("%s%->%s+(.+)$")
                or decl:match("^var [^:]+: (.+)$")
              local action = static and "Access the type member"
                or (field and "Read the property" or "Call")
              docs = action .. " `" .. qualified .. "`"
              if result and result ~= "Void" then
                docs = docs .. " for a value of type `" .. result .. "`"
              end
              docs = docs .. "."
            end
            if not seen[key .. decl] then
              seen[key .. decl] = true
              if not owners[key] then
                owners[key] = {}
                if scope then
                  emit(
                    owners[key],
                    "///",
                    "Operations declared on `"
                      .. scope
                      .. "` by the Swift standard library.",
                    "extension " .. scope .. " {"
                  )
                end
              end
              emit(owners[key], "///", docs, decl, scope and "  " or "")
            end
          end
        end
      end
    end
  end)
  for key, data in pairs(owners) do
    if key ~= "globals" then data[#data + 1] = "}" end
    write(out .. "reference/" .. key .. ".swift", data)
  end
  return "Derived from swiftlang/swift, stdlib/public/core. Adapted declarations and summaries.\n"
    .. gen.read(root .. "/LICENSE.txt")
end

---Extract Haxe compiler switches and their argument forms.
---@param root string
---@param out string|table
function sources.haxe_args(root, out)
  local text = gen.read(root .. "/src/compiler/args.ml")
  local files = {}
  local rows = lines(text)
  local seen = {}
  for i, line in ipairs(rows) do
    local category, names, aliases =
      line:match('^%s*%("([^"]+)",%s*(%b[]),%s*(%b[])')
    if category then
      local block = line
      for j = i + 1, math.min(i + 80, #rows) do
        if rows[j]:match('^%s*%("[^"]+",%s*%[') then break end
        block = block .. " " .. rows[j]
      end
      local parameter, help = block:match(',%s*"([^"]*)",%s*"([^"]+)"%s*%)')
      if help then
        local key = category:gsub("%W+", "_")
        files[key] = files[key] or {}
        for name in (names .. aliases):gmatch('"(%-[%w_%-]+)"') do
          if not seen[name] then
            local syntax = clean(name .. " " .. parameter)
            local desc = help:sub(1, 1):upper() .. help:sub(2)
            emit(
              files[key],
              "---",
              desc .. ". Use `" .. syntax .. "`.",
              "---@directive " .. name .. "\n---@syntax " .. syntax
            )
            seen[name] = true
          end
        end
      end
    end
  end
  for key, data in pairs(files) do
    write(out .. "reference/" .. key .. ".api", data)
  end
  return "Adapted from Haxe compiler option descriptors, Haxe Foundation, GPL version 2 or later.\n"
    .. gen.read(root .. "/COPYING")
end

---Match a documented implementation to the complete selector exported
---in Foundation. Private methods and declarations on unrelated categories
---can share the same first selector component.
---@param root string
---@param out string|table
function sources.objc(root, out)
  -- The Foundation XML marks designated initializers with an empty <init/>.
  local classes, notices = {}, {}
  local comments = {
    ["NSThread-init"] = "Initialize a thread without starting it. Override `main` in a subclass and use `start` to launch it.",
    ["NSXMLDTD-initWithData:options:error:"] = "Parse a document type definition from the supplied bytes. On failure check the returned error before using the DTD.",
  }
  ---Remove availability macros before extracting the selector.
  ---@param text string
  local function selector(text)
    text = clean(
      text:gsub("%s+[A-Z][A-Z]_[_A-Z]+%b()", ""):gsub("%s+GS_UNAVAILABLE$", "")
    )
    local sign, result, name, rest =
      text:match("^([-+])%s*(%b())%s*([%a_][%w_]*)(.*)")
    if not name then return end
    local key = sign .. name
    if rest:match("^%s*:") then
      key = key .. ":"
      for part in rest:gmatch("%s+([%w_]+)%s*:") do
        key = key .. part .. ":"
      end
    end
    return key, sign .. " " .. result .. name .. clean(rest) .. ";"
  end
  ---Read declarations from headers or their implementation files.
  ---@param header boolean
  local function read(header)
    local folder = header and "Headers/Foundation" or "Source"
    each(root .. "/" .. folder, header and ".h" or ".m", function(file, text)
      local owner, doc, block, statement
      local used = false
      for _, line in ipairs(lines(text)) do
        local str = clean(line)
        if block or str:find("^/%*") then
          if not block then
            block = {}
            doc = nil
          end
          block[#block + 1] =
            str:gsub("^/%*+%s*", ""):gsub("%*/.*$", ""):gsub("^%*%s?", "")
          if str:find("*/", 1, true) then
            doc = compact(
              table
                .concat(block, " ")
                :gsub("<[^>]+>", " ")
                :gsub("&lt;", "<")
                :gsub("&gt;", ">")
                :gsub("&amp;", "&")
            )
            if #doc < 10 or doc:find("opyright") then doc = nil end
            block = nil
          end
        elseif str:match("^@interface") or str:match("^@implementation") then
          owner = str:match("^@%a+%s+(NS[%w_]+)")
          if owner and header then
            local class = classes[owner] or { methods = {} }
            classes[owner] = class
            local base = str:match(":%s*(NS[%w_]+)")
            if base or owner == "NSObject" then
              class.base = base
              class.doc = doc or class.doc
            end
          end
          statement, doc = nil, nil
        elseif str:match("^@end") then
          owner, statement, doc = nil, nil, nil
        elseif owner and (statement or str:match("^[-+]%s*%(")) then
          if str:match("^[-+]%s*%(") then statement = "" end
          statement = clean(statement .. " " .. str)
          if statement:find("[;{]") then
            local prototype = statement:match("^[^;{]+")
            local key, declaration = selector(clean(prototype))
            if key then
              key = owner .. key
              if header and not declaration:find("GS_GENERIC") then
                declaration = declaration:gsub(" GS_NORETURN_METHOD;", ";")
                declaration = declaration:gsub("%s+NS_[A-Z_]+%b();$", ";")
                classes[owner].methods[key] = declaration
              end
              if doc and not comments[key] then
                comments[key] = doc
                used = true
              end
            end
            statement, doc = nil, nil
          elseif #statement > 900 then
            statement, doc = nil, nil
          end
        elseif str ~= "" and not str:find("^#") then
          doc = nil
        end
      end
      if used or header then
        local copyright = text:match("[Cc]opyright[^\n]+")
        if copyright then
          notices[#notices + 1] = folder
            .. "/"
            .. file
            .. "  "
            .. clean(copyright)
        end
      end
    end)
  end
  read(true)
  read(false)
  for _, name in ipairs(gen.keys(classes)) do
    local class = classes[name]
    local base = class.base and " : " .. class.base or ""
    local data = { "#import <Foundation/Foundation.h>" }
    local summary = class.doc
      or (
        "GNUstep Foundation class `"
        .. name
        .. "`. Include `<Foundation/Foundation.h>`."
      )
    emit(data, "///", summary, "@interface " .. name .. base)
    for _, key in ipairs(gen.keys(class.methods)) do
      if comments[key] then
        emit(data, "///", comments[key], class.methods[key], "  ")
      end
    end
    if #data > 2 then
      data[#data + 1] = "@end"
      write(out .. "reference/" .. name .. ".h", data)
    end
  end
  return "Adapted from GNUstep Base Foundation headers and documentation.\n"
    .. "https://github.com/gnustep/libs-base\n\n"
    .. table.concat(notices, "\n")
    .. "\n\n"
    .. gen.read(root .. "/COPYING.LIB")
end

---Collect FreeFEM declarations from the reference source.
---@param root string
---@param out string|table
function sources.edp(root, out)
  ---Convert inline reStructuredText to a compact summary.
  ---@param str string
  local function rst(str)
    return compact(
      str
        :gsub(":%w+:`([^`]*)`", "`%1`")
        :gsub("``", "`")
        :gsub("`\\(%a+)`", "`%1`")
        :gsub("%s*<[%w_%-]+>`", "`")
    )
  end
  for _, index in ipairs { "global-variables", "functions" } do
    local entries, current, data = {}, nil, {}
    local rows =
      lines(gen.read(root .. "/source/references/" .. index .. ".rst"))
    for i, line in ipairs(rows) do
      if line:match("^%-%-+$") and rows[i - 1]:match("^%w+$") then
        current = { name = rows[i - 1] }
        entries[#entries + 1] = current
      elseif current and not (rows[i + 1] or ""):match("^%-%-+$") then
        current[#current + 1] = line
      end
    end
    local help = {
      storagetotal = "Read the total storage reported by the runtime. Compare it with `storageused()` while refining a mesh.",
      storageused = "Return the amount of storage currently in use. Sample before and after an allocation to track the change.",
      acosh = "Return the inverse hyperbolic cosine. Use a real argument of at least one.",
      asinh = "Return the inverse hyperbolic sine of a real value.",
      atanh = "Return the inverse hyperbolic tangent. For a finite real result use an argument strictly between -1 and 1.",
      BFGS = "Minimize an objective `J` using its derivative `DJ`. Pass the initial point in `u`. Limit iterations with `nbiter` and line searches with `nbiterline`.",
    }
    for _, entry in ipairs(entries) do
      local name = entry.name
      local source = table.concat(entry, "\n")
      local summary, desc = {}, {}
      for _, row in ipairs(entry) do
        if
          row:find("^%.%. code")
          or row:find("^Parameters?:")
          or (row == "" and #summary > 0)
        then
          break
        end
        if row ~= "" and not row:find("^%.%.") and not row:find("^%s") then
          summary[#summary + 1] = rst(row)
        end
      end
      desc[1] = help[name] or table.concat(summary, " ")
      local snippet = source:match(":linenos:%s*(.-)\n\n")
      local sample = snippet and compact(snippet)
      local declaration
      if index == "functions" then
        local args = source:match("%f[%w_]" .. name .. "%s*(%b())")
        local solvers = "(A, x, precon, nbiter, eps, veps, stop)"
        local parameters = {
          BFGS = "(J, DJ, u, eps, nbiter, nbiterline)",
          AffineGMRES = solvers,
          LinearCG = solvers,
          LinearGMRES = solvers,
          NLCG = solvers,
          EigenValue = "(A, B, nev, sigma, ...)",
          complexEigenValue = "(A, B, nev, sigma, ...)",
          isNormal = "(a)",
          intallfaces = "(Th, [Region])",
          set = "(A, solver, ...)",
        }
        args = parameters[name] or args
        declaration = "---@function "
          .. name
          .. (args and compact(args) or "(...)")
        local result = sample
          and sample:match("^(%w+)%s+%w+%s*=%s*" .. name .. "%s*%(")
        if name == "abs" then result = "int|real|real[int]|real[int,int]" end
        if result then
          declaration = declaration .. "\n---@return " .. result
        end
        local parameters = source:match("Parameters?%s*:%s*(.-)\n\n")
        if parameters then
          for param in parameters:gmatch("[^\n]+") do
            if param:match("^%-") then desc[#desc + 1] = rst(param) end
          end
        end
      else
        declaration = "---@variable " .. name
      end
      if sample and #sample < 250 and sample:find(name, 1, true) then
        desc[#desc + 1] = "\n```freefem\n"
          .. clean(snippet:gsub("\n   ", "\n"))
          .. "\n```"
      end
      if desc[1] == "" then print("No definition for " .. name) end
      emit(data, "---", table.concat(desc, "\n"), declaration)
    end
    write(out .. index .. ".api", data)
  end
  return "Adapted from the FreeFEM documentation.\nhttps://github.com/FreeFem/FreeFem-doc\n\n"
    .. gen.read(root .. "/LICENSE")
end

---The LaTeX manual lists commands both as indexed section entries and
---as table items (notably mathematical symbols). Keep case in names,
---but split files by lower-case initial for case-insensitive filesystems.
---@param root string
---@param out string|table
function sources.tex(root, out)
  local text = gen.read(root .. "/latex2e.texi")
  local commands, section = {}, nil
  local rows = lines(text)
  ---Strip manual formatting commands from the description.
  ---@param str string
  local function plain(str)
    str = str
      :gsub("@BES%b{}", "")
      :gsub("@tie{}", " ")
      :gsub("@LaTeX{}", "LaTeX")
      :gsub("@TeX{}", "TeX")
      :gsub("@@", "\1")
      :gsub("@{", "\2")
      :gsub("@}", "\3")
    for _ = 1, 4 do
      str = str:gsub("@%a+{([^{}]*)}", "%1")
    end
    return compact(
      str
        :gsub("\1", "@")
        :gsub("\2", "{")
        :gsub("\3", "}")
        :gsub("@:", "")
        :gsub("@,", "")
    )
  end
  for i, row in ipairs(rows) do
    if row:match("^@node ") then section = plain(row:sub(7)) end
    local name = row:match("^@findex \\(%a+)") or row:match("^@itemx? \\(%a+)")
    if name and name ~= "env" then
      local description, examples = {}, {}
      local example = false
      for j = i + 1, math.min(i + 110, #rows) do
        local line = rows[j]
        if line:find("^@node ") or line:find("^@item ") then break end
        if line:match("^@%a*example%s*$") then
          example = true
        elseif line:match("^@end %a*example") then
          example = false
        elseif example then
          local usage = plain(line)
          if
            usage:match("^\\" .. name .. "%f[%A]")
            and #examples < 4
            and #usage < 150
          then
            examples[#examples + 1] = usage
          end
        elseif line == "" or line:match("^@end ") then
          if #description > 0 then break end
        elseif
          not line:match("^@[%a]+%s")
          and not line:match("^@[%a]+$")
          and not line:find("^Synops")
          and not line:match("^or")
          and not line:find("^@c%s")
        then
          local content = plain(line)
          if
            #content > 0
            and not content:match("^@")
            and not content:match("^%* ")
          then
            description[#description + 1] = content
          end
        end
      end
      local summary = plain(table.concat(description, " "))
      local symbols = {
        AA = "Å",
        AE = "Æ",
        aa = "å",
        ae = "æ",
        O = "Ø",
        o = "ø",
        OE = "Œ",
        oe = "œ",
        ss = "ß",
        SS = "SS",
        j = "ȷ",
        L = "Ł",
        l = "ł",
        quotedblbase = "„",
        quotesinglbase = "‚",
        textasteriskcentered = "∗",
        space = "a space",
      }
      summary = summary:gsub(
        "@%a+(%b{})",
        function(braced) return braced:sub(2, -2) end
      )
      if name == "newcommand" or name == "renewcommand" then
        summary = (
          name == "newcommand"
            and "Define a new command. An existing definition is an error."
          or "Replace an existing command. An undefined name is an error."
        )
          .. " Pass the number of arguments in square brackets and refer to them as `#1`, `#2` and so on in the replacement text."
      elseif symbols[name] then
        summary = "Insert "
          .. symbols[name]
          .. " in text mode. Terminate the control word with `{}` before another letter."
      elseif section == "Font sizes" then
        summary = "Select the "
          .. name
          .. " font size within the current group. The document class determines its point size."
        examples[1] = "{\\" .. name .. " Text}"
      elseif name:match("^capital") or name == "t" or name == "newtie" then
        local accent =
          name:gsub("^capital", ""):gsub("^new", ""):gsub("^t$", "tie")
        summary = "Place the "
          .. accent
          .. " accent over the braced text argument."
        examples[1] = "\\" .. name .. (accent == "tie" and "{AB}" or "{A}")
      elseif name:match("^Class") and section:find("ClassError") then
        summary = "Issue a "
          .. name:gsub("^Class", ""):gsub("NoLine$", ""):lower()
          .. " message from a document class."
        if name:find("NoLine") then
          summary = summary .. " Omit the input line number."
        end
        examples[1] = "\\"
          .. name
          .. "{class}{message}"
          .. (name == "ClassError" and "{help}" or "")
      end
      assert(#summary > 3, name)
      if not commands[name] or #examples > #commands[name].examples then
        commands[name] = { summary = summary, examples = examples }
      end
    end
  end
  local groups = {}
  for _, name in ipairs(gen.keys(commands)) do
    local entry = commands[name]
    local file = name:sub(1, 1):lower()
    groups[file] = groups[file] or {}
    local declaration = "---@directive "
      .. name
      .. "\n---@syntax "
      .. (entry.examples[1] or "\\" .. name)
    for i = 2, #entry.examples do
      declaration = declaration .. "\n---@example " .. entry.examples[i]
    end
    emit(groups[file], "---", entry.summary, declaration)
  end
  for file, data in pairs(groups) do
    write(out .. "reference/" .. file .. ".api", data)
  end
  return "Adapted from the LaTeX2e unofficial reference manual (June 2026).\n"
    .. "https://ctan.org/pkg/latex2e-help-texinfo\n\n"
    .. assert(text:match("(Copyright 2007.-)@comment end of License"))
end

---Extract the documented PICO-8 runtime calls.
---@param root string
---@param out string|table
function sources.pico8(root, out)
  local text = gen.read(root .. "/server/src/parser/builtins.ts")
  local groups = {}
  for key, block in text:gmatch("\n  ([%a_][%w_]*): {\n(.-)\n  }") do
    local signature = block:match("sig: ['\"](.-)['\"],")
    local desc = block:match("desc: ['\"](.-)['\"],")
    if signature and desc then
      local args = signature:match("%b()") or "()"
      local notes = { clean(desc:gsub("\\'", "'")) }
      for label in block:gmatch("\n      ['\"](.-)['\"],") do
        notes[#notes + 1] = "- " .. label:gsub("\\'", "'")
      end
      if block:find("deprecated: true", 1, true) then
        notes[#notes + 1] = "Deprecated by PICO-8."
      end
      local group = key:sub(1, 1)
      groups[group] = groups[group] or {}
      emit(
        groups[group],
        "---",
        table.concat(notes, "\n"),
        "---@function " .. key .. args .. "\n---@syntax " .. signature
      )
    end
  end
  for file, data in pairs(groups) do
    write(out .. "reference/" .. file .. ".api", data)
  end
  return "Adapted from the PICO-8 function catalog in pico8-ls.\n"
    .. gen.read(root .. "/LICENSE")
end

local lilypond_help = {
  articulate = "Adjust note durations for playback according to articulation marks. Wrap the music in `\\articulate { ... }`.",
  stemspace = "Override the horizontal extent of the next stem. Supply a pair of left and right offsets.",
  pgrace = "Typeset bagpipe grace notes with tighter spacing. Supply the notes in a music block.",
  graphvizSetupCallbacks = "Start recording grob callbacks for Graphviz. Pass the callbacks, label formatters, allowlist and blocklist.",
  graphvizWriteGraph = "Write the recorded graph in DOT format to an open output port.",
  graphvizReleaseCallbacks = "Stop recording grob events after exporting the graph. This clears the installed callbacks.",
}

---Read LilyPond definitions from the shipped source files.
---@param root string
---@param out string|table
function sources.lilypond(root, out)
  each(root .. "/ly", ".ly", function(path, text)
    local data = {}
    local rows = lines(text)
    local identifier
    for i, line in ipairs(rows) do
      local prefix = line:match("^([%a][%w_%-]*)%s*=")
      if prefix then identifier = prefix end
      local kind = line:match("define%-([%w]+)%-function%s*")
      if kind and identifier then
        local block = table.concat(rows, "\n", i, math.min(i + 45, #rows))
        local args, types =
          block:match("define%-%w+%-function%s*(%b())%s*(%b())")
        local comment = lilypond_help[identifier]
          or block:match('%(_i%s+"(.-)"%)')
        if args and comment then
          local summary = compact(comment:match("^(.-)\n\n") or comment)
          summary = summary:gsub("@[%w_]+{([^{}]+)}", "`%1`"):gsub("\\\\", "\\")
          local params = args:gsub("%s+", ", ")
          emit(
            data,
            "---",
            summary .. "\nArguments `" .. compact(types) .. "`.",
            "---@function "
              .. identifier
              .. params
              .. "\n---@syntax \\"
              .. identifier
              .. " "
              .. args:sub(2, -2)
          )
        end
        identifier = nil
      end
    end
    if #data > 0 then
      write(out .. "reference/" .. path:gsub("%.ly$", ".api"), data)
    end
  end)
  return "Edited function help from LilyPond 2.26.0, the LilyPond authors.\n"
    .. gen.read(root .. "/COPYING")
end

---Remove XML markup and normalize spacing.
---@param s string
local function xml_text(s)
  return compact(
    s:gsub("<.->", ""):gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("&amp;", "&")
  )
end

---Pascal's fpdoc XML stores documentation separately from RTL headers.
---@param root string
---@param out string|table
function sources.pascal(root, out)
  local src = root .. "/rtl-src/rtl/"
  ---Collect the declarations documented in a single unit.
  ---@param owner string
  ---@param folder string
  ---@param extension string
  local function unit(owner, folder, extension)
    local docs, seen, data = {}, {}, {}
    local xml = gen.read(root .. "/xml/" .. owner:lower() .. ".xml")
    for name, element in
      xml:gmatch('<element name="([%w_]+)"[^>]*>(.-)</element>')
    do
      local note = element:match("<short>(.-)</short>")
      if note then
        local desc = xml_text(note)
        local detail = xml_text(element:match("<descr>%s*<p>(.-)</p>") or "")
        if #detail < 290 and #detail > 12 and detail ~= desc then
          desc = desc .. " " .. detail
        end
        if #desc > 4 then docs[name:lower()] = desc end
      end
    end
    if owner ~= "System" then data[1] = "uses " .. owner .. ";" end
    each(src .. folder, extension, function(path, text)
      local rows = lines(text)
      for i, line in ipairs(rows) do
        local kind, name = line:match("^%s*(%a+)%s+([%w_]+)")
        kind = kind and kind:lower()
        if
          (kind == "function" or kind == "procedure")
          and docs[name:lower()]
          and not name:lower():match("^fpc_")
          and not docs[name:lower()]:lower():find("internal compiler")
        then
          local form = clean(line)
          for j = i + 1, math.min(#rows, i + 10) do
            if form:find("%b()") or not form:find("(", 1, true) then break end
            form = form .. " " .. clean(rows[j])
          end
          local args = compact(form:match("^%w+%s+[%w_]+%s*(%b())") or "()")
          local result = kind == "function"
            and form:gsub("%b()", ""):match("^%w+%s+[%w_]+%s*:%s*([^;]+);")
          if kind == "procedure" or result then
            local declaration = kind
              .. " "
              .. name
              .. args
              .. (result and ": " .. clean(result) or "")
              .. ";"
            if
              not seen[declaration:lower()]
              and not declaration:find("{$", 1, true)
            then
              emit(data, "///", docs[name:lower()], declaration)
              seen[declaration:lower()] = true
            end
          end
        end
      end
    end)
    if #data > 1 then write(out .. "reference/" .. owner .. ".pas", data) end
  end
  unit("System", "inc", ".inc")
  unit("SysUtils", "objpas/sysutils", ".inc")
  unit("Math", "objpas", "math.pp")
  unit("Types", "objpas", "types.pp")
  unit("Strings", "inc", "strings.pp")
  return "Adapted Free Pascal documentation and RTL declarations. Copyright Free Pascal development team and contributors.\n"
    .. gen.read(root .. "/LICENSE")
    .. "\nRTL terms:\n"
    .. gen.read(src .. "COPYING.FPC")
    .. "\n"
    .. gen.read(src .. "COPYING.txt")
end

---Collect Scala library declarations by source module.
---@param root string
---@param out string|table
function sources.scala(root, out)
  each(root .. "/src/library/scala", ".scala", function(path, text)
    if path:match("^runtime/") or path:match("^tools/") then return end
    local scope = path:match("([%u][%w_]+)%.scala$")
    if not scope then return end
    local full = "scala." .. path:sub(1, -7):gsub("/", ".")
    local data, seen = {}, {}
    local blocks = text:gsub("/%*%*", "\n@entry/**")
    for raw, after in (blocks .. "\n@entry"):gmatch("/%*%*(.-)%*/(.-)\n@entry") do
      local declaration = after:match("^%s*([^\n]+)")
      if
        declaration
        and declaration:match("%f[%a]def ")
        and not declaration:match("private")
        and not declaration:match("protected")
      then
        local name, tail = declaration:match("def ([%a][%w_]*)(.*)")
        if name then
          tail = clean(tail):gsub("^%b[]", "")
          local groups = {}
          while tail:match("^%s*%b()") do
            local params = tail:match("^%s*(%b())")
            groups[#groups + 1] = params
            tail = clean(tail):sub(#params + 1)
          end
          local args = #groups > 0 and table.concat(groups) or "()"
          local ret = tail:match("^%s*:%s*(.+)")
          local prose = clean(raw:gsub("\n%s*%* ?", "\n"))
          local summary = compact(
            prose:match("^(.-)\n\n") or prose:match("^(.-)\n@") or prose
          )
          summary = summary
            :gsub("%[%[([^%]]+)%]%]", "`%1`")
            :gsub("%$coll", scope)
            :gsub("%$Coll", scope)
          summary = summary
            :gsub("%$option", "option")
            :gsub("%$some", "Some")
            :gsub("%$none", "None")
            :gsub("%$([%w_]+)", "`%1`")
          if ret then
            if
              #summary < 10
              or summary:match("^[@$]")
              or summary:find("/%*")
            then
              summary = "Use `"
                .. scope
                .. "."
                .. name
                .. args
                .. "` from `"
                .. full
                .. "`."
            elseif #summary >= 560 then
              summary = summary:match("^(.-%.)%s") or summary
            end
            ret = clean(ret:gsub("%s+=%s+.*", ""):gsub("%s+=$", ""))
            local sig = "def " .. name .. args .. ": " .. ret
            if not seen[sig] and #ret > 0 and not ret:find("{", 1, true) then
              if #data == 0 then
                data[1] = "import " .. full
                data[2] = "/** Members of `"
                  .. full
                  .. "` from the Scala standard library. */\nclass "
                  .. scope
                  .. " {"
              end
              data[#data + 1] = "  /** " .. summary .. " */\n  " .. sig
              seen[sig] = true
            end
          end
        end
      end
    end
    if #data > 0 then
      data[#data + 1] = "}"
      write(out .. "reference/" .. path, data)
    end
  end)
  return "Adapted from the Scala 2.13 library. Copyright EPFL and Lightbend, Inc. dba Akka.\n"
    .. gen.read(root .. "/LICENSE")
end

local rivet_help = {
  ["string.len"] = "Length in bytes. One UTF-8 character can occupy several bytes.",
  ["string.ptr"] = "Pointer to the text bytes. Keep the string alive while using this pointer.",
  ["string.from_raw"] = "Read a terminated byte string. Pass a valid buffer or `none`. A reference must outlive the resulting string.",
  ["string.from_raw_with_len"] = "Read a byte string with an explicit length. Ensure the source has at least that many readable bytes.",
  ["string.from_byte"] = "Create a string containing one byte. This need not be a complete UTF-8 character.",
  ["string.from_bytes"] = "Copy a byte slice into a string, preserving its length.",
  ["string.to_bool"] = "Return true only when the text is exactly `true`.",
  ["string.concat"] = "Append the supplied strings in order and return the combined string.",
  ["string.repeat"] = "Return a string containing the receiver repeated `count` times.",
  ["string.fields"] = "Split the string into fields at whitespace boundaries.",
  ["string.clone"] = "Copy the text into independent storage.",
  ["string.hash"] = "Compute the hash of the string's bytes.",
  ["string.to_string"] = "Return the string itself without converting its contents.",
  console_writeln = 'Print formatted text followed by a newline. For example, `console.writeln("Ready");` after `import std/console;`.',
  console_ewriteln = "Print formatted text followed by a newline on the standard error stream.",
  console_ewrite = "Print formatted text on the standard error stream without a trailing newline.",
  console_is_atty = "Check whether the file descriptor refers to a terminal.",
}

---Build a usage summary for a Rivet export.
---@param name string
---@param qualifier? string
---@param args string
---@param result string
---@param docs table
local function rivet_description(name, qualifier, args, result, docs)
  local doc = rivet_help[qualifier .. name] or rivet_help[name]
  if doc then return doc end
  if #docs > 0 then return table.concat(docs, "\n") end
  local target = name:match("^to_(%w+)$")
  if target then
    return "Convert the value to `"
      .. target
      .. "`."
      .. (
        result:match("^!")
          and " Handle conversion failure before using the result."
        or ""
      )
  end
  local call = qualifier .. name .. args
  local text = "Use `" .. call .. "`."
  if result ~= "" and result ~= "!" then
    text = text .. " Returns `" .. result:gsub("^[!?]", "") .. "`."
  end
  if result:match("^!") then
    text = text
      .. " Handle errors with `catch` or propagate them to the caller."
  elseif result:match("^%?") then
    text = text .. " Check for `none` before accessing the result."
  end
  return text
end

---Index the public exports of the Rivet library.
---@param root string
---@param out string|table
function sources.rivet(root, out)
  local exports = {}
  for _, library in ipairs { "core", "std" } do
    each(root .. "/lib/" .. library .. "/src", ".ri", function(path, source)
      local directory = path:match("^(.+)/") or ""
      local module = directory ~= "" and library .. "/" .. directory or library
      local prefix = directory ~= "" and directory:match("([^/]+)$") .. "."
        or ""
      local data, docs = {}, {}
      local owner, kind, indent
      if directory ~= "" then data[1] = "import " .. module .. ";" end
      local start = #data
      for _, raw in ipairs(lines(source)) do
        local line = clean(raw)
        local note = line:match("^///%s?(.*)")
        if note then
          docs[#docs + 1] = note
        elseif not line:match("^#%[") then
          local category, id = line:match("^pub (%w+) ([%w_]+)")
          local ext = line:match("^extend ([%w_]+)")
          if raw:match("^}") and owner then
            data[#data + 1] = "}"
            owner, kind = nil, nil
          elseif
            ext
            or category == "struct"
            or category == "trait"
            or category == "enum"
          then
            owner, kind = ext or id, ext and "extend" or category
            local title = ext and "extend " .. ext
              or "pub " .. kind .. " " .. owner
            local doc = #docs > 0 and table.concat(docs, "\n")
              or "Use `" .. owner .. "` from `" .. module .. "`."
            emit(data, "///", doc, title .. " {")
            if line:match("}%s*$") then
              data[#data + 1] = "}"
              owner, kind = nil, nil
            end
          else
            indent = owner and "  " or ""
            local qualifier = owner and owner .. "." or prefix
            local decl = line:match("^pub (.+)$")
              or (kind == "trait" and line)
              or ""
            local name, args, tail = decl:match("^func ([^%(]+)(%b())(.*)$")
            local alias, target =
              decl:match("^alias (%w[%w_]*) := core%.([%w_]+);")
            local prior = target and exports[target]
            if prior then
              name, args, tail = alias, prior.args, prior.tail
            end
            if name then
              local result = clean(
                tail:gsub("%s*{.*$", ""):gsub(";$", ""):gsub("^%s*%->%s*", "")
              )
              local doc = prior and prior.doc
                or rivet_description(name, qualifier, args, result, docs)
              local signature = "pub func "
                .. name
                .. args
                .. (result ~= "" and " -> " .. result or "")
                .. ";"
              emit(data, "///", doc, signature, indent)
              if module == "core" and not owner then
                exports[name] = { args = args, tail = tail, doc = doc }
              end
            elseif decl ~= "" then
              local key = decl:match("^[%w_]+ mut ([%w_]+)")
                or id
                or decl:match("^([%w_]+):")
              if key and category ~= "import" then
                local signature =
                  line:gsub(" := .*$", ";"):gsub("^pub var mut ", "pub var ")
                local doc = rivet_help[qualifier .. key]
                  or (#docs > 0 and table.concat(docs, "\n"))
                  or "Access `"
                    .. qualifier
                    .. key
                    .. "` from `"
                    .. module
                    .. "`."
                if category == "alias" then signature = line end
                emit(data, "///", doc, signature, indent)
              end
            elseif kind == "enum" then
              local value = line:match("^([%w_]+)[,;]")
              if value then
                emit(
                  data,
                  "///",
                  "Use `"
                    .. owner
                    .. "."
                    .. value
                    .. "` to select this variant.",
                  value .. ",",
                  indent
                )
              end
            end
          end
          docs = {}
        end
      end
      if #data > start then write(out .. library .. "/" .. path, data) end
    end)
  end
end

local ring_notes = {
  IsListContainsItems = "Return true when every item in the child list can be found in the parent list.",
  RandomList = "Return a shuffled copy of a nonempty list. An empty list or a non-list value raises an error.",
  RandomItem = "Choose one item from a nonempty list. An empty list raises an error.",
  IsPalindrome = "Test whether the supplied string reads the same forwards and backwards.",
  EpochTime = "Convert a date and time to seconds from the Unix epoch. Supply day/month/year and hours:minutes:seconds.",
  CheckEquality = "Compare values, descending into nested lists to check corresponding items.",
  ASCIIList2Str = "Convert a list of character codes to text. Use `Str2ASCIIList` for the reverse operation.",
  Str2ASCIIList = "Return the character codes of the input string in order.",
  OSCreateOpenFolder = "Create a directory and change into it. Relative paths then resolve from the new directory.",
  TrimRight = "Remove trailing spaces and tabs while keeping leading whitespace.",
  TrimLeft = "Remove leading spaces and tabs while keeping trailing whitespace.",
  TrimAll = "Remove spaces and tabs throughout the string, including between words.",
  List2Code = "Format a list as Ring source text. The result is a string.",
  OSCopyFile = "Copy a file into the working directory using the platform copy command.",
  Fsize = "Determine the byte length of an open file by seeking to its end.",
  timeInfo = "Read the named component from the current time list.",
  OSCopyFolder = "Copy a folder from a parent directory using platform file commands.",
  ListAllFiles = 'Collect paths matching the given extension under a directory. For example, `ListAllFiles(".", "*.ring")`.',
  ListAllFiles_Process = "Filter a directory listing by extension and collect matching file paths recursively.",
  OSDeleteFile = "Remove the specified file using the platform command. Verify the path before calling.",
  OSDeleteFolder = "Remove a folder with the platform command. Verify the path and contents first.",
  OSRenameFile = "Rename the source path to the supplied destination using the platform command.",
  SystemCmd = "Run a trusted command and collect its output. The helper requires writable temporary storage.",
  permutationReverse = "Reverse the indicated range of a list in place using one-based indices.",
  IsBetween = "Check the inclusive interval. Both the lower and upper bound count as matches.",
  NumOrZero = "Keep a numeric input or parse a string. Return zero if conversion fails.",
  chomp = "Remove newline characters from a string before processing a line of input.",
  encrypt = "Encrypt the supplied string using the Ring OpenSSL binding and the supplied key and initialization vector.",
  decrypt = "Decode the encrypted bytes using the same key and initialization vector as the writer.",
  encrypt_ex = "Encrypt a string using a named cipher available in the host's OpenSSL binding.",
  decrypt_ex = "Decode bytes using the cipher, key and initialization vector selected by the writer.",
  supportedciphers = "List the cipher names available in the installed OpenSSL binding.",
  randbytes = "Request the specified number of random bytes from the OpenSSL binding.",
}

---Extract Ring library declarations from the supplied distribution.
---@param root string
---@param out string|table
function sources.ring(root, out)
  local base = root .. "/libraries/stdlib/"
  local raw = gen.read(base .. "stdlibcore.ring"):gsub("\r", "")
  local functions = {}
  for doc, name, args in raw:gmatch("/%*(.-)%*/%s*[Ff]unc%s+([%w_]+)([^\n]*)") do
    local usage = doc:match("[Uu]sage%s*:%s*([^\n]+)")
    local output = doc:match("[Oo]utput%s*:%s*([^\n]+)")
    if usage and not ring_notes[name] and not name:lower():find("_test") then
      local notes = clean(usage)
        .. (output and "\nReturns " .. clean(output) or "")
      if #functions == 0 then functions[1] = 'load "stdlibcore.ring"' end
      emit(
        functions,
        "#",
        notes,
        clean("func " .. name .. " " .. args:gsub("#.*", ""))
      )
    end
  end
  for name, args in raw:gmatch("\n[Ff]unc%s+([%w_]+)([^\n]*)") do
    if ring_notes[name] then
      args = clean(args:gsub("#.*", ""):gsub("%s+return%s+.*", ""))
      args = args:match("^%((.*)%)$") or args
      emit(
        functions,
        "#",
        ring_notes[name],
        clean("func " .. name .. " " .. args)
      )
    end
  end
  write(out .. "reference/stdlibcore.ring", functions)
  local selected = {
    stdbase = true,
    stdstring = true,
    stdlist = true,
    stdstack = true,
    stdqueue = true,
    stdmath = true,
    stddatetime = true,
    stdfile = true,
    stdsystem = true,
    stddebug = true,
    stddatatype = true,
    stdconversion = true,
    stdhashtable = true,
    stdtree = true,
    stdsecurity = true,
  }
  for file in pairs(selected) do
    local contents = gen.read(base .. file .. ".ring")
    local data = { 'load "' .. file .. '.ring"' }
    local owner
    for _, line in ipairs(lines(contents)) do
      local class, tail = line:match("^[Cc]lass%s+([%w_]+)(.*)")
      local name, params = line:match("^%s+[Ff]unc%s+([%w_]+)(.*)")
      if class then
        owner = class
        local parent = tail:match("[Ff]rom%s+([%w_]+)")
        emit(
          data,
          "#",
          "Create an instance with `new "
            .. class
            .. "` after loading `"
            .. file
            .. ".ring`.",
          "class " .. class .. (parent and " from " .. parent or "")
        )
      elseif owner and name then
        params = compact(params:gsub("#.*", ""))
        local purpose = "Call `"
          .. owner
          .. "."
          .. name
          .. "("
          .. params
          .. ")` on a `"
          .. owner
          .. "` instance."
        if owner == "security" then
          purpose = ring_notes[name]
            or (
              "Return the `"
              .. name
              .. "` digest of the input string using the OpenSSL binding."
            )
        end
        emit(data, "#", purpose, clean("func " .. name .. " " .. params), "  ")
      end
    end
    if #data > 1 then write(out .. "reference/" .. file .. ".ring", data) end
  end
end

gen.main(function(args)
  local key, root = args[1], args[2]
  assert(
    root and sources[key],
    "Expected a supported package name and source root"
  )
  local out = gen.languages .. "/" .. key .. "/libraries/stdlib/"
  local license = sources[key](root, out)
  write(
    out .. "LICENSE",
    license
      or gen.read(
        root .. (key == "lobster" and "/dev/LICENSE.txt" or "/LICENSE")
      )
  )
end)
