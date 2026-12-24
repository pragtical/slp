---Explicit, one-shot import. Editor startup, indexing and completion never
---invoke this tool. The caller chooses the executable and the exact help form.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local Help = dofile(dir .. "command_help.lua")
local common = require "core.common"
local process = require "process"

---Capture help text from the program explicitly selected by the maintainer.
---@param binary string
---@param form table
---@param subcommand? string
local function capture(binary, form, subcommand)
  assert(
    common.is_absolute_path(binary),
    "Specify the absolute path of a trusted executable"
  )
  assert(
    form == "-h" or form == "--help" or form == "help" or form == "/?",
    "Specify a help form"
  )
  local argv = { binary }
  if form == "help" then argv[#argv + 1] = form end
  if subcommand then argv[#argv + 1] = subcommand end
  if form ~= "help" then argv[#argv + 1] = form end
  local child = assert(process.start(argv, {
    stdin = process.REDIRECT_DISCARD,
    stderr = process.REDIRECT_STDOUT,
  }))
  local chunks, size, deadline = {}, 0, system.get_time() + 5
  while true do
    local data, err = child:read_stdout(65536)
    if not data then
      if err then
        child:kill()
        error(err)
      end
      break
    end
    size = size + #data
    if size > 1024 * 1024 or system.get_time() > deadline then
      child:kill()
      error("Help exceeded 1 MiB or five seconds")
    end
    if data == "" then
      system.sleep(0.005)
    else
      chunks[#chunks + 1] = data
    end
  end
  local status = child:wait(500)
  if not status then child:kill() end
  assert(status == 0, "Help command did not exit successfully")
  return table.concat(chunks)
end

gen.main(function(args)
  -- Prefix path arguments so Pragtical treats a trailing file as data for
  -- this command even if another editor process is running.
  local package, name, input, form = args[1], args[2], args[3], args[4]
  local mode, source = (input or ""):match("^(%a+)=(.+)$")
  assert(
    source and (mode == "file" or mode == "exec"),
    "Expected PACKAGE COMMAND file=HELP.txt [SUBCOMMAND=FILE ...] or PACKAGE COMMAND exec=BINARY form=HELP_FORM [SUBCOMMAND ...]"
  )
  assert(
    package:match("^[%w_]+$") and name:match("^[%a][%w_%-%.]*$"),
    "Invalid package or command"
  )
  assert(
    system.get_file_info(
      gen.languages .. PATHSEP .. package .. PATHSEP .. "rules.lua"
    ),
    "Unknown package"
  )
  local execute = mode == "exec"
  if execute then form = (form or ""):match("^form=(.+)$") end
  local page =
    Help.parse(name, execute and capture(source, form) or gen.read(source))
  local children = {}
  for i = execute and 5 or 4, #args do
    local sub, file = args[i]:match("^([^=]+)=(.+)$")
    if execute then sub = args[i] end
    assert(page.subcommands[sub], "Unknown subcommand " .. args[i])
    children[sub] =
      Help.parse(name, execute and capture(source, form, sub) or gen.read(file))
  end
  local data = Help.render(name, page, children)
  local root = table.concat(
    { USERDIR, "slp", "libraries", package, "command-help" },
    PATHSEP
  )
  if not system.get_file_info(root) then assert(common.mkdirp(root)) end
  local path = root .. PATHSEP .. name .. ".api"
  gen.write(path, data)
  print("Saved " .. path)
end)
