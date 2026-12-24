---A process-local command inventory. Never execute a PATH entry or place
---machine-specific paths in a project's database.

local Executables = {}

---Choose the platform's executable-file check when one is available.
local function executable_check()
  -- Pragtical's file info has no POSIX mode bits. LuaJIT can ask the OS
  -- directly, including for scripts and symlink targets.
  local ok, ffi = pcall(require, "ffi")
  if ok then
    ffi.cdef("int access(const char *pathname, int mode);")
    ---@param path string
    return function(path) return ffi.C.access(path, 1) == 0 end -- X_OK
  end
end

---Enumerate executable names in search order and publish batches to the
---caller.
---@param options table
---@param publish function
function Executables.scan(options, publish)
  local windows = options.separator == "\\"
  local endings, seen, visited = {}, {}, {}
  local check
  if windows then
    for extension in options.extensions:gmatch("[^;]+") do
      endings[extension:lower()] = true
    end
  else
    check = executable_check()
  end
  local list, size = {}, 0
  for folder in options.path:gmatch(windows and "[^;]+" or "[^:]+") do
    local dir = folder:gsub('^"(.*)"$', "%1")
    if windows then dir = dir:gsub("/", "\\") end
    if
      dir:sub(1, 1) ~= options.separator
      and not (windows and dir:match("^%a:\\"))
    then
      dir = options.cwd .. options.separator .. dir
    end
    if dir:sub(-1) ~= options.separator then dir = dir .. options.separator end
    local key = windows and dir:lower() or dir
    if not visited[key] then
      visited[key] = true
      local entries = system.list_dir(dir) or {}
      if windows then
        -- Resolve collisions inside a directory in PATHEXT order.
        table.sort(entries, function(a, b)
          ---Compare executable suffixes using the platform search order.
          ---@param file string
          local function order(file)
            local ext = file:match("(%.%w+)$")
            return ext
                and options.extensions:lower():find(ext:lower() .. ";", 1, true)
              or math.huge
          end
          return order(a) < order(b)
        end)
      end
      for _, file in ipairs(entries) do
        local name = file
        if windows then
          local base, extension = file:match("^(.*)(%.[^%.]+)$")
          name = extension and endings[extension:lower()] and base:lower()
        end
        if name and not seen[name] and name:match("^[%w_][%w_%.%+%-]*$") then
          local path = dir .. file
          local info = system.get_file_info(path)
          if info and info.type == "file" and (not check or check(path)) then
            seen[name] = true
            list[name], size = path, size + 1
            if size >= 128 then
              if not publish(list) then return end
              list, size = {}, 0
            end
          end
        end
      end
    end
  end
  if size > 0 then publish(list) end
end

---Send discovered commands and the final status over the worker channel.
---@param id string
---@param options table
local function worker(id, options)
  local out = require("thread").get_channel(id)
  local ok, err = pcall(function()
    require("plugins.slp.completion.executables").scan(
      options,
      function(list) return out:push(list) end
    )
  end)
  out:push(ok and true or tostring(err))
end

---Start or reuse the command inventory for the active workspace.
---@param workspace slp.workspace
function Executables.prepare(workspace)
  local current = workspace.commands
  if current and current.next_check > system.get_time() then return end
  local path = os.getenv("PATH") or ""
  local extensions = (os.getenv("PATHEXT") or ".COM;.EXE;.BAT;.CMD") .. ";"
  local cwd = system.getcwd()
  local now = system.get_time()
  if
    current
    and current.path == path
    and current.extensions == extensions
    and current.cwd == cwd
    and (current.loading or now < current.expires)
  then
    current.next_check = now + 1
    return
  end
  local core = require "core"
  local thread = require "thread"
  local id = core.temp_filename(".slp-path")
  local out = thread.get_channel(id)
  local state = {
    path = path,
    extensions = extensions,
    cwd = cwd,
    loading = true,
    next_check = now + 1,
    expires = now + 60,
    names = current
        and current.path == path
        and current.extensions == extensions
        and current.cwd == cwd
        and current.names
      or {},
  }
  workspace.commands = state
  local job, err = thread.create(
    "slp-path",
    worker,
    id,
    { path = path, extensions = extensions, separator = PATHSEP, cwd = cwd }
  )
  if not job then
    state.loading = false
    core.warn("SLP command search failed: %s", err)
    return
  end
  core.add_thread(function()
    local names = {}
    while workspace.commands == state do
      local batch = out:first()
      if batch then
        out:pop()
        if type(batch) ~= "table" then
          state.loading = false
          if batch == true then
            state.names = names
          else
            core.warn("SLP command search failed: %s", batch)
          end
          return
        end
        for name, filename in pairs(batch) do
          local prefix = name:sub(1, 1):lower()
          names[prefix] = names[prefix] or {}
          names[prefix][name] = filename
        end
      end
      coroutine.yield(batch and 0 or 0.01)
    end
  end)
end

return Executables
