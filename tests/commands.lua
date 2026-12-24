---Exercise option lookup, command context and executable discovery.

local test = require "core.test"
local Help = require "plugins.slp.tools.command_help"
local Interfaces = require "plugins.slp.libraries.interfaces"
local Scanner = require "plugins.slp.scanners.scanner"
local Commands = require "plugins.slp.completion.commands"
local Languages = require "plugins.slp.protocol.languages"

test.describe("Command help", function()
  test.test(
    "reads captured help, preserving aliases and wrapped descriptions",
    function()
      local page = Help.parse(
        "tool",
        [[usage: tool [options] command
Options:
  -h, --help   Show help.
Commands:
  setup        Prepare a build
               directory.
  tools (t)    List tools.
]]
      )
      local setup = Help.parse(
        "tool",
        [[Options:
  --prefix=DIR       Installation prefix.
  --build-option ARG
                     Select a build option.
]]
      )
      local text = Help.render("tool", page, { setup = setup })
      local tags =
        Interfaces.scan("Shell script", "sample.api", Scanner.lines(text))
      local tag = tags[1]
      test.equal(tag.declaration, "tool [options] command")
      test.equal(tag.extra.options["-h"], "Show help.")
      test.equal(tag.extra.options["--help"], "Show help.")
      test.is_nil(tag.extra.options["--prefix"])
      local group = tag.extra.subcommands.setup
      test.equal(group.description, "Prepare a build directory.")
      test.equal(group.options["--prefix"], "Installation prefix.")
      test.equal(group.options["--build-option"], "Select a build option.")
      test.not_ok(pcall(Help.parse, "tool", "Unrecognized help format."))
      test.not_ok(pcall(Help.render, "../tool", page))
    end
  )

  test.test("reads grouped commands and aligned option descriptions", function()
    local page = Help.parse(
      "demo",
      [[usage: demo [options]
            <command> [args]

These are common demo commands used in various situations:

start a project
   init       Create a project

publish changes
   upload     Send the archive
]]
    )
    test.equal(page.usage, "demo [options] <command> [args]")
    test.equal(page.subcommands.init, "Create a project")
    test.equal(page.subcommands.upload, "Send the archive")
    local build = Help.parse(
      "demo",
      [[Usage

  demo [options] <source>

Options
  -S <dir>     = Set the source directory.
  --build      = Build the project.
]]
    )
    test.equal(build.usage, "demo [options] <source>")
    test.equal(build.options["-S"], "Set the source directory.")
    test.equal(build.options["--build"], "Build the project.")
  end)

  test.test(
    "preserves normal calls, nested methods and stored command signatures",
    function()
      local tag = {
        name = "demo",
        signature = "(first, second)",
        kind = "function",
        language = "Shell script",
      }
      test.equal(Commands.usage(tag), "demo first second")
      test.equal(tag.signature, "(first, second)")
      tag.scope = "Example"
      test.is_nil(Commands.usage(tag))
      tag.scope, tag.language = nil, "Lua"
      test.is_nil(Commands.usage(tag))
    end
  )

  test.test("limits learned spellings to literal words and switches", function()
    local spec = Languages.rules_for("Shell script").commands
    local entries = {}
    Commands.observe(
      spec,
      "FLAGS=1 tool setup --prefix=dir -- --disabled",
      1,
      entries
    )
    Commands.observe(spec, 'tool "ignore me" --value', 2, entries)
    Commands.observe(spec, "tool $dynamic", 3, entries)
    test.equal(#entries.tool, 2)
    test.equal(entries.tool[1].spelling, "setup")
    test.equal(entries.tool[2].spelling, "--prefix")
    test.equal(entries.tool[2].parent, "setup")
  end)

  test.test(
    "reads mode switches and brace alternatives without evaluating shell code",
    function()
      local parser = require "plugins.slp.languages.sh.completions"
      local groups, flags = parser.parse(
        [[
  '--build[Build a target]'
  '(-v --version)'{-v,--version}'[Show the release]'
  '--unsafe[$(run_me)]'
_tool_on_build() {
  '--parallel=-[Set job count]:number:'
}
_tool_helper() {
  '--leak[Unrelated helper]'
}
]],
        "tool"
      )
      test.equal(flags["--version"], "Show the release")
      test.equal(flags["-v"], flags["--version"])
      test.equal(groups["--build"].options["--parallel"], "Set job count")
      test.is_nil(flags["--parallel"])
      test.is_nil(flags["--leak"])
      test.is_nil(flags["--unsafe"])
      test.is_nil(groups.helper)
    end
  )

  test.test("recognizes literal Bash word lists and Fish conditions", function()
    local parser = require "plugins.slp.languages.sh.completions"
    local groups, flags = parser.parse(
      [[
complete -W 'init --verbose' tool
complete -W 'unrelated --bad' other
complete -c tool -n '__fish_use_subcommand' -a 'init' -d 'Create a project'
complete -c tool -n '__fish_seen_subcommand_from init' -s f -l force -d 'Replace output'
complete --command tool --long-option debug --description 'Print debug messages'
complete -c tool -n '__fish_tool_using_command init' -l clean -d 'Start fresh'
complete -c tool -n 'some_command' -l unsafe
complete -c other -s q
]],
      "tool"
    )
    test.ok(flags["--verbose"])
    test.equal(flags["--debug"], "Print debug messages")
    test.equal(groups.init.description, "Create a project")
    test.equal(groups.init.options["--clean"], "Start fresh")
    test.equal(groups.init.options["-f"], "Replace output")
    test.equal(groups.init.options["--force"], "Replace output")
    test.is_nil(groups.unrelated)
    test.is_nil(flags["--bad"])
    test.is_nil(flags["--unsafe"])
    test.is_nil(flags["--force"])
    test.is_nil(flags["-q"])
  end)

  test.test("uses PATH order and Windows extension priority", function()
    local exe = require "plugins.slp.completion.executables"
    local dirs, info = system.list_dir, system.get_file_info
    local found = {}
    ---Stand in for a directory listing during executable discovery.
    system.list_dir = function()
      return { "APP.BAT", "app.exe", "noise.txt", "subdir.exe" }
    end
    ---@param path string
    system.get_file_info = function(path)
      return { type = path:find("subdir") and "dir" or "file" }
    end
    local ok, err = pcall(exe.scan, {
      path = [[C:\One;C:\Two]],
      separator = "\\",
      extensions = ".EXE;.BAT;",
    }, function(batch) found = batch end)
    system.list_dir, system.get_file_info = dirs, info
    test.ok(ok, err)
    test.equal(found.app, [[C:\One\app.exe]])
    test.is_nil(found.noise)
    test.is_nil(found.subdir)
  end)

  test.test(
    "keeps nested actions out of top-level command lists and follows literal option arrays",
    function()
      local parser = require "plugins.slp.languages.sh.completions"
      local groups, flags = parser.parse(
        [[
_tool-notes () {
  commands=(
    add:'Attach a note'
    private:'Internal action'
  )
}
(( $+functions[_tool-add] )) || _tool-add() {
  _arguments \
    $shared_options \
    '--local[Local flag]'
}
_tool_commands () {
  main_commands=(
    add:'Stage a file'
    notes:'Manage notes'
  )
}
__tool_setup_shared_options () {
  shared_options=(
    '--verbose[Explain each step]'
  )
}
]],
        "tool"
      )
      test.equal(groups.add.description, "Stage a file")
      test.equal(groups.add.options["--local"], "Local flag")
      test.equal(groups.add.options["--verbose"], "Explain each step")
      test.is_nil(groups.private)
      test.is_nil(groups.notes.options["--verbose"])
      test.is_nil(flags["--verbose"])
      test.is_nil(flags["--local"])
    end
  )

  test.test(
    "keeps multiline Bash lists scoped to the registered handler and case label",
    function()
      local parser = require "plugins.slp.languages.sh.completions"
      local groups, flags = parser.parse(
        [[
_helper() {
  OPTS='--ignore'
}
_tool_module() {
  local -A OPTS=(
    [ARG]='--target -t'
    [STANDALONE]='--verbose
      -v --debug'
    [BAD]='$(unsafe) --injected'
  )
  local -A VERBS=(
    [FILES]='save load'
  )
  case "${cmd},${i}" in
    tool,save)
      cmd="tool__save"
      ;;
  esac
  case "${cmd}" in
    tool__save)
      opts="-f --force"
      COMPREPLY=($(compgen -W "$opts" -- "$cur"))
      ;;
  esac
}
complete -F _tool_module -o default tool
]],
        "tool"
      )
      test.ok(flags["--target"])
      test.ok(flags["--debug"])
      test.ok(flags["-v"])
      test.ok(groups.save.options["--force"])
      test.is_nil(flags["--ignore"])
      test.is_nil(flags["--force"])
      test.is_nil(flags["--injected"])
      test.is_nil(groups.load.options["-f"])
    end
  )
end)
