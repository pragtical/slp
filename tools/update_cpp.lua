---Join clang's public header map with cppreference declarations. Keep the
---curated examples in the parent directory, separate from derived data.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local common = require "core.common"
local root = gen.languages .. "/cpp/libraries/stdlib/reference"

---Save a generated interface under the library directory.
---@param file string
---@param text string
local function write(file, text)
  if not system.get_file_info(root) then assert(common.mkdirp(root)) end
  gen.write(root .. "/" .. file, text)
end

---Strip page markup and normalize escaped text.
---@param s string
local function plain(s)
  return (
    s:gsub("<.->", "")
      :gsub("&lt;", "<")
      :gsub("&gt;", ">")
      :gsub("&amp;", "&")
      :gsub("&#160;", " ")
      :gsub("&nbsp;", " ")
      :gsub("&quot;", '"')
      :gsub(" ", " ")
      :gsub("&#39;", "'")
      :gsub("%s+", " ")
      :match("^%s*(.-)%s*$")
  )
end

---Look up the reference synopsis for a header or symbol.
---@param path string
local function synopsis(path)
  if not path or path == "" then return end
  local base = path:gsub("%*", "_star")
  for _, suffix in ipairs({ ".html", ".2.html" }) do
    local file = base .. suffix
    if system.get_file_info(file) then
      local html = gen.read(file)
      local body, rest = html:match(
        '<table class="t%-dcl%-begin".-<tbody>(.-)</tbody></table>(.*)'
      )
      if not body then return end
      local info = rest:match("^%s*<p>(.-)</p>")
        or rest:match('class="t%-li%d+">(.-)</div>')
      local text = info and plain(info) or ""
      text = text:gsub("%[%d+%]", ""):gsub("^%d+%)%s*", "")
      if #text > 360 then text = text:match("^(.-%. )") or "" end
      local list = {}
      for row in body:gmatch('<tr class="t%-dcl[ "](.-)</tr>') do
        local cell = row:match("<td[^>]*>(.-)</td>")
        if cell then
          local declaration = plain(cell):gsub("^template%s*%b<>%s*", "")
          list[#list + 1] = declaration
        end
      end
      return {
        doc = text,
        forms = list,
        header = body:match('title="cpp/header/([%w_%.]+)"'),
      }
    end
  end
end

---Join a C++ declaration name to its optional owner.
---@param owner string
---@param name string
local function qualified(owner, name)
  return owner == "" and name or owner .. "::" .. name
end

---Indent documentation to match the declaration's scope.
---@param depth integer
---@param doc string
---@param path? string
---@param signature? string
local function describe(depth, doc, path, signature)
  local prefix = string.rep("  ", depth)
  local link = path
      and "\n" .. prefix .. "/// [cppreference](https://en.cppreference.com/w/" .. path .. ")"
    or ""
  return prefix .. "/// " .. doc .. link .. "\n" .. prefix .. signature
end

---Collect distinct overloads for a name from its reference page.
---@param page? table
---@param name string
local function overloads(page, name)
  local seen, out = {}, {}
  for _, form in ipairs(page and page.forms or {}) do
    local result, args = form:match("^(.-)%f[%w_]" .. name .. "%s*(%b())")
    if args and not result:find("[=;{}]") then
      result = result
        :gsub("^%[%[.-%]%]%s*", "")
        :gsub("%s+$", "")
        :gsub("^constexpr%s+", "")
      args = args:gsub("^%( +", "("):gsub(" +%)$", ")")
      if result ~= "" and not seen[args] and not result:find("%(") then
        out[#out + 1] = result .. " " .. name .. args .. ";"
        seen[args] = true
      end
    end
  end
  return out
end

---C compatibility headers are also visible in C++ via the C catalog.
---Index them once and retain the curated interfaces for existing names.
---@param input string
---@param pages table
---@param inc string
local function c_headers(input, pages, inc)
  local Reader = require "plugins.slp.scanners.interface"
  local syntax = require("plugins.slp.languages.c.rules").interface
  local Scanner = require "plugins.slp.scanners.scanner"
  local path = gen.languages .. "/c/libraries/stdlib"
  local known, entries, groups = {}, {}, {}
  for _, file in ipairs(system.list_dir(path)) do
    -- Generic dispatch macros coexist with the functions in math.h.
    if file:find("%.h$") and file ~= "tgmath.h" then
      local lines = Scanner.lines(gen.read(path .. "/" .. file))
      for _, tag in ipairs(Reader.scan(syntax, file, lines)) do
        known[tag.name] = true
      end
    end
  end
  -- Removed in C11, or supplied only by the C++ compatibility header.
  for _, name in ipairs {
    "gets",
    "to_integer",
    "sph_bessel",
    "sph_besself",
    "sph_bessell",
  } do
    known[name] = true
  end
  for name, header in inc:gmatch("SYMBOL%(([%w_]+), None, <([%w_]+%.h)>%)") do
    if not known[name] then entries[name] = { header = header } end
  end
  local notes = {
    WEOF = "Compare a wide-character input result with `WEOF` before narrowing it to `wchar_t`. Use `ferror` to distinguish a read error from end of file.",
    TIME_UTC = "Pass this time base to `timespec_get` to request the current calendar time. Check for a zero return on failure.",
    MB_CUR_MAX = "Maximum bytes per multibyte character in the current locale. A call to `setlocale` can change it.",
    FILENAME_MAX = "Size in bytes of a character array that can hold the longest supported file name including its terminator.",
    FOPEN_MAX = "Minimum number of streams that the implementation guarantees can be open at once.",
    fenv_t = "Store a floating-point environment with `fegetenv` and restore it with `fesetenv`.",
    fexcept_t = "Opaque representation of floating-point status flags. Exchange it with `fegetexceptflag` and `fesetexceptflag`.",
    wctype_t = "Character class descriptor from `wctype`. Check for zero before passing it to `iswctype`.",
    wctrans_t = "Transformation descriptor from `wctrans`. Pass a nonzero descriptor to `towctrans` in the same locale.",
    signal = "Install a handler for `sig` and return the previous handler, or `SIG_ERR` on failure. The handler must obey the signal-safety restrictions of the target runtime.",
    SIGABRT = "Abnormal termination requested by `abort()`.",
    SIGFPE = "An erroneous arithmetic operation was detected. The exact conditions depend on the target.",
    SIGILL = "An invalid instruction was encountered.",
    SIGINT = "An interactive interruption request, commonly generated by the terminal.",
    SIGSEGV = "Invalid access to storage. Returning from the handler for a hardware fault is undefined.",
    SIGTERM = "A termination request sent to the program.",
  }
  ---Visit the header tree in stable order.
  ---@param dir string
  local function read(dir)
    local files = system.list_dir(dir)
    table.sort(files)
    for _, file in ipairs(files) do
      local full = dir .. "/" .. file
      if file:match("%.html$") then
        local text = gen.read(full)
        for row in text:gmatch('<tr class="t%-dsc[ "](.-)</tr>') do
          local ref = row:match('title="(c/[^"]+)"')
          local desc = row:match("</td>%s*<td>(.-)<br")
          if ref and desc then
            for word in row:gmatch("<span>([%w_]+)</span>") do
              if entries[word] then
                entries[word].path = ref:gsub(" ", "_")
                entries[word].doc = plain(desc)
              end
            end
          end
        end
      elseif system.get_file_info(full).type == "dir" then
        read(full)
      end
    end
  end
  read(pages .. "c")
  -- These rows live in the manual itself, without a page per constant.
  for _, ref in ipairs {
    "cpp/error/errno_macros",
    "c/types/limits",
    "c/types/integer",
  } do
    local text = gen.read(pages .. ref .. ".html")
    for row in text:gmatch('<tr class="t%-dsc[ "](.-)</tr>') do
      local symbols, prose =
        row:match("<td[^>]*>(.-)</td>%s*<td[^>]*>(.-)</td>")
      if symbols then
        local note = plain(prose:match("^(.-)<br") or prose)
        for name in symbols:gmatch("<span>([%w_]+)</span>") do
          if entries[name] and #note > 4 and not notes[name] then
            entries[name].path = ref
            notes[name] = note:gsub("%.$", "") .. "."
            if entries[name].header == "errno.h" then
              notes[name] = notes[name]
                .. " Compare `errno` with `"
                .. name
                .. "` only after a call reports failure."
            end
          end
        end
      end
    end
  end
  local types =
    { lconv = true, tm = true, timespec = true, jmp_buf = true, va_list = true }
  local macro = {
    va_arg = "(ap, type)",
    va_start = "(ap, last)",
    va_end = "(ap)",
    va_copy = "(dest, src)",
    offsetof = "(type, member)",
    setjmp = "(env)",
    fpclassify = "(x)",
    isfinite = "(x)",
    isinf = "(x)",
    isnan = "(x)",
    isnormal = "(x)",
    signbit = "(x)",
    isgreater = "(x, y)",
    isgreaterequal = "(x, y)",
    isless = "(x, y)",
    islessequal = "(x, y)",
    islessgreater = "(x, y)",
    isunordered = "(x, y)",
  }
  for _, name in ipairs(gen.keys(entries)) do
    local entry = entries[name]
    local page = entry.path and synopsis(pages .. entry.path)
    local forms = overloads(page, name)
    local header = entry.header
    local desc = page and page.doc
    if not desc or #desc < 12 or #desc > 600 then desc = entry.doc end
    desc = notes[name] or desc
    local sign, policy, bits = name:match("^(u?)int_(%a+)(%d+)_t$")
    if bits then
      local choice = policy == "fast" and "A fast" or "The smallest available"
      local signedness = sign == "u" and "unsigned" or "signed"
      desc = ("%s %s integer type with at least %s bits. Use an exact-width type for a fixed binary layout."):format(
        choice,
        signedness,
        bits
      )
      entry.path = "c/types/integer"
    end
    if not desc or #desc < 5 then
      if header == "errno.h" then
        desc = "Check `errno` for `"
          .. name
          .. "` after a call reports failure. Availability and numeric values depend on the implementation."
      elseif
        header == "limits.h"
        or header == "float.h"
        or header == "stdint.h"
      then
        desc = "Read the implementation's `"
          .. name
          .. "` limit from `<"
          .. header
          .. ">`. Do not assume the host and target use the same representation."
      else
        desc = "Include `<"
          .. header
          .. ">` to use `"
          .. name
          .. "`. Check the target implementation for availability."
      end
    end
    if name == "signal" then
      forms = { "void (*signal(int sig, void (*handler)(int)))(int);" }
    elseif types[name] or name:find("_t$") then
      forms = { "typedef struct " .. name .. " " .. name .. ";" }
    elseif macro[name] then
      forms = { "#define " .. name .. macro[name] }
    elseif
      #forms == 0
      and (
        name:match("^[%u_%d]+$")
        or name == "math_errhandling"
        or name == "L_tmpnam"
      )
    then
      forms = { "#define " .. name }
    end
    assert(#forms > 0, "Missing C prototype for " .. name)
    local group = groups[header] or {}
    groups[header] = group
    for _, form in ipairs(forms) do
      group[#group + 1] = describe(0, desc, entry.path, form)
    end
  end
  local reference = path .. "/reference"
  if not system.get_file_info(reference) then
    assert(common.mkdirp(reference))
  end
  for header, lines in pairs(groups) do
    Reader.scan(syntax, header, Scanner.lines(table.concat(lines, "\n\n")))
    gen.write(reference .. "/" .. header, table.concat(lines, "\n\n") .. "\n")
  end
  gen.write(reference .. "/LICENSE", gen.read(root .. "/LICENSE"))
end

gen.main(function(args)
  local src = assert(args[1], "Expected extracted cppreference HTML book")
  local input = src .. "/reference-input/"
  local inc = gen.read(input .. "std.inc")
  local xml = gen.read(src .. "/cppreference-doxygen-web.tag.xml")
  local pages = src .. "/reference/en/"
  local symbols, headers = {}, {}
  ---Group declarations by qualified name and declaring header.
  ---@param owner? string
  ---@param name string
  ---@param header string
  local function add(owner, name, header)
    local key = qualified(owner, name)
    if not symbols[key] then
      symbols[key] = { name = name, owner = owner, header = header }
    end
    return symbols[key]
  end
  for name, scope, header in
    inc:gmatch("SYMBOL%(([%w_]+), ([^,]+), <([%w_%.]+)>%)")
  do
    local owner = scope == "None" and "" or scope:sub(1, -3)
    if owner ~= "" or not name:find("%l") then add(owner, name, header) end
  end
  for kind, body in xml:gmatch('<compound kind="(%w+)">(.-)</compound>') do
    local owner = body:match("<name>(.-)</name>")
    local holder = symbols[owner]
    if holder and kind == "class" then
      holder.class = true
      holder.path = body:match("<filename>(.-)</filename>")
      holder.members = {}
    end
    if kind == "namespace" or holder then
      for category, member in body:gmatch('<member kind="(%w+)">(.-)</member>') do
        local name = member:match("<name>([%w_]+)")
        local path = member:match("<anchorfile>(.-)</anchorfile>")
        if name and path and not name:find("^operator") then
          local item = symbols[qualified(owner, name)]
          if holder and holder.members and name ~= holder.name then
            item = { name = name, owner = owner, header = holder.header }
            holder.members[name] = item
          end
          if item then
            item.path = path
            item.kind = category
          end
        end
      end
    end
  end
  -- The Doxygen file omits many newer entries, particularly range
  -- algorithms. Read their header summary rows from the same snapshot.
  local visited = {}
  for _, item in pairs(symbols) do
    local header = item.header
    if not visited[header] then
      visited[header] = true
      local file = pages .. "cpp/header/" .. header .. ".html"
      if system.get_file_info(file) then
        for row in gen.read(file):gmatch('<tr class="t%-dsc">(.-)</tr>') do
          local description = row:match("</td>%s*<td>(.-)</td>")
          if description then
            local doc = plain(description)
            for href, anchor in
              row:gmatch('<a href="%.%./([^"]+)%.html"[^>]*>(.-)</a>')
            do
              for name in anchor:gmatch("<span>([%w_:]+)</span>") do
                local symbol = symbols["std::" .. name] or symbols[name]
                if symbol and symbol.header == header then
                  symbol.path = symbol.path or "cpp/" .. href
                  symbol.summary = doc
                  if doc:find("function") then
                    symbol.kind = "function"
                  elseif
                    doc:find("constant")
                    or doc:find("variable")
                    or doc:find("enumeration")
                  then
                    symbol.kind = "variable"
                  elseif doc:find("class") or doc:find("type alias") then
                    symbol.kind = "type"
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  local count, calls = 0, 0
  ---Render a declaration and its nested members.
  ---@param item table
  ---@param depth integer
  ---@param out string[]
  local function render(item, depth, out)
    local page = item.path and synopsis(pages .. item.path)
    local forms = overloads(page, item.name)
    local full = qualified(item.owner, item.name)
    local doc = page and page.doc
    if (not doc or #doc < 12 or #doc > 600) and item.summary then
      doc = item.summary
    end
    if not doc or #doc < 12 or doc:find("TODO", 1, true) or #doc > 600 then
      doc = "Include `<" .. item.header .. ">` to use `" .. full .. "`."
    end
    if item.class then
      out[#out + 1] =
        describe(depth, doc, item.path, "class " .. item.name .. " {")
      for _, name in ipairs(gen.keys(item.members)) do
        render(item.members[name], depth + 1, out)
      end
      out[#out + 1] = string.rep("  ", depth) .. "};"
    elseif #forms > 0 then
      for _, form in ipairs(forms) do
        out[#out + 1] = describe(depth, doc, item.path, form)
        calls = calls + 1
      end
    elseif item.owner == "" then
      out[#out + 1] = describe(depth, doc, item.path, "#define " .. item.name)
    elseif
      item.kind == "variable"
      or item.name:match("_v$")
      or item.owner:find("::views$")
      or item.owner == "std::numbers"
    then
      out[#out + 1] =
        describe(depth, doc, item.path, "extern auto " .. item.name .. ";")
    elseif item.name == "timespec" then
      out[#out + 1] = describe(depth, doc, item.path, "class timespec;")
    elseif item.kind == "function" then
      out[#out + 1] =
        describe(depth, doc, item.path, "auto " .. item.name .. "(...);")
    else
      out[#out + 1] =
        describe(depth, doc, item.path, "class " .. item.name .. ";")
    end
    count = count + 1
  end
  for _, key in ipairs(gen.keys(symbols)) do
    local item = symbols[key]
    local scopes = headers[item.header] or {}
    scopes[item.owner] = scopes[item.owner] or {}
    table.insert(scopes[item.owner], item)
    headers[item.header] = scopes
  end
  for header, scopes in pairs(headers) do
    local body = {}
    for _, owner in ipairs(gen.keys(scopes)) do
      local depth = 0
      for part in owner:gmatch("[%w_]+") do
        body[#body + 1] = describe(
          depth,
          "Qualify names in `"
            .. owner
            .. "` after including `<"
            .. header
            .. ">`.",
          nil,
          "namespace " .. part .. " {"
        )
        depth = depth + 1
      end
      for _, item in ipairs(scopes[owner]) do
        render(item, depth, body)
      end
      for n = depth - 1, 0, -1 do
        body[#body + 1] = string.rep("  ", n) .. "}"
      end
    end
    write(header .. ".hpp", table.concat(body, "\n") .. "\n")
  end
  print(count .. " C++ declarations, " .. calls .. " signatures")
  write("LICENSE", [[
Descriptions and signatures adapted from cppreference.com contributors
(2025-02-09 offline edition). Each derived entry links to its source.
The reference material in this directory is redistributed under CC BY-SA 3.0.
https://en.cppreference.com/w/Cppreference:Copyright/CC-BY-SA

]] .. gen.read(input .. "CC-LICENSE") .. [[
 
Header associations derived from LLVM Clang StdSymbolMap.inc, licensed
under Apache 2.0 with LLVM exceptions.

]] .. gen.read(input .. "LLVM-LICENSE"))
  c_headers(input, pages, inc)
end)
