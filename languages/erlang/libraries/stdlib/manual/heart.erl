-doc """
Erlang/OTP kernel module. Call its exports as `heart:Function(Args)`.
""".
-module(heart).

  -doc """
  Removes the validation callback call before heartbeats.
  """.
  -spec clear_callback() -> ok.

  -doc """
  Clears the temporary boot command. If the system terminates, the normal HEART_COMMAND is used to reboot.
  """.
  -spec clear_cmd() -> ok.

  -doc """
  Get the validation callback. If the callback is cleared, none will be returned.
  Types: `Module :: atom(), Function :: atom()`.
  """.
  -spec get_callback() -> {ok, {Module, Function}} | none.

  -doc """
  Gets the temporary reboot command. If the command is cleared, the empty string is returned.
  Types: `Cmd :: string()`.
  """.
  -spec get_cmd() -> {ok, Cmd}.

  -doc """
  Returns {ok, Options} where Options is a list of current options enabled for heart. If the callback is cleared, none will be returned.
  Types: `Options :: [atom()]`.
  """.
  -spec get_options() -> {ok, Options} | none.

  -doc """
  This validation callback will be executed before any heartbeat is sent to the port program. For the validation to succeed it needs to return with the value ok.
  Types: `Module :: atom(), Function :: atom()`.
  """.
  -spec set_callback(Module, Function) -> ok | {error, {bad_callback, {Module, Function}}}.

  -doc """
  Sets a temporary reboot command. This command is used if a HEART_COMMAND other than the one specified with the environment variable is to be used to reboot the system. The new Erlang runtime system uses (if it misbehaves) environment variable HEART_COMMAND to reboot.
  Types: `Cmd :: string()`.
  """.
  -spec set_cmd(Cmd) -> ok | {error, {bad_cmd, Cmd}}.

  -doc """
  Valid options set_options are:
  Types: `Options :: [heart_option()]`.
  """.
  -spec set_options(Options) -> ok | {error, {bad_options, Options}}.
