---Read installed command completion scripts as bounded, inert text.

-- Read literal completion specifications as data. Never source scripts,
-- run a command or expand a variable, even for a system installation.
local Completions = {}
local listed = "Listed by the installed shell completion."

---Recover a literal word without evaluating shell expansions.
---@param text string
local function literal(text) return text:match("^['\"]?([%a][%w_%-]*)['\"]?$") end

---Record a command choice and its optional description.
---@param groups table
---@param name string
---@param description? string
local function add(groups, name, description)
  local entry = groups[name]
  if not entry then
    entry = { description = description or listed, options = {} }
    groups[name] = entry
  elseif description and entry.description == listed then
    entry.description = description
  end
  return entry.options
end

---Zsh _arguments accepts exclusion groups, repeated switches, brace
---alternatives and argument actions after a bracketed description.
---@param line string
---@param options table
local function argument(line, options)
  local prefix, help = line:match("^['\"]([^%[]-)%[([^%]]+)%]")
  if not prefix or help:find("[$`]") then return end
  prefix = prefix:gsub("^%b()", ""):gsub("^%*", ""):gsub("['\"]", "")
  local alternatives = prefix:match("^%{([^}]+)%}") or prefix
  for flag in alternatives:gmatch("[^,]+") do
    local name =
      flag:gsub("=%-$", ""):gsub("[=+]$", ""):gsub("^(%-%w)%-$", "%1")
    if name:match("^%-[%w%._%-]+$") and not options[name] then
      options[name] = help:gsub("\\:", ":")
    end
  end
end

-- Parse literal fish 'complete' records. Ignore dynamic actions and
-- unfamiliar predicates rather than leaking conditional options globally.
local fish_keys = {
  command = "c",
  description = "d",
  arguments = "a",
  condition = "n",
  ["short-option"] = "s",
  ["long-option"] = "l",
  ["old-option"] = "o",
}

