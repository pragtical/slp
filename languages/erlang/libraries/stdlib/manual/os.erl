-doc """
Erlang/OTP kernel module. Call its exports as `os:Function(Args)`.
""".
-module(os).

  -doc """
  Equivalent to cmd(Command, #{}).
  Types: `Command :: os_command()`.
  """.
  -spec cmd(Command) -> string().

  -doc """
  Executes Command in a command shell of the target OS, captures the standard output and standard error of the command, and returns this result as a string.
  Types: `Command :: os_command(), Options :: os_command_opts()`.
  """.
  -spec cmd(Command, Options) -> string().

  -doc """
  Returns a list of all environment variables. Each environment variable is expressed as a tuple {VarName,Value}, where VarName is the name of the variable and Value its value.
  """.
  -spec env() -> [{env_var_name(), env_var_value()}].

  -doc """
  Equivalent to find_executable(Name, Path) where Path is the current execution path (that is, the environment variable PATH on Unix and Windows).
  Types: `Name :: string(), Filename :: string()`.
  """.
  -spec find_executable(Name) -> Filename | false.

  -doc """
  Look up an executable program, with the specified name and a search path, in the same way as the underlying OS.
  Types: `Name :: string(), Path :: string(), Filename :: string()`.
  """.
  -spec find_executable(Name, Path) -> Filename | false.

  -doc """
  Returns a list of all environment variables. Each environment variable is expressed as a single string on the format "VarName=Value", where VarName is the name of the variable and Value its value.
  """.
  -spec getenv() -> [env_var_name_value()].

  -doc """
  Returns the Value of the environment variable VarName, or false if the environment variable is undefined.
  Types: `VarName :: env_var_name(), Value :: env_var_value()`.
  """.
  -spec getenv(VarName) -> Value | false.

  -doc """
  Returns the Value of the environment variable VarName, or DefaultValue if the environment variable is undefined.
  Types: `VarName :: env_var_name(), DefaultValue :: env_var_value(), Value :: env_var_value()`.
  """.
  -spec getenv(VarName, DefaultValue) -> Value.

  -doc """
  Returns the process identifier of the current Erlang emulator in the format most commonly used by the OS environment.
  Types: `Value :: string()`.
  """.
  -spec getpid() -> Value.

  -doc """
  Returns the current performance counter value in perf_counter time unit. This is a highly optimized call that might not be traceable.
  Types: `Counter :: integer()`.
  """.
  -spec perf_counter() -> Counter.

  -doc """
  Returns a performance counter that can be used as a very fast and high resolution timestamp.
  Types: `Unit :: erlang:time_unit()`.
  """.
  -spec perf_counter(Unit) -> integer().

  -doc """
  Sets a new Value for environment variable VarName.
  Types: `VarName :: env_var_name(), Value :: env_var_value()`.
  """.
  -spec putenv(VarName, Value) -> true.

  -doc """
  Enables or disables OS signals.
  Types: `Signal :: sighup | sigquit | sigabrt | sigalrm | sigterm | sigusr1 | sigusr2 | sigchld | sigstop | sigtstp | sigcont | sigwinch | siginfo, Option :: default | handle | ignore`.
  """.
  -spec set_signal(Signal, Option) -> ok.

  -doc """
  Returns the current OS system time in native time unit.
  """.
  -spec system_time() -> integer().

  -doc """
  Returns the current OS system time converted into the Unit passed as argument.
  Types: `Unit :: erlang:time_unit()`.
  """.
  -spec system_time(Unit) -> integer().

  -doc """
  Returns the current OS system time in the same format as erlang:timestamp/0.
  Types: `Timestamp :: erlang:timestamp()`.
  """.
  -spec timestamp() -> Timestamp.

  -doc """
  Returns the Osfamily and, in some cases, the Osname of the current OS.
  Types: `Osfamily :: unix | win32, Osname :: atom()`.
  """.
  -spec type() -> {Osfamily, Osname}.

  -doc """
  Deletes the environment variable VarName.
  Types: `VarName :: env_var_name()`.
  """.
  -spec unsetenv(VarName) -> true.

  -doc """
  Returns the OS version. On most systems, this function returns a tuple, but a string is returned instead if the system has versions that cannot be expressed as three numbers.
  Types: `VersionString :: string(), Major :: non_neg_integer(), Minor :: non_neg_integer(), Release :: non_neg_integer()`.
  """.
  -spec version() -> VersionString | {Major, Minor, Release}.
