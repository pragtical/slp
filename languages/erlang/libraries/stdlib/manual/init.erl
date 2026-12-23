-doc """
Erlang/OTP erts module. Call its exports as `init:Function(Args)`.
""".
-module(init).

  -doc """
  Starts the Erlang runtime system.
  Types: `BootArgs :: [binary()]`.
  """.
  -spec boot(BootArgs) -> no_return().

  -doc """
  Returns all values associated with the command-line user flag Flag.
  Types: `Flag :: atom(), Arg :: [Values :: [string()]]`.
  """.
  -spec get_argument(Flag) -> {ok, Arg} | error.

  -doc """
  Returns all command-line flags and the system-defined flags, see get_argument/1.
  Types: `Flags :: [{Flag :: atom(), Values :: [string()]}]`.
  """.
  -spec get_arguments() -> Flags.

  -doc """
  Returns any plain command-line arguments as a list of strings (possibly empty).
  Types: `Arg :: string()`.
  """.
  -spec get_plain_arguments() -> [Arg].

  -doc """
  The current status of the init process can be inspected.
  Types: `InternalStatus :: internal_status(), ProvidedStatus :: term()`.
  """.
  -spec get_status() -> {InternalStatus, ProvidedStatus}.

  -doc """
  Reboot the Erlang node.
  """.
  -spec reboot() -> ok.

  -doc """
  The same as restart([]).
  """.
  -spec restart() -> ok.

  -doc """
  Restart all Erlang applications.
  """.
  -spec restart([{mode, mode()}]) -> ok.

  -doc """
  Gets the identity of the boot script used to boot the system.
  Types: `Id :: term()`.
  """.
  -spec script_id() -> Id.

  -doc """
  The same as stop(0).
  """.
  -spec stop() -> ok.

  -doc """
  Stop the Erlang node.
  Types: `Status :: non_neg_integer() | string()`.
  """.
  -spec stop(Status) -> ok.
