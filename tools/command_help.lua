---Convert a captured help page into inert interface data. Recognize the
---aligned columns used by argparse, Cobra, clap and similar CLI formatters.

local Help = {}

---Normalize whitespace in a captured help field.
---@param text string
local function field(text) return text:gsub("%s+", " "):match("^%s*(.-)%s*$") end

---Attach a description to each alias of an option.
---@param options table
---@param labels string
---@param description string
local function add_options(options, labels, description)
  for part in labels:gmatch("[^,]+") do
    local flag = part:match("^%s*([%-/]%-?[%w_?][%w_%.%-]*)")
    if flag then options[flag] = description end
  end
end

---Extract option and subcommand records from a captured help page.
---@param name string
---@param page string
function Help.parse(name, page)
  assert(
    #page <= 1024 * 1024 and not page:find("%z"),
    "Expected at most 1 MiB of plain help text"
  )
  local result = { options = {}, subcommands = {} }
  local commands, pending, last, usage_block, continuation
  ---Flush the current option with all continuation lines.
  local function finish()
    if not last then return end
    local desc = field(table.concat(last.lines, " ")):gsub("^=%s+", "")
    if last.cmd then
      result.subcommands[last.cmd] = desc
    else
      add_options(result.options, last.labels, desc)
    end
    last = nil
  end
  page = page:gsub("\27%[[%d;]*m", ""):gsub("\r", ""):gsub("\t", "    ")
  for raw in (page .. "\n"):gmatch("([^\n]*)\n") do
    local line = #raw < 4096 and raw or ""
    local col = line:find("%S")
    if last and col and col >= last.col then
      last.lines[#last.lines + 1] = line
    else
      finish()
      local heading = line:match("^%s*([%a ]+):%s*$")
      local usage = line:match("^%s*[Uu]sage:%s+(.+)")
      if line:match("^%s*[Uu]sage:?%s*$") then
        usage_block = true
      elseif usage_block and col then
        usage, usage_block = field(line), nil
      end
      if not col or col == 1 then continuation = nil end
      if heading then
        commands = heading:lower():find("%f[%a]commands%f[%A]") ~= nil
        pending = nil
      elseif usage and usage:match("^%S+") == name and not result.usage then
        result.usage = field(usage)
        continuation = true
      elseif continuation and line:match("^%s+[%[<]") then
        result.usage = result.usage .. " " .. field(line)
      elseif line:match("^%s*[%-/]") then
        local labels, start, desc = line:match("^%s*(%S.-)%s%s+()(%S.*)$")
        if labels then
          last = { labels = labels, col = start, lines = { desc } }
          pending = nil
        else
          pending = field(line)
        end
      elseif pending and col and col > 1 then
        last = { labels = pending, col = col, lines = { line } }
        pending = nil
      elseif commands then
        local cmd, start, desc = line:match("^%s+([%a][%w_%-]*)%s%s+()(%S.*)$")
        if not cmd then
          cmd, start, desc = line:match("^%s+([%a][%w_%-]*) %b()%s+()(%S.*)$")
        end
        if cmd then last = { cmd = cmd, col = start, lines = { desc } } end
      end
    end
  end
  finish()
  assert(
    next(result.options) or next(result.subcommands),
    "No recognizable options or subcommands for " .. name
  )
  return result
end

---Write sorted choices and any nested command groups.
---@param lines string[]
---@param kind string
---@param group table
---@param children? table
local function entries(lines, kind, group, children)
  local names = {}
  for name in pairs(group) do
    names[#names + 1] = name
  end
  table.sort(names)
  for _, name in ipairs(names) do
    lines[#lines + 1] = "---@" .. kind .. " " .. name .. " " .. group[name]
    if children and children[name] then
      entries(lines, "option", children[name].options)
    end
  end
end

---Render a command help page as a library interface.
---@param name string
---@param page table
---@param children? table
function Help.render(name, page, children)
  assert(name:match("^[%a][%w_%-%.]*$"), "Invalid command name")
  local lines = {
    "--- Command usage imported from local help.",
    "---@function " .. name,
    "---@syntax " .. (page.usage or name .. " [arguments]"),
  }
  entries(lines, "option", page.options)
  entries(lines, "subcommand", page.subcommands, children)
  return table.concat(lines, "\n") .. "\n"
end

return Help
