// `cli` is a command line option parser, that supports declarative subcommands, each having a separate set of options.
module cli
  // Select one of the flag type alternatives in `cli`. Use the named variants when matching a value.
  pub enum FlagType

  // add_command adds `command` as a sub-command of this `Command`.
  pub fn (s Command) add_command(command Command)

  // add_commands adds the `commands` array of `Command`s as sub-commands.
  pub fn (s Command) add_commands(commands []Command)

  // add_flag adds `flag` to this `Command`.
  pub fn (s Command) add_flag(flag Flag)

  // add_flags adds the array `flags` to this `Command`.
  pub fn (s Command) add_flags(flags []Flag)

  // execute_help executes the callback registered for the `-h`/`--help` flag option.
  pub fn (s Command) execute_help()

  // execute_man executes the callback registered for the `-man` flag option.
  pub fn (s Command) execute_man()

  // full_name returns the full `string` representation of all commands int the chain.
  pub fn (s Command) full_name() string

  // help_message returns a generated help message as a `string` for the `Command`.
  //
  // The output is composed of (each section is omitted when empty):
  //
  //   1. `Usage:` line
  //   2. The description, if any
  //   3. `Flags:` — flags defined on this command
  //   4. `Inherited flags:` — flags propagated from any ancestor via `Flag.global`
  //   5. One section per sub-command group; the group name is rendered as the
  //      user wrote it followed by `:`. Sub-commands without a group go under
  //      the default `Commands:` section.
  //   6. `Examples:` — `Command.examples` entries, one per line
  //   7. `Learn more:` — the multi-line `Command.learn_more` field
  pub fn (s Command) help_message() string

  // is_root returns `true` if this `Command` has no parents.
  pub fn (s Command) is_root() bool

  // manpage returns a `string` containing the mdoc(7) manpage for this `Command`.
  pub fn (s Command) manpage() string

  // parse parses the flags and commands from the given `args` into the `Command`.
  pub fn (s Command) parse(args []string)

  // root returns the root `Command` of the command chain.
  pub fn (s Command) root() Command

  // setup ensures that all sub-commands of this `Command` is linked as a chain.
  pub fn (s Command) setup()

  // str returns the `string` representation of the `Command`.
  pub fn (s Command) str() string

  // version returns a generated version `string` for the `Command`.
  pub fn (s Command) version() string

  // get_all_found returns an array of all `Flag`s found in the command parameters.
  pub fn (s Flag) get_all_found() []Flag

  // get_bool returns `true` if the flag is set.
  // get_bool returns an error if the `FlagType` is not boolean.
  pub fn (s Flag) get_bool() !bool

  // get_bool returns `true` if the flag specified in `name` is set.
  // get_bool returns an error if the `FlagType` is not boolean.
  pub fn (s Flag) get_bool(name string) !bool

  // get_float returns the `f64` value argument of the flag.
  // get_float returns an error if the `FlagType` is not floating point.
  pub fn (s Flag) get_float() !f64

  // get_float returns the `f64` value argument of the flag specified in `name`.
  // get_float returns an error if the `FlagType` is not floating point.
  pub fn (s Flag) get_float(name string) !f64

  // get_floats returns the `f64` value argument of the flag.
  // get_floats returns an error if the `FlagType` is not floating point.
  pub fn (s Flag) get_floats() ![]f64

  // get_floats returns the array of `f64` value argument of the flag specified in `name`.
  // get_floats returns an error if the `FlagType` is not floating point.
  pub fn (s Flag) get_floats(name string) ![]f64

  // get_int returns the `int` value argument of the flag.
  // get_int returns an error if the `FlagType` is not integer.
  pub fn (s Flag) get_int() !int

  // get_int returns the `int` value argument of the flag specified in `name`.
  // get_int returns an error if the `FlagType` is not integer.
  pub fn (s Flag) get_int(name string) !int

  // get_ints returns the array of `int` value argument of the flag specified in `name`.
  // get_ints returns an error if the `FlagType` is not integer.
  pub fn (s Flag) get_ints() ![]int

  // get_ints returns the array of `int` value argument of the flag specified in `name`.
  // get_ints returns an error if the `FlagType` is not integer.
  pub fn (s Flag) get_ints(name string) ![]int

  // get_string returns the `string` value argument of the flag.
  // get_string returns an error if the `FlagType` is not string.
  pub fn (s Flag) get_string() !string

  // get_string returns the `string` value argument of the flag specified in `name`.
  // get_string returns an error if the `FlagType` is not string.
  pub fn (s Flag) get_string(name string) !string

  // get_strings returns the array of `string` value argument of the flag.
  // get_strings returns an error if the `FlagType` is not string.
  pub fn (s Flag) get_strings() ![]string

  // get_strings returns the `string` value argument of the flag specified in `name`.
  // get_strings returns an error if the `FlagType` is not string.
  pub fn (s Flag) get_strings(name string) ![]string

  // parse parses flag values from arguments and return an array of arguments with all consumed elements removed.
  pub fn (s Flag) parse(args []string, posix_mode bool) ![]string

  // str returns the `string` representation of the callback.
  pub fn (s FnCommandCallback) str() string

  // print_help_for_command outputs the help message of `help_cmd`.
  pub fn print_help_for_command(cmd Command) !

  // print_manpage_for_command prints the manpage for the command or subcommand in `man_cmd` to stdout.
  pub fn print_manpage_for_command(cmd Command) !

  // Command is a structured representation of a single command or chain of commands.
  pub struct Command {
  pub:
    // Alias of `Command`. Example initializer: `alias: 'sc'`. Used by `str()`.
    alias string
    // Args of `Command`. Used by `str()` and `parse()`.
    args []string
    // Commands of `Command`. Used by `str()` and `add_command()`.
    commands []Command
    // Defaults of `Command`. Used by `str()`.
    defaults struct {
    // Description of `Command`. Example initializer: `description: 'subcommand'`. Used by `str()` and `help_message()`.
    description string
    // Flag indicating disable flags for `Command`. Used by `str()` and `parse()`.
    disable_flags bool

    // examples lists invocations rendered under `Examples:` by `--help`.
    // Each entry is one line; a leading `$` is conventional but not required.
    examples []string
    // Execute of `Command`. Defaults to `unsafe { nil }`. Used by `str()`.
    execute FnCommandCallback
    // Flags of `Command`. Used by `str()` and `add_flag()`.
    flags []Flag

    // group is the section title under which `--help` lists this sub-command
    // in its parent's command listing. Empty falls back to the default
    // `Commands:` section. The string is rendered verbatim followed by `:`
    // — capitalisation is the caller's responsibility. Groups appear in the
    // order their first member is declared, which can interact with
    // `sort_commands` (sorting may change which member of each group comes
    // first, hence which group is listed first).
    group string
    // Defaults to `true` when omitted from the `Command` initializer.
    help CommandFlag

    // Defaults to `true` when omitted from the `Command` initializer.
    help Defaults

    // learn_more is rendered under the `Learn more:` section by `--help`.
    // Newlines split the block into separate lines.
    learn_more string
    // Defaults to `true` when omitted from the `Command` initializer.
    man CommandFlag

    // Defaults to `true` when omitted from the `Command` initializer.
    man Defaults
    // Man description of `Command`. Used by `str()` and `manpage()`.
    man_description string
    // Name identifying the `Command` entry in `cli`. Example initializer: `name: 'sub'`. Used by `str()` and `full_name()`.
    name string
    // Parent referenced by `Command`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `str()` and `is_root()`.
    parent &Command
    // Parsed of `Command`. Pass to `cli.print_help_for_command()` and `cli.print_manpage_for_command()`.
    parsed struct {
    // Flag indicating POSIX mode for `Command`. Example initializer: `posix_mode: true`. Used by `str()` and `setup()`.
    posix_mode bool
    // Post execute of `Command`. Defaults to `unsafe { nil }`. Used by `str()`.
    post_execute FnCommandCallback
    // Pre execute of `Command`. Defaults to `unsafe { nil }`. Used by `str()`.
    pre_execute FnCommandCallback
    // Required args of `Command`. Example initializer: `required_args: 1`. Used by `str()` and `help_message()`.
    required_args int
    // Flag indicating sort commands for `Command`. Used by `str()` and `parse()`.
    sort_commands bool
    // Flag indicating sort flags for `Command`. Used by `str()` and `parse()`.
    sort_flags bool
    // Usage of `Command`. Used by `str()` and `help_message()`.
    usage string
    // Defaults to `true` when omitted from the `Command` initializer.
    version CommandFlag

    // Defaults to `true` when omitted from the `Command` initializer.
    version Defaults
    // Defaults to `true` when omitted from the `Command` initializer.
    version string
  }
  // Represents command flag in `cli`. Inspect `command` and `flag` on an instance.
  pub struct CommandFlag {
  pub:

    // Defaults to `true` when omitted from the `CommandFlag` initializer.
    command bool

    // Defaults to `true` when omitted from the `CommandFlag` initializer.
    flag bool
  }

  // Flag holds information for a command line flag.
  // (flags are also commonly referred to as "options" or "switches")
  // These are typically denoted in the shell by a short form `-f` and/or a long form `--flag`
  pub struct Flag {
  pub:

    // Like short option
    abbrev string

    // Default value if no value provide by command line
    default_value []string

    // Description of flag
    description string
    // Flag of `Flag`. Example initializer: `flag: .string`. Used by `get_bool()` and `get_int()`.
    flag FlagType

    // If the flag is added to this command and to all subcommands
    global bool

    // Name of flag
    name string

    // If flag is required
    required bool
  }
