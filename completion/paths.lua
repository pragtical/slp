---List one directory for a completion site. Resolve relative paths inside
---the open project, or inside the document's directory for standalone files.

local core = require "core"
local common = require "core.common"
local thread = require "thread"
local Scanner = require "plugins.slp.scanners.scanner"

local Paths = {}

---Match only the operand. In particular, an import reference under the
---caret still belongs to the language's normal navigation rules.
---@param spec table
---@param text string
---@param start integer
---@param col integer
---@param doc core.doc
local function operand(spec, text, start, col, doc)
  local marker = text:sub(start, start)
  local close = spec.delimiters and spec.delimiters[marker]
  local quotes = spec.quotes or [["']]
  if marker ~= "" and quotes:find(marker, 1, true) then close = marker end
  local first, last, closed = start
  if close then
    first = start + 1
    if first > col then return end
    last = text:find(close, first, true)
    closed = last ~= nil
    if not last then
      last = spec.trailing and text:find(spec.trailing, first)
        or text:find("[\r\n]", first)
        or #text + 1
    end
  elseif spec.bare then
    marker = ""
    last = text:match("^" .. spec.bare .. "()", first)
  end
  if not last or col < first or col > last then return end
  local raw = text:sub(first, last - 1)
  if spec.reject and raw:find(spec.reject) then return end
  local partial = text:sub(first, col - 1)
  ---Format the directory entry under the active operand policy.
  ---@param entry string
  ---@param directory boolean
  local function format(entry, directory)
    if entry:find("[\\%c]") then return end
    if close and entry:find(close, 1, true) then return end
    if not close and not entry:match("^" .. spec.bare .. "$") then return end
    if spec.reject and entry:find(spec.reject) then return end
    if spec.directories then return directory and entry:sub(1, -2) end
    if spec.format then return spec.format(entry, marker) end
    return entry
  end
  local paths = {
    directory = partial:match("^.*/") or "",
    parents = not spec.directories,
    format = format,
  }
  if spec.backslash and partial:find("\\", 1, true) then
    paths.prefix = partial:match("^.*[/\\]") or ""
    paths.directory = paths.prefix:gsub("\\", "/")
    paths.parent = "..\\"
    ---Rewrite the inserted spelling while retaining the file description.
    ---@param entry string
    ---@param directory? boolean
    paths.format = function(entry, directory)
      local name, help = format(entry, directory)
      if name then return (name:gsub("/$", "\\")), help end
    end
  end
  local configure = spec.modules or spec.configure
  if configure and configure(paths, partial, marker, raw) == false then
    return
  end
  if spec.modules then
    -- A cached import can outlive its spelling between buffer scans.
    ---Match an indexed import against its original source line.
    ---@param ref table
    paths.module_reference = function(ref)
      local source = doc.lines[ref.line]
      if not source or #source >= 4096 then return false end
      for quote in quotes:gmatch(".") do
        if source:find(quote .. ref.spec .. quote, 1, true) then return true end
      end
      return false
    end
  end
  if paths.directory:find("^/") or paths.directory:find("[:\\%c]") then
    return
  end
  ---Retain the surrounding path and replace only this component.
  ---@param name string
  ---@param tag slp.tag
  local function insert(name, tag)
    if paths.rewrite then name = paths.rewrite(name) end
    local more = tag.kind == "directory" and not spec.directories
    local suffix = close or ""
    local offset = #name + (more and 0 or #suffix)
    return closed and name or name .. suffix, offset, more
  end
  return first, last, "file", { paths = paths, insert = insert }
end

---Find an operand introduced in code on this line or the preceding line.
---@param rules table
---@param doc core.doc
---@param line integer
---@param col integer
---@param previous? string
local function match_operand(rules, doc, line, col, previous)
  local text = doc.lines[line]
  local source = previous .. text
  local folded
  for _, spec in ipairs(rules.file_paths) do
    if spec.fold and not folded then folded = source:lower() end
    for _, pattern in ipairs(spec) do
      local pos = 1
      while pos <= col + #previous do
        local start, stop = (spec.fold and folded or source):find(pattern, pos)
        if not start or stop >= col + #previous then break end
        if stop >= #previous and (previous == "" or start <= #previous) then
          local first, last, kind, groups =
            operand(spec, text, stop + 1 - #previous, col, doc)
          if
            first
            and not (
              spec.exclude and source:sub(1, start - 1):find(spec.exclude)
            )
          then
            local row = previous == "" and line or line - 1
            local role = Scanner.caret(rules, doc, row, start)
            if
              role ~= "literal"
              and role ~= "comment"
              and role ~= "annotation"
            then
              return first, last, kind, groups
            end
          end
        end
        if pattern:sub(1, 1) == "^" then break end
        pos = math.max(start + 1, stop + 1)
      end
    end
  end
end

---Return the path span and insertion policy without changing navigation.
---@param rules table
---@param doc core.doc
---@param line integer
---@param col integer
function Paths.context(rules, doc, line, col)
  if not rules.file_paths then return end
  local text = doc.lines[line]
  if #text >= 4096 then return end
  local first, last, kind, groups = match_operand(rules, doc, line, col, "")
  if first then return first, last, kind, groups end
  if line > 1 and #doc.lines[line - 1] < 4096 and text:find("^%s*%p") then
    return match_operand(rules, doc, line, col, doc.lines[line - 1])
  end
end

---List eligible entries in one directory and narrow large listings by prefix.
---@param id string
---@param root string
---@param directory string
---@param ignore? table
---@param needle string
local function worker(id, root, directory, ignore, needle)
  local out = require("thread").get_channel(id)
  local ok, result = pcall(function()
    local match_ignore = require("core.common").match_ignore_rule
    local relative = ""
    ---Classify the entry before applying any package filter.
    ---@param name string
    local function kind(name)
      if name == "." or name == ".." or (ignore and name == ".pragtical") then
        return
      end
      local path = relative .. name
      local info = system.get_file_info(root .. PATHSEP .. path)
      if
        info
        and not info.symlink
        and (not ignore or not match_ignore(path, info, ignore))
      then
        return info.type
      end
    end
    for name in directory:gmatch("[^/]+") do
      if kind(name) ~= "dir" then return {} end
      relative = relative .. name .. PATHSEP
    end
    local names = system.list_dir(root .. PATHSEP .. relative) or {}
    -- Narrow a large directory before statting files so that a typed
    -- prefix can still reach entries beyond the first batch.
    local result = {}
    if #names > 2048 then
      local matches = {}
      for _, name in ipairs(names) do
        if name:sub(1, #needle):lower() == needle then
          matches[#matches + 1] = name
        end
      end
      names = matches
      result.prefix, result.limited = needle, #matches > 2048
    end
    table.sort(names)
    local entries = {}
    for i = 1, math.min(2048, #names) do
      local name = names[i]
      local entry = kind(name)
      if entry and not name:find("[\r\n]") then
        entries[#entries + 1] = name .. (entry == "dir" and "/" or "")
      end
    end
    result.entries = entries
    return result
  end)
  out:push(ok and result or tostring(result))
end

---Resolve a requested directory within the project or standalone document
---root.
---@param filename string
---@param spec table
local function location(filename, spec)
  local folder = filename and common.dirname(filename)
  local directory = spec.directory
  if
    not folder
    or not directory
    or directory:find("^/")
    or directory:find("[:\\%c]")
  then
    return
  end
  local project = core.find_project(filename)
  local root = project and project.path or folder
  local parts = {}
  if not spec.rooted then
    for part in folder:sub(#root + 2):gmatch("[^" .. PATHSEP .. "]+") do
      parts[#parts + 1] = part
    end
  end
  for part in directory:gmatch("[^/]+") do
    if part == ".." then
      if not spec.parents or #parts == 0 then return end
      table.remove(parts)
    elseif part ~= "." then
      if PLATFORM == "Windows" and part:find("[. ]$") then return end
      parts[#parts + 1] = part
    end
  end
  return root, table.concat(parts, "/")
end

---Reuse an eligible listing or start an asynchronous scan for this location.
---@param workspace slp.workspace
---@param filename string
---@param spec table
---@param partial string
function Paths.request(workspace, filename, spec, partial)
  local root, directory = location(filename, spec)
  if not root then return end
  -- Stop before punctuation that the package might escape or encode.
  local prefix = spec.prefix or spec.directory
  local needle = partial:sub(#prefix + 1):match("^[%w_.%-]*"):lower()
  local current = workspace.paths
  if
    current
    and current.root == root
    and current.directory == directory
    and current.include_ignored == spec.include_ignored
    and (not current.prefix or needle:sub(1, #current.prefix) == current.prefix)
    and (not current.limited or needle == current.prefix)
    and (current.loading or system.get_time() < current.expires)
  then
    return current
  end
  local id = core.temp_filename(".slp-directory")
  local out = thread.get_channel(id)
  local job, err = thread.create(
    "slp-directory",
    worker,
    id,
    root,
    directory,
    not spec.include_ignored and core.get_ignore_file_rules() or false,
    needle
  )
  if not job then
    core.warn("SLP directory search failed: %s", err)
    return
  end
  local state = {
    root = root,
    directory = directory,
    include_ignored = spec.include_ignored,
    loading = true,
  }
  workspace.paths = state
  core.add_thread(function()
    while workspace.paths == state do
      local result = out:first()
      if result then
        out:pop()
        if type(result) == "table" then
          state.entries = result.entries
          state.prefix, state.limited = result.prefix, result.limited
        else
          core.warn("SLP directory search failed: %s", result)
        end
        state.loading, state.expires = false, system.get_time() + 3
        return
      end
      coroutine.yield(0.01)
    end
  end)
  return state
end

---The package supplies the spelling and any extra patterns. Only the raw
---directory inventory is cached, so two syntaxes can share the same scan.
---@param items table
---@param partial string
---@param spec table
---@param listing? table
function Paths.complete(items, partial, spec, listing)
  local entries = listing and listing.entries or {}
  local prefix = spec.prefix or spec.directory or ""
  local needle, count = partial:lower(), 0
  ---Rank a directory entry under its insertion spelling.
  ---@param leaf string
  ---@param kind string
  ---@param help? string
  ---@param rank? integer
  local function offer(leaf, kind, help, rank)
    local name = prefix .. leaf
    if count >= 100 or name:sub(1, #needle):lower() ~= needle then return end
    items[name] = {
      tag = { kind = kind },
      desc = help,
      rank = rank,
    }
    count = count + 1
  end
  if spec.patterns then spec.patterns(entries, offer) end
  if spec.parents and listing and listing.directory ~= "" then
    offer(
      spec.parent or "../",
      "directory",
      "Continue in the parent directory.",
      120
    )
  end
  for _, entry in ipairs(entries) do
    if count >= 100 then break end
    local directory = entry:sub(-1) == "/"
    local spelling, help = entry
    if spec.format then
      spelling, help = spec.format(entry, directory)
    end
    if spelling then
      if directory then
        offer(spelling, "directory", help or "Continue in this directory.", 250)
      else
        offer(spelling, "file", help or "File relative to this document.", 180)
      end
    end
  end
end

return Paths
