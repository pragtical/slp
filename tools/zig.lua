---Refresh the public std namespace from Zig's installed source tree. Parse
---the published interfaces only. Imports in examples and tests are private.

local common = require "core.common"
local Scanner = require "plugins.slp.scanners.scanner"
local Reader = require "plugins.slp.scanners.interface"
local Documentation = require "plugins.slp.protocol.documentation"
local syntax = require("plugins.slp.languages.zig.rules").interface

---Trim surrounding whitespace.
---@param s string
local function trim(s) return s:match("^%s*(.-)%s*$") end

---Normalize spacing in Zig signatures.
---@param s string
local function compact(s)
  return trim(s:gsub("%s+", " "):gsub("%(%s+", "("):gsub(",%s*%)", ")"))
end

---Keep documentation with a usable summary.
---@param text string
local function comment(text)
  if not Documentation.has_summary(text) then return end
  return trim(text)
end

---Read source lines for declaration scanning.
---@param gen table
---@param path string
local function source(gen, path)
  local lines = Scanner.lines(gen.read(path))
  for i, row in ipairs(lines) do
    lines[i] = row:gsub("%s+$", "")
  end
  return lines
end

---Zig's SDK uses zig fmt. A nested type body is indented by four spaces.
---Limit extraction to its direct public declarations and fields.
---@param rows string[]
---@param index integer
local function members(rows, index)
  local body = {}
  for i = index + 1, #rows do
    local line = rows[i]
    if line:find("^}") then return body end
    body[#body + 1] = line:gsub("^    ", "")
  end
end

---Gather the introductory notes for a module.
---@param rows string[]
local function heading(rows)
  local notes = {}
  for _, row in ipairs(rows) do
    local text = row:match("^//!%s?(.*)")
    if not text then break end
    notes[#notes + 1] = text
  end
  return comment(table.concat(notes, "\n"))
end

---Recover existing documentation for declarations being regenerated.
---@param gen table
---@param out string
local function previous(gen, out)
  local docs = {}
  for _, file in ipairs(system.list_dir(out)) do
    if file:match("%.zig$") then
      local rows = Scanner.lines(gen.read(out .. "/" .. file))
      for _, item in ipairs(Reader.scan(syntax, file, rows)) do
        local key = (item.scope or "")
          .. "."
          .. item.name
          .. (item.signature or "")
        docs[key] = item.documentation
      end
    end
  end
  return docs
end

---Join a declaration spread across multiple source lines.
---@param rows string[]
---@param index integer
local function signature(rows, index)
  local source = ""
  for j = index, math.min(index + 60, #rows) do
    local row = rows[j]:gsub("//.*$", "")
    source = source .. " " .. trim(row)
    local args, result = source:match("fn%s+[%w_]+%s*(%b())%s*(.-)%s*{%s*$")
    if args and result ~= "" then return compact(args), compact(result) end
    if row:match(";%s*$") then return end
  end
end

---Write a documented and indented Zig declaration.
---@param lines string[]
---@param indent string
---@param note string
---@param declaration string
local function emit(lines, indent, note, declaration)
  lines[#lines + 1] = ""
  for text in (trim(note) .. "\n"):gmatch("(.-)\n") do
    lines[#lines + 1] = indent .. "///" .. (text ~= "" and " " .. text or "")
  end
  lines[#lines + 1] = indent .. declaration
end

---@param gen table
return function(gen)
  local root = assert(gen.run("zig", "env"):match('%.std_dir = "([^"]+)"'))
  local out = gen.languages .. "/zig/libraries/stdlib"
  local docs = previous(gen, out)
  local active, files = {}, {}
  ---Start each interface with its standard library import.
  local function output() return { 'const std = @import("std");' } end
  local scan
  ---Walk nested declarations and imports while tracking active source files.
  ---@param path string
  ---@param owner string
  ---@param data string[]
  ---@param indent string
  ---@param rows string[]
  ---@param container? string
  function scan(path, owner, data, indent, rows, container)
    if not container then active[path] = true end
    local notes = {}
    for index, line in ipairs(rows) do
      local note = line:match("^///%s?(.*)")
      if note then
        notes[#notes + 1] = note
      else
        local binding = line:match("^pub (const) ") or line:match("^pub (var) ")
        local name = binding and line:match("^pub %w+ ([%w_]+)")
        local method = line:match("^pub [%w ]-fn%s+([%w_]+)")
        if name or method then
          local qualified = owner .. "." .. (name or method)
          local doc = comment(table.concat(notes, "\n"))
          if method then
            local args, result = signature(rows, index)
            if args then
              local use = "`" .. qualified .. args .. "`"
              local help = doc
                or docs[qualified .. args]
                or (
                  "Call "
                  .. use
                  .. ". The result type is `"
                  .. result
                  .. "`."
                )
              emit(
                data,
                indent,
                help,
                "pub fn "
                  .. method
                  .. args
                  .. " "
                  .. result
                  .. " { unreachable; }"
              )
            end
          else
            local spec = line:match('= @import%("([%w_./-]+%.zig)"%);%s*$')
            local child = spec
              and system.absolute_path(common.dirname(path) .. "/" .. spec)
            local shape = line:match("= ([^{}]+){$")
            local kind = shape and shape:match("(%w+)%s*%b()%s*$")
              or (shape and shape:match("(%w+)%s*$"))
            local body = (kind == "struct" or kind == "enum" or kind == "union")
              and members(rows, index)
            if body then
              emit(
                data,
                indent,
                doc
                  or (
                    "The `"
                    .. qualified
                    .. "` "
                    .. kind
                    .. " in `"
                    .. owner
                    .. "`."
                  ),
                "pub const " .. name .. " = " .. kind .. " {"
              )
              scan(path, qualified, data, indent .. "  ", body, kind)
              data[#data + 1] = indent .. "};"
            elseif
              child
              and not active[child]
              and system.get_file_info(child)
            then
              local next_rows = source(gen, child)
              local chunk = output()
              local pad = ""
              emit(
                chunk,
                pad,
                doc
                  or heading(next_rows)
                  or docs[qualified]
                  or (
                    "Access `"
                    .. qualified
                    .. '` after `const std = @import("std");`.'
                  ),
                "pub const " .. name .. " = struct {"
              )
              scan(child, qualified, chunk, pad .. "  ", next_rows)
              chunk[#chunk + 1] = pad .. "};"
              local folder = owner:sub(5):gsub("%.", "/")
              local file = qualified .. ".zig"
              files[folder ~= "" and folder .. "/" .. file or file] = chunk
            else
              local value = line:match("=%s*(.-);%s*$")
              local typ = line:match("^pub %w+ [%w_]+:%s*([^=]+)%s*=")
              local expr = value or "undefined"
              local help = doc
                or docs[qualified]
                or (
                  "Use `"
                  .. qualified
                  .. "` from `"
                  .. owner
                  .. "`."
                  .. (
                    value and " Defined as `" .. value .. "`."
                    or " See `"
                      .. common.basename(path)
                      .. "` for the target-specific definition."
                  )
                )
              local decl = "pub "
                .. binding
                .. " "
                .. name
                .. (typ and ": " .. trim(typ) or "")
                .. " = "
                .. expr
                .. ";"
              emit(data, indent, help, decl)
            end
          end
        elseif container == "enum" or container == "union" then
          local member = line:match("^([%w_]+)%s*[,=:]")
          if member and member ~= "_" and line:match(",%s*$") then
            emit(
              data,
              indent,
              comment(table.concat(notes, "\n"))
                or (
                  "Use `."
                  .. member
                  .. "` when a `"
                  .. owner
                  .. "` value is expected."
                ),
              member .. ","
            )
          end
        elseif container == "struct" then
          local member, typ = line:match("^([%w_]+):%s*(.-),%s*$")
          if member then
            local field = typ:match("^(.-) = ") or typ
            local default = typ:match(" = (.+)$")
            local usage = default and (" Defaults to `" .. default .. "`.")
              or ""
            emit(
              data,
              indent,
              comment(table.concat(notes, "\n"))
                or (
                  "Field of `"
                  .. owner
                  .. "` with type `"
                  .. field
                  .. "`."
                  .. usage
                ),
              member .. ": " .. field .. ","
            )
          end
        end
        notes = {}
      end
    end
    if not container then active[path] = nil end
  end
  local data = output()
  emit(
    data,
    "",
    docs[".std"]
      or 'Import the standard library with `const std = @import("std");`.',
    "pub const std = struct {"
  )
  scan(root .. "/std.zig", "std", data, "  ", source(gen, root .. "/std.zig"))
  data[#data + 1] = "};"
  files["std.zig"] = data
  local count = 0
  for file, chunk in pairs(files) do
    count = count + #Reader.scan(syntax, file, chunk)
  end
  for file, chunk in pairs(files) do
    local path = out .. "/" .. file
    if not system.get_file_info(common.dirname(path)) then
      assert(common.mkdirp(common.dirname(path)))
    end
    gen.write(path, table.concat(chunk, "\n") .. "\n")
  end
  print("zig", count)
end
