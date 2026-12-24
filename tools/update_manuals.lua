---Offline generator for the manuals archived by DevDocs. Run one target at
---a time so the largest reference books never occupy the same Lua state.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local common = require "core.common"
local json = require "core.json"
local sources = {}
local versions = {
  sass = { "sass", "Dart Sass 1.109.0, Sass contributors" },
  liquid = { "liquid", "Liquid 5.14.0, Shopify contributors" },
  powershell = {
    "powershell~7.7",
    "Microsoft PowerShell 7.7 command help, Microsoft, CC BY 4.0",
  },
  haxe = { "haxe", "Haxe 4.3.7, Haxe Foundation" },
  sh = { "bash", "Bash 5.3, Free Software Foundation" },
  make = { "gnu_make", "GNU Make 4.4, Free Software Foundation" },
  nix = { "nix", "Nix 2.34.9, Nix contributors" },
  perl = { "perl~5.44", "Perl 5.44.0, Larry Wall and the Perl contributors" },
  r = { "r", "R 4.4.2, the R Core Team and contributors" },
  erlang = { "erlang~29", "Erlang/OTP 29.2, the Erlang/OTP contributors" },
  fortran = { "gnu_fortran~16", "GNU Fortran 16.2.0, Free Software Foundation" },
  groovy = { "groovy~6.0", "Apache Groovy 6.0.1, Apache Software Foundation" },
  hs = { "haskell~9", "GHC 9.14.1 base library, the GHC contributors" },
  htaccess = {
    "apache_http_server",
    "Apache HTTP Server 2.4.64, Apache Software Foundation",
  },
  julia = { "julia~1.13", "Julia 1.13.4, the Julia contributors" },
  kotlin = { "kotlin~2", "Kotlin 2.5.0, JetBrains and Kotlin contributors" },
  nginx = { "nginx", "nginx 1.31.10, nginx contributors" },
  psql = {
    "postgresql~19",
    "PostgreSQL 19.0, PostgreSQL Global Development Group",
  },
  rust = { "rust", "Rust 1.100.1, the Rust Project contributors" },
}

---Collapse whitespace in a manual fragment.
---@param text string
local function clean(text) return (text:gsub("%s+", " "):match("^%s*(.-)%s*$")) end

---Decode a page fragment and remove HTML markup.
---@param text string
local function plain(text)
  return clean(
    (text or "")
      :gsub("<.->", "")
      :gsub("&lt;", "<")
      :gsub("&gt;", ">")
      :gsub("&amp;", "&")
      :gsub("&quot;", '"')
      :gsub("&#39;", "'")
      :gsub("&#x27;", "'")
      :gsub("&nbsp;", " ")
      :gsub(" ", " ")
      :gsub("&#160;", " ")
      :gsub("&#x2F;", "/")
  )
end

---Find a useful paragraph for a declaration.
---@param fragment string
local function paragraph(fragment)
  local text = plain(fragment and fragment:match("<p%f[^%a][^>]*>(.-)</p>"))
  if #text > 560 then text = text:match("^(.-%. )") or "" end
  return text
end

---Combine a summary with a usage example.
---@param text string
---@param usage? string
local function doc(text, usage)
  if not text or #text < 10 or not text:find("%a") or text:match("^TODO") then
    return usage
  end
  return text
end

---Locate a manual entry and optional fragment within the archive.
---@param db table
---@param entry table
local function page(db, entry)
  local key, anchor = entry.path:match("^([^#]+)#?(.*)$")
  local body = db[key]
  if not body or anchor == "" then return body, anchor end
  local start = body:find('id="' .. anchor .. '"', 1, true)
  if start then return body:sub(start, start + 10000), anchor end
end

