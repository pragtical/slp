-- List one directory for a completion site. Resolve relative paths inside
-- the open project, or inside the document's directory for standalone files.
local core = require "core"
local common = require "core.common"
local thread = require "thread"

local Paths = {}

local function worker(id, root, directory, ignore, needle)
  local out = require("thread").get_channel(id)
  local ok, result = pcall(function()
    local match_ignore = require("core.common").match_ignore_rule
    local relative = ""
    local function kind(name)
      if name == "." or name == ".." or name == ".pragtical" then return end
      local path = relative .. name
      local info = system.get_file_info(root .. PATHSEP .. path)
      if info and not info.symlink and not match_ignore(path, info, ignore) then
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
  for part in folder:sub(#root + 2):gmatch("[^" .. PATHSEP .. "]+") do
    parts[#parts + 1] = part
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
    core.get_ignore_file_rules(),
    needle
  )
  if not job then
    core.warn("SLP directory search failed: %s", err)
    return
  end
  local state = { root = root, directory = directory, loading = true }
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

-- The package supplies the spelling and any extra patterns. Only the raw
-- directory inventory is cached, so two syntaxes can share the same scan.
function Paths.complete(items, partial, spec, listing)
  local entries = listing and listing.entries or {}
  local prefix = spec.prefix or spec.directory or ""
  local needle, count = partial:lower(), 0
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
    offer("../", "directory", "Continue in the parent directory.", 120)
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