---Extract static options and subcommands from Fish completion declarations.
---@param line string
---@param name string
---@param groups table
---@param options table
local function fish(line, name, groups, options)
  if line:find("[$`]") then return end
  local fields, flags = {}, {}
  local pos = 9
  while pos <= #line do
    local _, last, key = line:find("^%s+%-([%a%-]+)", pos)
    if not key then return end
    pos = last + 1
    local _, stop, value = line:find("^%s+'([^']*)'", pos)
    if not stop then
      _, stop, value = line:find('^%s+"([^"]*)"', pos)
    end
    if not stop then
      _, stop, value = line:find("^%s+([^- %s][^%s]*)", pos)
    end
    if stop then
      pos = stop + 1
      if key:sub(1, 1) == "-" then
        key = fish_keys[key:sub(2)]
        if not key then return end
      else
        key = key:sub(-1)
      end
      fields[key] = value
      if key == "s" or key == "l" or key == "o" then
        if not value:match("^[%w_.%-]+$") then return end
        flags[#flags + 1] = (key == "l" and "--" or "-") .. value
      end
    end
  end
  if fields.c ~= name then return end
  local condition = fields.n or ""
  local children = condition:match("^__fish_seen_subcommand_from ([%w_ %-]+)$")
    or condition:match("^__fish_[%w_%-]+_using_command ([%w_ %-]+)$")
  if
    not children
    and condition ~= ""
    and condition ~= "__fish_use_subcommand"
    and not condition:match("^__fish_[%w_%-]*no_subcommand$")
    and not condition:match("^__fish_[%w_%-]*needs_command$")
  then
    return
  end
  ---Copy parsed flags to the current command or subcommand.
  ---@param dest table
  local function assign(dest)
    for _, flag in ipairs(flags) do
      dest[flag] = fields.d or listed
    end
  end
  if children then
    for child in children:gmatch("%S+") do
      assign(add(groups, child))
    end
  elseif #flags > 0 then
    assign(options)
  elseif fields.a and literal(fields.a) then
    add(groups, fields.a, fields.d)
  end
end

---Collect option spellings from literal command text.
---@param text string
---@param options table
local function switches(text, options)
  if text:find("[$`]") then return end
  for word in text:gmatch("%S+") do
    local flag = word:match("^(%-%-?[%w_][%w_%.%-]*)=?$")
    if flag and not options[flag] then options[flag] = listed end
  end
end

---Bash completion generators commonly keep a quoted word list in OPTS,
---split switch/verb arrays by argument type, or dispatch through a case
---label for each command. Read only literal lists, never interpolations.
---@param text string
---@param name string
---@param groups table
---@param options table
local function bash_lists(text, name, groups, options)
  local callback, pending, destination, selector
  local branches = {}
  for line in text:gmatch("[^\r\n]+") do
    if
      #line <= 2048
      and line:match("^%s*complete%s")
      and line:match("(%S+)%s*$") == name
    then
      callback = line:match("%-F%s+([%w_%-]+)")
      if callback then break end
    end
  end
  if not callback then return end
  ---Read a literal completion choice from the current list.
  ---@param value string
  local function consume(value)
    local stop = value:find(pending.quote, 1, true)
    if stop then value = value:sub(1, stop - 1) end
    if value:find("[$`]") or #pending.parts >= 128 then
      pending.invalid = true
    end
    if not pending.invalid then pending.parts[#pending.parts + 1] = value end
    if stop then
      if not pending.invalid then
        local words = table.concat(pending.parts, " ")
        if pending.verbs then
          for word in words:gmatch("%S+") do
            if literal(word) then add(groups, word) end
          end
        else
          switches(words, destination)
        end
      end
      pending = nil
    end
  end
  local array, action
  for raw in text:gmatch("[^\r\n]+") do
    local line = #raw <= 2048 and raw:match("^%s*(.-)%s*$") or ""
    local fn = line:match("^([%w_%-]+)%s*%(%)")
    if pending then
      consume(line)
    elseif fn then
      destination = fn == callback and options or nil
      array, action, selector = nil, nil, nil
    elseif destination then
      local parent, word = line:match("^([%w_%.%-]+),([%w_%-]+)%)$")
      local label = line:match("^([%w_%-]+)%)$")
      if parent == name then
        action = word
      elseif action then
        local variable, key = line:match('^([%w_]+)="([%w_%-]+)"$')
        if key then
          branches[key] = add(groups, action)
          selector = variable
        end
        action = nil
      elseif
        label
        and selector
        and (
          branches[label]
          or label == name
          or label:sub(1, #name + 2) == name .. "__"
        )
      then
        -- Ignore deeper dispatch arms. They are not top-level switches.
        destination = branches[label] or (label == name and options or {})
      elseif line == ")" then
        array = nil
      elseif line == "}" then
        destination = nil
      elseif line:sub(-2) == "=(" then
        array = line:match("([%w_]+)=%($")
      else
        local assignment = line:gsub("^local%s+", "")
        local key, quote, value = assignment:match("^([%w_]+)=([\"'])(.*)")
        if array then
          key = array
          quote, value = line:match("^%[[%w_]+%]=([\"'])(.*)")
        end
        if not quote then
          quote, value = line:match("compgen%s+%-W%s+([\"'])(.*)")
          key = "opts"
        end
        if quote then
          key = key:lower()
          local verbs = key == "verbs"
            or key == "commands"
            or key == "subcommands"
          if verbs or key == "opts" or key == "options" then
            pending = { quote = quote, verbs = verbs, parts = {} }
            consume(value)
          end
        end
      end
    end
  end
end

---Parse the supported completion file formats into a shared command record.
---@param text string
---@param name string
function Completions.parse(text, name)
  local groups, arrays, current = {}, {}, nil
  local options, functions, target = {}, {}, nil
  if text:find("compgen", 1, true) then
    bash_lists(text, name, groups, options)
  end
  local references, command_list = {}, true
  local dash, underscore = name .. "-", name:gsub("%-", "_") .. "_"
  for raw in text:gmatch("[^\r\n]+") do
    local line = #raw <= 2048 and raw:match("^%s*(.-)%s*$") or ""
    local list = line:sub(-2) == "=(" and line:match("([%w_]+)%+?=%($")
    local fn = line:match("^_([%w_%-]+)%s*%(%)")
      or line:match("||%s*_([%w_%-]+)%s*%(%)")
    local dest = target or options
    if fn then
      current, target = nil, nil
      local child
      if fn:sub(1, #dash) == dash then
        child = fn:sub(#dash + 1)
      elseif fn:sub(1, #underscore) == underscore then
        child = fn:sub(#underscore + 1):gsub("_", "-")
      end
      -- Retain function options until a command list confirms the name.
      -- A helper function alone is not evidence of a subcommand.
      -- A command-specific function may define its own list of actions.
      -- Only the main dispatcher or a command-list helper owns root names.
      command_list = fn == name or child == "commands" or child == "cmds"
      if child then
        local mode = child:match("^on%-(.+)$")
        if mode and options["--" .. mode] then
          child = "--" .. mode
          add(groups, child, options[child])
        end
        functions[child] = functions[child] or {}
        target = functions[child]
      elseif fn ~= name then
        target = {}
      end
    elseif line == "}" or line == "} &&" then
      target, current, command_list = nil, nil, true
    elseif line:sub(1, 9) == "complete " then
      local words, command =
        line:match("^complete%s+%-W%s+['\"]([^'\"]+)['\"]%s+(%S+)$")
      if command == name and not words:find("[$`]") then
        switches(words, options)
        for word in words:gmatch("%S+") do
          if literal(word) then add(groups, word) end
        end
      else
        fish(line, name, groups, options)
      end
    elseif list then
      current = list
      if not line:find("+=", 1, true) or not arrays[list] then
        arrays[list] = {}
      end
    elseif line == ")" then
      if current == "longopts" or current == "shortopts" then
        for flag, desc in pairs(arrays[current]) do
          dest[flag] = desc
        end
      end
      current = nil
    elseif
      current
      and command_list
      and (current:match("commands$") or current == "cmds")
      and not line:find("[#$`]")
    then
      local cmd, desc = line:match("^['\"]([%w_%-]+):(.+)['\"]$")
      if not cmd then
        cmd, desc = line:match("^([%w_%-]+):['\"](.+)['\"]$")
      end
      if cmd then
        add(groups, cmd, desc)
      elseif not line:find(":", 1, true) then
        for word in line:gmatch("%S+") do
          cmd = literal(word)
          if cmd then add(groups, cmd) end
        end
      end
    elseif
      current and (current:match("longopts$") or current:match("shortopts$"))
    then
      local flags = arrays[current]
      local ref = line:match("^%$%{([%w_]+)%[@%]%}$")
      if ref then
        for flag, desc in pairs(arrays[ref] or {}) do
          flags[flag] = desc
        end
      else
        local key = literal(line)
        if key then
          flags[(current:match("longopts$") and "--" or "-") .. key] = listed
        end
      end
    elseif line:find("[", 1, true) then
      local entry = line:match("^[%w_ ]+=(['\"].*)") or line
      -- A helper may populate a named array for another handler. Resolve
      -- literal references after the pass, regardless of definition order.
      if current then argument(entry, arrays[current]) end
      if target or not current or current:sub(1, 2) ~= "__" then
        argument(entry, dest)
      end
    elseif target and line:find("$", 1, true) then
      local ref = line:match("^%$([%w_]+)%s*\\?$")
        or line:match('^"%${%(@%)([%w_]+)}"')
      if ref then
        references[target] = references[target] or {}
        references[target][ref] = true
      end
    elseif line:find("comp", 1, true) then
      local child = line:match("^__[%w_]+comp_builtin%s+([%w_%-]+)")
      if child and functions[child] == target and target then
        add(groups, child)
      end
      local words = line:match("compgen%s+%-W%s+['\"]([^'\"]+)['\"]")
        or line:match("^__[%w_]+comp%s+['\"]([^'\"]+)['\"]")
      if words then switches(words, dest) end
    end
  end
  for word, group in pairs(groups) do
    for ref in pairs(references[functions[word]] or {}) do
      for flag, desc in pairs(arrays[ref] or {}) do
        group.options[flag] = desc
      end
    end
    for flag, desc in pairs(functions[word] or {}) do
      group.options[flag] = desc
    end
  end
  return groups, options
end

---Enumerate candidate completion files for an executable.
---@param name string
---@param executable? string
local function paths(name, executable)
  local list, seen = {}, {}
  ---Keep an eligible completion file in discovery order.
  ---@param path string
  local function file(path)
    path = path:gsub("/", PATHSEP)
    if not seen[path] then
      seen[path] = true
      list[#list + 1] = path
    end
  end
  ---Search the shared completion directories below this prefix.
  ---@param dir string
  local function share(dir)
    if not dir or dir == "" then return end
    file(dir .. "/zsh/site-functions/_" .. name)
    file(dir .. "/zsh/functions/_" .. name)
    if PLATFORM == "Mac OS X" then
      for _, version in ipairs(system.list_dir(dir .. "/zsh") or {}) do
        if version:match("^%d[%d.]*$") then
          file(dir .. "/zsh/" .. version .. "/functions/_" .. name)
        end
      end
    end
    for _, set in ipairs { "Unix", "Linux", "BSD", "Darwin" } do
      file(dir .. "/zsh/functions/Completion/" .. set .. "/_" .. name)
    end
    file(dir .. "/fish/completions/" .. name .. ".fish")
    file(dir .. "/fish/vendor_completions.d/" .. name .. ".fish")
    file(dir .. "/bash-completion/completions/" .. name)
    file(dir .. "/bash-completion/completions/" .. name .. ".bash")
    file(dir .. "/bash-completion/completions/_" .. name)
    file(dir .. "/" .. name .. "/completion/" .. name .. "-completion.bash")
  end
  local home = os.getenv("HOME") or os.getenv("USERPROFILE")
  local config = os.getenv("XDG_CONFIG_HOME") or home and home .. "/.config"
  if config then file(config .. "/fish/completions/" .. name .. ".fish") end
  share(os.getenv("XDG_DATA_HOME") or home and home .. "/.local/share")
  local root = executable and executable:match("^(.*)[/\\][^/\\]+[/\\][^/\\]+$")
  if root then
    share(root .. "/share")
    if PATHSEP == "\\" then share(root .. "/mingw64/share") end
  end
  local dirs = os.getenv("XDG_DATA_DIRS")
    or (PATHSEP == "/" and "/usr/local/share:/usr/share" or "")
  for dir in dirs:gmatch(PATHSEP == "/" and "[^:]+" or "[^;]+") do
    if #list >= 100 then break end
    share(dir)
  end
  return list
end

---Combine choices while preserving descriptions already found.
---@param into table
---@param flags table
local function merge(into, flags)
  for flag, desc in pairs(flags) do
    if not into[flag] or into[flag] == listed then into[flag] = desc end
  end
end

---Run all filesystem access and parsing on a worker. Even a single
---installed completion can be several hundred kilobytes long.
---@param name string
---@param executable? string
function Completions.read(name, executable)
  local groups, options = {}, {}
  local remaining = 1024 * 1024
  for _, path in ipairs(paths(name, executable)) do
    local stat = system.get_file_info(path)
    if
      stat
      and stat.type == "file"
      and stat.size > 0
      and stat.size <= remaining
    then
      local file = io.open(path, "rb")
      if file then
        local text = file:read(remaining)
        file:close()
        if text then
          remaining = remaining - #text
          local commands, flags = Completions.parse(text, name)
          merge(options, flags)
          for cmd, group in pairs(commands) do
            merge(add(groups, cmd, group.description), group.options)
          end
          if remaining <= 0 then break end
        end
      end
    end
  end
  if next(groups) or next(options) then
    return {
      name = name,
      language = "Shell script",
      kind = "function",
      options = options,
      subcommands = groups,
    }
  end
end

---Read and parse completion files outside the editor thread.
---@param id string
---@param name string
---@param executable? string
local function worker(id, name, executable)
  local out = require("thread").get_channel(id)
  local ok, tag = pcall(
    function()
      return require("plugins.slp.languages.sh.completions").read(
        name,
        executable
      )
    end
  )
  out:push({ tag = ok and tag or false })
end

local cache, count, running = {}, 0, 0

---Look up cached choices or request a background scan.
---@param name string
---@param doc core.doc
---@param executable? string
function Completions.lookup(name, doc, executable)
  if not name:match("^[%w_][%w_%.%+%-]*$") then return end
  local now = system.get_time()
  local hit = cache[name]
  if
    hit
    and hit.expires > now
    and (not executable or executable == hit.executable)
  then
    return hit.tag, hit.loading and hit
  end
  if running >= 4 then return end
  if count >= 64 then
    cache, count = {}, 0
  end
  count = count + 1
  local core = require "core"
  local thread = require "thread"
  local id = core.temp_filename(".slp-completion")
  local out = thread.get_channel(id)
  hit = { expires = now + 60, executable = executable }
  cache[name] = hit
  local job =
    thread.create("slp-completion", worker, id, name, executable or "")
  if not job then return end
  running = running + 1
  hit.loading = true
  core.add_thread(function()
    local result
    repeat
      coroutine.yield(0.01)
      result = out:first()
    until result or system.get_time() >= hit.expires
    if result then
      out:pop()
      hit.tag = result.tag or nil
    end
    hit.loading = false
    running = running - 1
  end)
  return nil, hit
end

return Completions