---Collect the generated files for a manual refresh.
local function repo()
  local files = {}
  ---Append a declaration block to its destination file.
  ---@param path string
  ---@param block string
  local function append(path, block)
    if not files[path] then files[path] = {} end
    files[path][#files[path] + 1] = block
  end
  return append, files
end

---Extract Erlang module and function entries.
---@param entries table[]
---@param db table
---@param emit function
function sources.erlang(entries, db, emit)
  local seen = {}
  for _, entry in ipairs(entries) do
    local module, name, arity = entry.name:match("^([%w_]+):([%w_]+)%/(%d+)$")
    if module then
      local body = page(db, entry)
      if body then
        local path = module .. ".erl"
        if not seen[path] then
          emit(
            path,
            '-doc """\nErlang/OTP '
              .. entry.type:match("^[^/]+")
              .. " module. Call its exports as `"
              .. module
              .. ':Function(Args)`.\n""".\n-module('
              .. module
              .. ")."
          )
          seen[path] = true
        end
        local spec = plain(body:match("<pre[^>]*>(.-)</pre>"))
        local declaration = spec:match("^%-spec (.*)") or ""
        local args, result = declaration:match("^[^%(]+(%b())%s*%->%s*(.*)$")
        if not args then
          args = plain(body:match('^.-">(.-)<a ') or ""):match("%b()")
          if not args then
            local params = {}
            for n = 1, tonumber(arity) do
              params[n] = "Arg" .. n
            end
            args = "(" .. table.concat(params, ", ") .. ")"
          end
          result = "term()"
        end
        result = result:gsub("%.$", "")
        local ret, conditions = result:match("^(.-) when (.*)$")
        local text = doc(
          paragraph(body),
          "Call `"
            .. module
            .. ":"
            .. name
            .. args
            .. "` in the "
            .. module
            .. " module."
        )
        if conditions then
          text = text .. "\n  Types: `" .. conditions .. "`."
        end
        local line = "  -spec "
          .. name
          .. args
          .. " -> "
          .. (ret or result)
          .. "."
        if not seen[line .. path] then
          emit(path, '  -doc """\n  ' .. text .. '\n  """.\n' .. line)
          seen[line .. path] = true
        end
      end
    end
  end
end

---Read a named field from a manual definition list.
---@param body string
---@param name string
local function field(body, name)
  return plain(body:match("<dt>" .. name .. ":</dt>%s*<dd>(.-)</dd>"))
end

---Document Fortran intrinsics from their reference pages.
---@param entries table[]
---@param db table
---@param emit function
function sources.fortran(entries, db, emit)
  for _, entry in ipairs(entries) do
    local name = entry.name:match("^8%.%d+%. ([A-Z][A-Z_0-9]+)")
    local html = name and page(db, entry)
    if html then
      local summary = field(html, "Description")
      local usage = field(html, "Synopsis")
      if usage == "" then usage = field(html, "Syntax") end
      local category = field(html, "Class")
      local standard = field(html, "Standard")
      local result = field(html, "Return value")
      local subroutine = category:lower():find("subroutine")
        or usage:match("^CALL ")
      local typeref = "intrinsic"
      if not result:lower():match("same type") then
        local kind = result:match("^The result is an? ([A-Z]+)")
          or result:match("^The return value is an? ([A-Z]+)")
        if kind then typeref = kind:lower() end
      end
      local doclines = { "!> " .. doc(summary, "Use `" .. usage .. "`.") }
      if result ~= "" then table.insert(doclines, "!> " .. result) end
      if standard ~= "" then table.insert(doclines, "!> " .. standard) end
      local args = usage:match(name .. "%s*(%b())")
        or usage:match("%b()")
        or "()"
      local decl = subroutine and "subroutine" or typeref .. " function"
      emit(
        name:sub(1, 1) .. ".f90",
        table.concat(doclines, "\n")
          .. "\n"
          .. decl
          .. " "
          .. name
          .. args
          .. "\nend "
          .. (subroutine and "subroutine" or "function")
      )
    end
  end
end

---Collect Nginx directives with their syntax.
---@param entries table[]
---@param db table
---@param emit function
function sources.nginx(entries, db, emit)
  for _, entry in ipairs(entries) do
    local html = page(db, entry)
    if html then
      local table_text, after = html:match("^.-(<table.-</table>)(.*)$")
      local syntax = table_text
        and plain(table_text:match("Syntax:%s*</th>%s*<td>(.-)</td>"))
      local name = entry.name:match("^([%w_]+)%s*%(")
        or entry.name:match("^[%w_]+$")
      if syntax and syntax ~= "" and name then
        local context =
          plain(table_text:match("Context:%s*</th>%s*<td>(.-)</td>"))
        local summary = doc(
          paragraph(after),
          "Use `" .. syntax .. "` in a matching configuration block."
        )
        emit(
          entry.type .. ".api",
          "--- "
            .. summary
            .. "\n--- Valid contexts: `"
            .. context
            .. "`.\n---@directive "
            .. name
            .. "\n---@syntax "
            .. syntax
        )
      end
    end
  end
end

---Collect Apache directives usable in per-directory configuration.
---@param entries table[]
---@param db table
---@param emit function
function sources.htaccess(entries, db, emit)
  for _, entry in ipairs(entries) do
    if entry.type == "Directives" then
      local html = page(db, entry)
      if html then
        local fields = {}
        for key, value in html:gmatch("<th>(%w+):</th>%s*<td>(.-)</td>") do
          if not fields[key] then fields[key] = plain(value) end
        end
        local module, name = entry.name:match("^(.-): (.+)")
        if
          module
          and fields.Context
          and fields.Context:find(".htaccess", 1, true)
          and fields.Syntax
        then
          emit(
            module .. ".api",
            "--- "
              .. doc(fields.Description, "Use `" .. fields.Syntax .. "`.")
              .. "\n--- Module `"
              .. module
              .. "`."
              .. (fields.Override and " Requires `AllowOverride " .. fields.Override .. "`." or "")
              .. "\n---@directive "
              .. name
              .. "\n---@syntax "
              .. fields.Syntax
          )
        end
      end
    end
  end
end

---Attach a KDoc block to a declaration at the requested indentation.
---@param comment string
---@param signature? string
---@param indent? string
local function kdoc(comment, signature, indent)
  indent = indent or ""
  return indent
    .. "/** "
    .. comment:gsub("%*/", "* /")
    .. " */\n"
    .. indent
    .. signature
end

---Read Groovy types and members from the manual.
---@param entries table[]
---@param db table
---@param emit function
function sources.groovy(entries, db, emit)
  local seen = {}
  for _, entry in ipairs(entries) do
    local owner = entry.name:match("^([%w_]+)%.")
    local pkg = entry.type or ""
    if owner and pkg:match("^groovy%.") and not pkg:match("test") then
      local html = page(db, entry)
      local body = html and html:match('^id="[^"]*" class="method">(.-)</h3>')
      if body then
        local spec = plain(body)
          :gsub("^public ", "")
          :gsub("^abstract ", "")
          :gsub(" throws .*$", "")
        local name, args = spec:match(" ([%w_]+)(%b())$")
        if
          name
          and not spec:match("^private")
          and not spec:match("^protected")
        then
          local file = pkg:gsub("%.", "/") .. "/" .. owner .. ".groovy"
          if not seen[file] then
            emit(
              file,
              "import "
                .. pkg
                .. "."
                .. owner
                .. ";\n\n"
                .. kdoc(
                  "Use `" .. pkg .. "." .. owner .. "` to access these members.",
                  "class " .. owner .. " {"
                )
            )
            seen[file] = true
          end
          if not seen[file .. spec] then
            local desc = paragraph(html:match("</h3>(.-)<h3") or html)
            emit(
              file,
              kdoc(
                doc(desc, "Call `" .. owner .. "." .. name .. args .. "`."),
                spec .. ";",
                "  "
              )
            )
            seen[file .. spec] = true
          end
        end
      end
    end
  end
  for path, value in pairs(seen) do
    if path:match("%.groovy$") then emit(path, "}") end
  end
end

---Build Haskell interfaces from the indexed module pages.
---@param entries table[]
---@param db table
---@param emit function
function sources.hs(entries, db, emit)
  -- The search index omits some re-exports and record selectors. Read
  -- their declaring module and enclosing type from the Haddock anchors.
  local seen, fields = {}, {}
  for _, key in ipairs(gen.keys(db)) do
    if
      key:match("^libraries/base%-") and not key:find("/ghc-internal", 1, true)
    then
      local body = db[key]
      local record
      for pos, kind, name in body:gmatch('()id="([tv]):([%w_]+)" class="def"') do
        if kind == "t" then
          record = name
        elseif name:match("^%l") then
          local path = key .. "#v:" .. name
          entries[#entries + 1] = { path = path }
          if record and body:sub(pos - 22, pos):find("<dfn", 1, true) then
            fields[path] = record
          end
        end
      end
    end
  end
  for _, entry in ipairs(entries) do
    local lib = entry.path:match("libraries/base%-[^/]+/([^#]+)#v:")
    if lib and not lib:match("^ghc%-internal") then
      local html = page(db, entry)
      local record = fields[entry.path]
      if record and html then
        html = html:gsub("</dfn>", "</p>", 1):match("^(.-)</li>") or html
      end
      local spec = html and html:match('^.-class="def">(.-)</p>')
      if spec then
        local name, sig = plain(spec)
          :gsub(" Source.*$", "")
          :gsub(" infix.*$", "")
          :match("^([%a_][%w_']*) :: (.*)")
        if record and sig then sig = record .. " -> " .. sig end
        -- Haddock uses a table when individual arguments have prose.
        if not name then
          local rest = html:match("^.-</p>(.*)$")
          local arguments, following = rest:match(
            '^%s*<div class="subs arguments">(.-)</table>%s*</div>(.*)'
          )
          if arguments then
            local parts = {}
            for cell in arguments:gmatch('<td class="src">(.-)</td>') do
              parts[#parts + 1] = plain(cell)
            end
            sig = table.concat(parts, " "):match("^:: (.+)")
            name = sig and entry.path:match("#v:([%a_][%w_']*)$")
            html = "</p>" .. following
          end
        end
        if name and #sig < 600 then
          local mod = db[entry.path:match("^[^#]+")]:match("<h1[^>]*>(.-)</h1>")
          mod = plain(mod):match("([%u][%w_%.]+)") or entry.type
          local file = mod:gsub("%.", "/") .. ".hs"
          if not seen[file] then
            emit(
              file,
              "-- | Import `"
                .. mod
                .. "` to use the exported functions from `base`.\nmodule "
                .. mod
                .. " where"
            )
            seen[file] = true
          end
          if not seen[file .. name] then
            local desc = paragraph(
              html:match('</p>(.-)<p class="src"') or html:match("</p>(.*)$")
            )
            emit(
              file,
              "  -- | "
                .. doc(
                  desc,
                  "Apply `"
                    .. mod
                    .. "."
                    .. name
                    .. "` at type `"
                    .. sig
                    .. "`."
                )
                .. "\n  "
                .. name
                .. " :: "
                .. sig
            )
            seen[file .. name] = true
          end
        end
      end
    end
  end
end

---Extract Julia names and signatures from manual entries.
---@param entries table[]
---@param db table
---@param emit function
function sources.julia(entries, db, emit)
  local seen = {}
  for _, key in ipairs(gen.keys(db)) do
    if key:match("^base/") or key:match("^stdlib/") then
      for article in db[key]:gmatch("<article>(.-)</article>") do
        local binding =
          plain(article:match('class="docstring%-binding"[^>]*>(.-)</a>'))
        local scope, name = binding:match("^(.*)%.([%a_][%w_!]*)$")
        local signature =
          article:match("</summary>%s*<section>%s*<pre[^>]*>(.-)</pre>")
        if scope and signature and not name:match("^_") then
          local file = scope:gsub("%.", "/") .. ".jl"
          local used = scope ~= "Base" and scope ~= "Core"
          -- A signature may wrap after a semicolon or comma. Keep
          -- subsequent overloads on separate lines.
          signature = signature:gsub("([,;])%s*\n%s*", "%1 ")
          for line in signature:gmatch("[^\r\n]+") do
            local head = plain(line)
            local params, tail = head:match(name .. "(%b())(.*)$")
            if params and not seen[scope .. name .. params] then
              if not seen[file] then
                if used then emit(file, "using " .. scope) end
                seen[file] = true
              end
              local result = tail:match("%-> (.+)")
                or tail:match("^::(.+)$")
                or "Any"
              local text = doc(
                paragraph(article:match("</pre>(.*)$")),
                "Call `" .. scope .. "." .. name .. params .. "`."
              )
              emit(
                file,
                '"""\n'
                  .. text:gsub('"""', '" " "')
                  .. '\n"""\n'
                  .. name
                  .. params
                  .. "::"
                  .. result
              )
              seen[scope .. name .. params] = true
            end
          end
        end
      end
    end
  end
end

---Collect Kotlin declarations with KDoc descriptions.
---@param entries table[]
---@param db table
---@param emit function
function sources.kotlin(entries, db, emit)
  local seen = {}
  ---Group declarations by package and owning type.
  ---@param pkg string
  ---@param owner? string
  ---@param decl string
  ---@param description string
  local function write(pkg, owner, decl, description)
    local filename = owner or "_functions"
    -- UUID and Uuid are different receivers on a case-insensitive disk.
    if filename:match("^%u%u+$") or filename == "dynamic" then
      filename = "_" .. filename
    end
    local file = pkg:gsub("%.", "/") .. "/" .. filename .. ".kt"
    if seen[file .. decl] then return end
    if not seen[file] then
      emit(file, "package " .. pkg)
      seen[file] = true
    end
    emit(file, kdoc(description, decl))
    seen[file .. decl] = true
  end
  for _, entry in ipairs(entries) do
    local pkg = entry.type
    local body = entry.path:match("^api/core/kotlin%-stdlib/")
      and db[entry.path]
    if
      body
      and pkg
      and pkg:match("^kotlin")
      and entry.name:sub(1, #pkg + 1) == pkg .. "."
      and not seen[entry.path]
    then
      seen[entry.path] = true
      local relative = entry.name:sub(#pkg + 2)
      local parent = relative:match("^(.*)%.[^.]+$")
      local wanted = relative:match("([%w_]+)$")
      local at = 1
      while true do
        local first, last, pre =
          body:find('<pre data%-language="kotlin">(.-)</pre>', at)
        if not first then break end
        at = last + 1
        local line = plain(pre)
        local next_header = body:find('<pre data-language="kotlin">', at, true)
        local snippet = body:sub(
          at,
          math.min(at + 8000, next_header and next_header - 1 or #body)
        )
        local summary = plain(snippet:match('<p class="paragraph">(.-)</p>'))
        if entry.path:match("/index$") then
          -- Type pages repeat the full member list, including inherited
          -- methods. Each member has its own page in the index.
          local kind = line:match("(%a+) " .. wanted .. "%f[^%w_]")
          local head = kind and line:match(kind .. " " .. wanted .. "(%b<>)")
            or ""
          local base = line:match(wanted .. "[^:]- : (.+)$")
          local decl
          if kind == "typealias" then
            decl = "typealias "
              .. relative
              .. head
              .. " = "
              .. (line:match(" = (.+)") or "Any")
          elseif parent and line == wanted then
            decl = "const val " .. relative .. ": " .. parent
          else
            if kind ~= "interface" and kind ~= "object" then kind = "class" end
            decl = kind
              .. " "
              .. relative
              .. head
              .. (base and kind ~= "object" and " : " .. base or "")
              .. " {\n}"
          end
          write(
            pkg,
            parent or wanted,
            decl,
            doc(
              summary,
              "Use `"
                .. relative
                .. "` from `"
                .. pkg
                .. "`. See the [Kotlin reference](https://kotlinlang.org/"
                .. entry.path
                .. ".html)."
            )
          )
          break
        end
        local constructor = line:match("constructor%s*(%b())")
        if constructor and parent and parent:match("[^.]+$") == wanted then
          write(
            pkg,
            wanted,
            "class " .. parent .. constructor .. " {\n}",
            doc(
              summary,
              "Construct `"
                .. parent
                .. "` with `"
                .. parent
                .. constructor
                .. "`."
            )
          )
        end
        local kind, signature = line:match("^.-%f[%a](fun) (.*)$")
        if not kind then
          kind, signature = line:match("^.-%f[%a](va[lr]) (.*)$")
        end
        if signature then
          local generics = signature:match("^(%b<>)%s+") or ""
          local tail = clean(signature:sub(#generics + 1))
          local name, args, result =
            tail:match("([%a_][%w_]*)(%b())%s*:%s*(.*)$")
          if not name and kind == "fun" then
            name, args = tail:match("([%a_][%w_]*)(%b())$")
            result = "Unit"
          end
          if not name and kind ~= "fun" then
            name, result = tail:match("([%a_][%w_]*):%s*(.+)$")
            args = ""
          end
          if
            name
            and name == wanted
            and result
            and result ~= ""
            and #args < 4096
            and #result < 2048
          then
            local extension = tail:match("^(.-)%." .. name .. "[(:]")
            local receiver = extension or parent
            local owner = receiver
              and receiver:gsub("%b<>", ""):match("([%a_][%w_]*)%??$")
            local prefix = owner and receiver .. "." or ""
            result = result:gsub(" = .*$", "")
            local decl = kind
              .. " "
              .. (generics ~= "" and generics .. " " or "")
              .. prefix
              .. name
              .. args
              .. ": "
              .. result
            local usage = "Use `"
              .. prefix
              .. name
              .. args
              .. "`"
              .. (
                result == "Unit" and " for its side effects."
                or " to obtain `" .. result .. "`."
              )
            local description = doc(summary, usage)
            if extension then
              description = description .. "\n * @see " .. entry.name
            end
            write(pkg, owner, decl, description)
          end
        end
      end
    end
  end
end

---Recover PostgreSQL usage forms and descriptions.
---@param entries table[]
---@param db table
---@param emit function
function sources.psql(entries, db, emit)
  local seen = {}
  for _, key in ipairs(gen.keys(db)) do
    if key:match("^functions%-") then
      for row in db[key]:gmatch('<td [^>]-class="func_table_entry">(.-)</td>') do
        -- Several signatures can share one description and example list.
        local pattern = '<p class="func_signature">(.-)</p>'
        local details = row:gsub(pattern, "")
        for html in row:gmatch(pattern) do
          local name = html:match('<code class="function"[^>]*>([%w_]+)</code>')
          if name then
            local line = plain(html)
            local args, result = line:match("(%b()).-→ (.+)$")
            if args and result then
              local decl = "CREATE FUNCTION "
                .. name
                .. args
                .. " RETURNS "
                .. result
                .. ";"
              if not seen[decl] then
                local summary = doc(
                  paragraph(details),
                  "Use `" .. name .. args .. "` to obtain `" .. result .. "`."
                )
                for text in details:gmatch("<p>(.-)</p>") do
                  local example = plain(text)
                  if
                    #example < 220
                    and example:find(name .. "(", 1, true)
                    and example:find("→", 1, true)
                  then
                    summary = summary .. "\n-- `" .. example .. "`"
                    break
                  end
                end
                emit(key:sub(11) .. ".sql", "-- " .. summary .. "\n" .. decl)
                seen[decl] = true
              end
            end
          end
        end
      end
    end
  end
end

---Convert a qualified Rust owner into a relative output path.
---@param owner string
local function rustpath(owner) return owner:gsub("::", "/") end

---Collect Rust type pages and associated declarations.
---@param entries table[]
---@param db table
---@param emit function
function sources.rust(entries, db, emit)
  local pages, types, aliases, paths = {}, {}, {}, {}
  -- Index each page's method anchors once. Large enums have thousands of
  -- links and inherited methods. Searching from byte one for each signature
  -- makes processing them quadratic.
  for _, entry in ipairs(entries) do
    local path, category = entry.path:match("^(std/.*/([%w_]+)%.[^/#]+)$")
    if not path then
      path, category = entry.path:match("^(std/([%w_]+)%.[^/#]+)$")
    end
    if
      category
      and category ~= "fn"
      and category ~= "macro"
      and category ~= "constant"
    then
      types[path] = entry.name
    end
  end
  ---Reuse the output path allocated to this type.
  ---@param owner string
  local function filename(owner)
    if paths[owner] then return paths[owner] end
    local file = rustpath(owner) .. ".rs"
    if aliases[file:lower()] then file = rustpath(owner) .. "_type.rs" end
    assert(not aliases[file:lower()], owner)
    paths[owner] = file
    aliases[file:lower()] = true
    return file
  end
  local opened, seen = {}, {}
  for _, entry in ipairs(entries) do
    local path, anchor = entry.path:match("^(std/[^#]+)#?(.*)$")
    local html = path and db[path]
    local name = entry.name:match("([%w_]+)$")
    if html and name then
      local owner = types[path]
      local summary, signature
      local key = filename(owner or entry.type .. "::_module")
      if owner and anchor == "" then
        summary = doc(
          paragraph(html),
          "Use `" .. owner .. "` to access this standard library type."
        )
        if not opened[key] then
          emit(
            key,
            (owner:find("::", 1, true) and "use " .. owner .. ";\n\n" or "")
              .. "/// "
              .. summary
              .. "\nimpl "
              .. name
              .. " {"
          )
          opened[key] = true
        end
      elseif
        owner and (anchor:match("^method%.") or anchor:match("^tymethod%."))
      then
        if not pages[path] then
          local anchors = {}
          for pos, id in html:gmatch('()id="([^"]+)"') do
            anchors[id] = pos
          end
          pages[path] = anchors
        end
        local pos = pages[path][anchor]
        local body = pos and html:sub(pos, pos + 4500)
        if body then
          signature =
            plain(body:match('<pre class="code%-header"[^>]*>(.-)</pre>'))
          summary = paragraph(body:match('<div class="docblock">(.-)</div>'))
        end
      elseif not owner and anchor == "" and path:match("/fn%.") then
        signature =
          plain(html:match('<pre class="rust item%-decl"[^>]*>(.-)</pre>'))
        summary = paragraph(html)
      end
      if signature and signature:find("fn ", 1, true) then
        local head = signature:match("fn (.*)")
        local args, tail =
          head:gsub("^([%w_]+)%b<>", "%1"):match("^[%w_]+%s*(%b())(.*)$")
        if args then
          local result = tail:match("^%s*%->%s*(.+)") or "()"
          result = clean(result:gsub(" where .*$", ""):gsub("[;{].*$", ""))
          if result == "" then result = "()" end
          local full = entry.name .. args
          if not seen[full] then
            seen[full] = true
            local text = doc(
              summary,
              "Use `" .. entry.name .. args .. "` to obtain `" .. result .. "`."
            )
            local pad = owner and "  " or ""
            local line = pad
              .. "/// "
              .. text
              .. "\n"
              .. pad
              .. "pub fn "
              .. name
              .. args
              .. " -> "
              .. result
              .. " { unimplemented!() }"
            if not owner then
              local scope = entry.type
              line = "use " .. scope .. "::" .. name .. ";\n" .. line
            end
            emit(key, line)
          end
        end
      end
    end
  end
  for file in pairs(opened) do
    emit(file, "}")
  end
end

---Read Sass functions with their module requirements.
---@param entries table[]
---@param db table
---@param emit function
function sources.sass(entries, db, emit)
  ---Format the module's Sass import hint.
  ---@param module string
  local function requirement(module)
    return "\n---@requires sass:" .. module .. ' @use "sass:' .. module .. '";'
  end

  local colors = {
    color = "Create a color with three channels in the specified color space. Pass an optional alpha after a slash.",
    hsl = "Create a color from hue, saturation and lightness. Use a slash for alpha in the space-separated form.",
    hwb = "Combine hue, whiteness and blackness. Use percentages for the last two channels.",
    lab = "Create a Lab color from lightness and the green–red and blue–yellow axes.",
    lch = "Create a color from lightness, chroma and hue in the LCH color space.",
    oklab = "Create an Oklab color. Adjust lightness while keeping the two color axes fixed.",
    oklch = "Create an Oklch color. Keep lightness and chroma fixed to vary only the hue.",
    rgb = "Create a color from red, green and blue channels. Use `rgb(255 0 0 / 50%)` for translucent red.",
  }
  colors.rgba, colors.hsla = colors.rgb, colors.hsl

  -- A block can combine several signatures, global aliases and a scoped
  -- name. Balanced argument lists also handle defaults that contain calls.
  ---Extract signatures from a manual page.
  ---@param page string
  local function declarations(page)
    local body =
      db[page]:gsub('<pre class="signature', '\n@entry<pre class="signature')
    for signature, after in
      (body .. "\n@entry"):gmatch(
        '<pre class="signature[^>]*>(.-)</pre>(.-)\n@entry'
      )
    do
      local code = plain(signature)
      local result = code:match("//=>%s*(.+)$")
      local variable = code:match("^(%w+%.%$[%w_%-]+)")
      local module_name = code:match("^(%w+%.[%w_%-]+)%(")
      ---Split a qualified Sass name into its module and member.
      ---@param qualified string
      ---@param args? string
      local function add(qualified, args)
        local module, name = qualified:match("^(%w+)%.(.+)$")
        name = name or qualified
        local label = name .. (args or "")
        local summary = doc(
          paragraph(after),
          "Use `" .. qualified .. (args or "") .. "` in a Sass expression."
        )
        if page == "modules" and colors[name] then
          summary = colors[name]
        elseif not module and module_name then
          summary = summary
            .. "\n--- Deprecated in Dart Sass 1.80. Use `"
            .. module_name
            .. "()` instead."
        elseif not module and page == "modules/color" then
          summary = summary
            .. "\n--- Legacy color function. Prefer `color.adjust()` with an explicit color space."
        end
        local block = "--- "
          .. summary
          .. (variable and "\n---@constant " or "\n---@function ")
          .. label
        if module then
          block = block .. "\n---@scope " .. module .. requirement(module)
        end
        if result and #result < 75 and args then
          block = block .. "\n---@return " .. result
        end
        emit((module or "globals") .. ".api", block)
      end
      if variable then
        add(variable)
      else
        for name, args in code:gmatch("([%w_%.%-]+)(%b())") do
          add(name, args)
        end
      end
    end
  end
  for _, module in ipairs({
    "color",
    "list",
    "map",
    "math",
    "meta",
    "selector",
    "string",
  }) do
    emit(
      module .. ".api",
      '--- Load `@use "sass:'
        .. module
        .. '";` before accessing this module.\n---@module '
        .. module
        .. "\n---@container "
        .. module
        .. requirement(module)
    )
    declarations("modules/" .. module)
  end
  declarations("modules")
end

---Generate Liquid filters and tags with argument hints.
---@param entries table[]
---@param db table
---@param emit function
function sources.liquid(entries, db, emit)
  local arguments = {
    append = "value",
    at_least = "minimum",
    at_most = "maximum",
    ceil = "",
    concat = "array",
    date = "format",
    default = "fallback, allow_false",
    divided_by = "divisor",
    join = "separator",
    map = "property",
    minus = "number",
    modulo = "divisor",
    plus = "number",
    prepend = "value",
    remove = "text",
    remove_first = "text",
    remove_last = "text",
    replace = "text, replacement",
    replace_first = "text, replacement",
    replace_last = "text, replacement",
    round = "places",
    slice = "start, length",
    sort = "property",
    sort_natural = "property",
    split = "separator",
    times = "number",
    truncate = "length, ending",
    truncatewords = "count, ending",
    where = "property, value",
    find = "property, value",
    find_index = "property, value",
    has = "property, value",
    reject = "property, value",
  }
  for _, entry in ipairs(entries) do
    local name = entry.name
    local filter = entry.type == "Filters"
    if (filter or entry.type == "Tags") and name:match("^[%l_]+$") then
      local html = page(db, entry)
      if html then
        local sample =
          plain(html:match('<pre [^>]*data%-language="liquid"[^>]*>(.-)</pre>'))
        local summary =
          doc(paragraph(html), "Use `" .. name .. "` in a Liquid template.")
        local params = arguments[name] or ""
        local sig = filter
            and "function " .. name .. "(input" .. (params ~= "" and ", " .. params or "") .. ")"
          or "keyword " .. name
        local text = "--- " .. summary .. "\n---@" .. sig
        if #sample > 0 and #sample < 240 then
          text = text .. "\n---@example " .. sample
        end
        emit(entry.type .. ".api", text)
      end
    end
  end
end

---Extract commands and descriptions from the PowerShell manual.
---@param entries table[]
---@param db table
---@param emit function
function sources.powershell(entries, db, emit)
  for _, entry in ipairs(entries) do
    local name = entry.name
    local html = db[entry.path]
    if html and name:match("^%w+%-%w+$") then
      local synopsis = html:match('id="synopsis">(.-)<h2')
      local summary = paragraph(synopsis)
      local syntax = html:match('id="syntax">(.-)<h2')
      local outputs = paragraph(html:match('id="outputs">(.-)<h2'))
      if syntax and #summary > 3 then
        local seen, parameters = {}, {}
        local section = html:match('id="parameters">(.-)<h2') or ""
        section = section:gsub("<h3", "\1<h3")
        for param, body in section:gmatch("<h3[^>]*>%-([%w_]+)</h3>([^\1]*)") do
          local description =
            paragraph((body:gsub("<blockquote.->.-</blockquote>", "")))
          if #description > 3 and not description:find("#>", 1, true) then
            parameters[param] = description
          end
        end
        for block in syntax:gmatch("<pre[^>]*>(.-)</pre>") do
          local line = plain(block)
          local args, help = {}, {}
          for param, tail in line:sub(#name + 1):gmatch("%-([%w_]+)([^%-]*)") do
            local typ = tail:match("^%]?%s*<([%w_%[%].]+)>") or "switch"
            args[#args + 1] = "[" .. typ .. "]$" .. param
            if parameters[param] then
              help[#help + 1] = "\n.PARAMETER "
                .. param
                .. "\n"
                .. parameters[param]
            end
          end
          if line:sub(1, #name) == name and not seen[line] then
            local note = outputs:match("^[%w%.%[%]]+$")
                and #outputs < 120
                and "\n.OUTPUTS\n" .. outputs
              or ""
            local text = "<#\n.SYNOPSIS\n"
              .. summary
              .. "\n\n`"
              .. line
              .. "`"
              .. table.concat(help)
              .. note
              .. "\n#>"
            emit(
              entry.type .. ".ps1",
              text
                .. "\nfunction "
                .. name
                .. " { param("
                .. table.concat(args, ", ")
                .. ") }"
            )
            seen[line] = true
          end
        end
      end
    end
  end
end

---Collect Nix built-ins and their documented usage.
---@param entries table[]
---@param db table
---@param emit function
function sources.nix(entries, db, emit)
  for _, entry in ipairs(entries) do
    if entry.type == "builtins" then
      local name = entry.name:match("^builtins%.([%w_']+)$")
      local body = page(db, entry)
      if name and body then
        local example = plain(body:match("<code>(.-)</code>"))
        local args = example:match("^builtins%.[%w_']+%s+(.+)")
        local tag = args
            and "function " .. name .. "(" .. args:gsub("%s+", ", ") .. ")"
          or "constant " .. name
        local desc = doc(
          paragraph(body),
          "Evaluate `" .. example .. "` in a Nix expression."
        )
        emit(
          "builtins.api",
          "--- "
            .. desc
            .. "\n--- `"
            .. example
            .. "`\n---@"
            .. tag
            .. "\n---@scope builtins"
        )
      end
    end
  end
end

---Extract command explanations from the shell reference.
---@param entries table[]
---@param db table
---@param emit function
function sources.sh(entries, db, emit)
  local seen = {}
  for _, entry in ipairs(entries) do
    local command = entry.type == "Builtin Commands"
    local variable = entry.type == "Parameters and Variables"
    local name = entry.name
    if
      (command or variable)
      and name:match("^[%a_][%w_]*$")
      and not seen[name]
    then
      local body = page(db, entry)
      if body and body:find("<dd") then
        local details = body:match("<dd.-%>(.-)</dd>") or body
        local text = paragraph(details)
        local usage = plain(details:match("<pre[^>]*>(.-)</pre>"))
        if #text > 5 then
          local kind = command and "function " or "variable "
          local tail = command and "\n---@return status" or ""
          if command and usage:sub(1, #name) == name and #usage < 340 then
            tail = tail .. "\n---@syntax " .. usage
            local switches = {}
            local section = body:match("^(.-)<dt id=") or body
            for label, answer in
              section:gmatch("<dt>(.-)</dt>%s*<dd[^>]*>(.-)</dd>")
            do
              local flag = plain(label):match("^(%-[%w@])%f[^%w]")
              local help = paragraph(answer)
              if flag == "-N" and usage:find("[+N | -N", 1, true) then
                -- N is a numeric placeholder for a directory stack index.
                flag = nil
              end
              if flag and #help > 3 then
                switches[flag] = switches[flag]
                    and switches[flag] .. " " .. help
                  or help
              end
            end
            for _, flag in ipairs(gen.keys(switches)) do
              tail = tail .. "\n---@option " .. flag .. " " .. switches[flag]
            end
          end
          emit(
            command and "commands.api" or "variables.api",
            "--- " .. text .. "\n---@" .. kind .. name .. tail
          )
          seen[name] = true
        end
      end
    end
  end
end

---Collect Make functions and special names.
---@param entries table[]
---@param db table
---@param emit function
function sources.make(entries, db, emit)
  local seen = {}
  for _, key in ipairs(gen.keys(db)) do
    local body = db[key]
    for declaration, details in
      body:gmatch("<dt[^>]*>(.-)</dt>%s*<dd[^>]*>(.-)</dd>")
    do
      local syntax = plain(declaration)
      local name, args = syntax:match("^%$%(([%a%-]+)%s+(.+)%)$")
      if
        name
        and not seen[syntax]
        and #args < 180
        and not args:find("%$%(")
      then
        local desc =
          doc(paragraph(details), "Expand `" .. syntax .. "` in a makefile.")
        emit(
          "functions.api",
          "--- "
            .. desc
            .. "\n---@function "
            .. name
            .. "("
            .. args
            .. ")\n---@return text\n---@syntax "
            .. syntax
        )
        seen[syntax] = true
      end
    end
  end
end

---Read Perl built-ins from the manual's function index.
---@param entries table[]
---@param db table
---@param emit function
function sources.perl(entries, db, emit)
  local body = assert(db.perlfunc)
  local seen = {}
  for group, details in
    body:gmatch('(<dt [^>]-class="function".-)</dt>%s*<dd>(.-)</dd>')
  do
    local text = paragraph(details)
    for head in (group .. "</dt>"):gmatch('<dt [^>]-class="function">(.-)</dt>') do
      local usage = plain(head)
      local name, args = usage:match("^([%a_][%w_]*)%s*(.*)$")
      if name and not seen[usage] and #args < 160 then
        local desc = doc(
          text,
          "Use `" .. usage .. "`. See `perldoc -f " .. name .. "` for details."
        )
        emit(
          "functions.pod",
          "=pod\n\n"
            .. desc
            .. "\n\n=cut\n=head2 "
            .. name
            .. "("
            .. args
            .. ")"
        )
        seen[usage] = true
      end
    end
  end
end

---Include packages shipped with the base distribution. Recommended
---packages such as Matrix have independent versions and licenses.
---@param entries table[]
---@param db table
---@param emit function
function sources.r(entries, db, emit)
  local packages = {
    base = true,
    compiler = true,
    datasets = true,
    graphics = true,
    grDevices = true,
    grid = true,
    methods = true,
    parallel = true,
    splines = true,
    stats = true,
    stats4 = true,
    tcltk = true,
    tools = true,
    utils = true,
  }
  local seen = {}
  for _, entry in ipairs(entries) do
    local pkg = entry.type
    local name = entry.name
    if packages[pkg] and name:match("^[%a.][%w_.]*$") then
      local body = db[entry.path]
      local usage = body and body:match("<h3>Usage</h3>%s*<pre[^>]*>(.-)</pre>")
      if usage then
        local details = body:match("<h3>Description</h3>(.-)<h3>") or body
        local desc = doc(paragraph(details), plain(body:match("<h2>(.-)</h2>")))
        local file = pkg .. ".R"
        local rx = name:gsub("%.", "%%.")
        local calls = "\n" .. usage:gsub("<.->", ""):gsub("##[^\n]*", "")
        -- Literal parentheses in defaults such as c("(", "function")
        -- must not affect nesting. Mask strings without shifting bytes.
        local masked = calls
          :gsub("\\.", "  ")
          :gsub('%b""', function(text) return (" "):rep(#text) end)
        for start, stop in masked:gmatch("\n%s*" .. rx .. "()%b()()") do
          local args = plain(calls:sub(start, stop - 1))
          local id = file .. name .. args
          if #args < 1500 and #desc > 4 and not seen[id] then
            if pkg ~= "base" and not seen[file] then
              emit(
                file,
                "#' R standard package `"
                  .. pkg
                  .. "`. Qualify exported names with `"
                  .. pkg
                  .. "::`.\n`"
                  .. pkg
                  .. "` <- new.env()"
              )
              seen[file] = true
            end
            local indent = pkg == "base" and "" or "  "
            emit(
              file,
              indent
                .. "#' "
                .. desc
                .. "\n"
                .. indent
                .. name
                .. " <- function"
                .. args
                .. " NULL"
            )
            seen[id] = true
          end
        end
      end
    end
  end
end

---Convert Haxe manual entries to documented declarations.
---@param entries table[]
---@param db table
---@param emit function
function sources.haxe(entries, db, emit)
  local seen = {}
  for _, entry in ipairs(entries) do
    local pkg = entry.type
    local key = entry.path:match("^([^#]+)")
    local body = db[key]
    if
      body
      and not seen[key]
      and (pkg == "std" or pkg:match("^haxe") or pkg:match("^sys"))
    then
      seen[key] = true
      local owner = entry.name:match("^([%w_]+)")
      if pkg ~= "std" then owner = key:match("([^/]+)$") end
      local full = plain(body:match("<h1[^>]*>(.-)</h1>"))
      owner = full:match("([%u][%w_]+)") or owner
      if owner and owner:lower() == key:match("([^/]+)$") then
        local file = key .. ".hx"
        local source = body:match("<p>import <a [^>]*>([%w_%.]+)</a>")
        local module = source and source .. "." .. owner
          or pkg ~= "std" and pkg .. "." .. owner
          or owner
        local enum = body:find('<h2 class="section">Values</h2>', 1, true)
        if module ~= owner then emit(file, "import " .. module .. ";") end
        local intro = body:match('class="availability".-</p>(.-)<h') or ""
        local usage = "Import `" .. module .. "` to access its members."
        if owner == module then
          usage = "The core type `"
            .. module
            .. "` is available without an import."
        end
        emit(
          file,
          kdoc(
            doc(paragraph(intro), usage),
            (enum and "enum " or "class ") .. owner .. " {"
          )
        )
        local members = body
          :gsub('<div class="_attribution">.*$', "")
          :gsub("<h3 ", "\n@member<h3 ")
        for signature, text in
          (members .. "\n@member"):gmatch(
            "<h3 [^>]*><code>(.-)</code></h3>(.-)\n@member"
          )
        do
          local static = signature:find("label%-static") and "static " or ""
          local sig =
            plain(signature:gsub('<span class="label[^"]*">.-</span>', ""))
          sig = sig:gsub("‑>", "->")
          local name, args, result =
            sig:match("^([%w_]+%b<>)%s*(%b())%s*:%s*(.+)$")
          if not name then
            name, args, result = sig:match("^([%w_]+)%s*(%b())%s*:%s*(.+)$")
          end
          local decl
          if enum and (sig:match("^[%w_]+$") or sig:match("^[%w_]+%b()$")) then
            decl = sig .. ";"
          elseif sig:match("^new%b()$") then
            decl = "function " .. sig .. ": Void"
          elseif name then
            decl = "function " .. name .. args .. ": " .. result
          else
            name, result = sig:match("^([%w_]+)%s*:%s*(.+)$")
            if name then decl = "var " .. name .. ": " .. result end
          end
          if decl and #decl < 700 then
            local help = paragraph(text)
            if enum and help == "" then
              help = sig:find("(", 1, true)
                  and "Construct a `" .. owner .. "` value with `" .. sig .. "`."
                or "Match the `"
                  .. sig
                  .. "` case of `"
                  .. owner
                  .. "` in a switch expression."
              if owner == "Option" then
                help = sig == "None"
                    and "Represents an absent value. Handle `None` alongside `Some(value)` when matching an option."
                  or "Wrap a value in an option. Use `case Some(value)` to bind it in a switch expression."
              end
            end
            emit(
              file,
              kdoc(
                doc(
                  help,
                  "Use `"
                    .. owner
                    .. "."
                    .. sig
                    .. "` in the `"
                    .. module
                    .. "` API."
                ),
                static .. decl,
                "  "
              )
            )
          end
        end
        emit(file, "}")
      end
    end
  end
end

---The DevDocs database is a flat map of page names to HTML. Core JSON
---repeatedly appends to the decoded string on each escape. Split this
---particular wire format into pages to avoid quadratic work on long books.
---@param raw string
local function pages(raw)
  local result, offset = {}, 2
  local escapes = {
    ['"'] = '"',
    -- A raw NUL cannot occur in a JSON string. Use it to protect escaped
    -- backslashes in samples such as the literal text "\\u1234".
    ["\\"] = "\0",
    ["/"] = "/",
    n = "\n",
    r = "\r",
    t = "\t",
    b = "\b",
    f = "\f",
  }
  assert(raw:sub(1, 1) == "{")
  while true do
    local key, start = raw:match('^"([^"\\]+)":"()', offset)
    assert(key, "Invalid page at byte " .. offset)
    local stop = start
    repeat
      stop = assert(raw:find('"[,}]', stop))
      local n = stop - 1
      while raw:sub(n, n) == "\\" do
        n = n - 1
      end
      if (stop - n) % 2 == 1 then break end
      stop = stop + 1
    until false
    local text = raw:sub(start, stop - 1)
    result[key] = text
      :gsub("\\(.)", escapes)
      :gsub(
        "\\u([dD][89aAbB]%x%x)\\u([dD][c-fC-F]%x%x)",
        function(hi, lo)
          return utf8.char(
            0x10000
              + (tonumber(hi, 16) - 0xd800) * 1024
              + tonumber(lo, 16)
              - 0xdc00
          )
        end
      )
      :gsub("\\u(%x%x%x%x)", function(code)
        local value = tonumber(code, 16)
        assert(value < 0xd800 or value > 0xdfff, "Unpaired UTF-16 surrogate")
        if value == 0 then return "\\u0000" end
        return utf8.char(value)
      end)
      :gsub("%z", "\\")
    if raw:sub(stop + 1, stop + 1) == "}" then break end
    offset = stop + 2
  end
  return result
end
gen.main(function(args)
  local key, src = args[1], args[2]
  local ref = assert(versions[key], "Expected a manual target")
  ---Read one part of the cached reference.
  ---@param part string
  local function load(part)
    local raw = gen.read(src .. "/" .. ref[1] .. "-" .. part)
    if part == "db" then return pages(raw) end
    return assert(json.decode(raw))
  end
  local emit, files = repo()
  sources[key](load("index").entries, load("db"), emit)
  local out = gen.languages .. "/" .. key .. "/libraries/stdlib/manual/"
  local count = 0
  for path, blocks in pairs(files) do
    local file = out .. path
    local parent = common.dirname(file)
    if not system.get_file_info(parent) then assert(common.mkdirp(parent)) end
    gen.write(file, table.concat(blocks, "\n\n") .. "\n")
    count = count + #blocks
  end
  assert(count > 0, key)
  print(key, count)
  gen.write(
    out .. "LICENSE",
    "Interfaces adapted from "
      .. ref[2]
      .. ".\nhttps://devdocs.io/"
      .. ref[1]
      .. "/\n\n"
      .. gen.read(src .. "/" .. key .. ".LICENSE")
  )
end)
