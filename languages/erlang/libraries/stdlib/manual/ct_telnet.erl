-doc """
Erlang/OTP common_test module. Call its exports as `ct_telnet:Function(Args)`.
""".
-module(ct_telnet).

  -doc """
  Closes the Telnet connection and stops the process managing it.
  Types: `Connection :: connection(), Reason :: already_closed | term()`.
  """.
  -spec close(Connection) -> ok | {error, Reason}.

  -doc """
  Equivalent to cmd(Connection, Cmd, []).
  Types: `Connection :: connection(), Cmd :: iodata(), Data :: string(), Reason :: term()`.
  """.
  -spec cmd(Connection, Cmd) -> {ok, Data} | {error, Reason}.

  -doc """
  Sends a command through Telnet and waits for prompt.
  Types: `Connection :: connection(), Cmd :: iodata(), Opts :: [{timeout, Timeout} | newline_option()] | Timeout, Timeout :: integer(), Data :: string(), Reason :: term()`.
  """.
  -spec cmd(Connection, Cmd, Opts) -> {ok, Data} | {error, Reason}.

  -doc """
  Equivalent to cmdf(Connection, CmdFormat, Args, []).
  Types: `Connection :: connection(), CmdFormat :: io:format(), Args :: [term()], Data :: string(), Reason :: term()`.
  """.
  -spec cmdf(Connection, CmdFormat, Args) -> {ok, Data} | {error, Reason}.

  -doc """
  Sends a Telnet command and waits for prompt (uses a format string and a list of arguments to build the command).
  Types: `Connection :: connection(), CmdFormat :: io:format(), Args :: [term()], Opts :: [{timeout, Timeout} | newline_option()] | Timeout, Timeout :: integer(), Data :: string(), Reason :: term()`.
  """.
  -spec cmdf(Connection, CmdFormat, Args, Opts) -> {ok, Data} | {error, Reason}.

  -doc """
  Equivalent to expect(Connection, Patterns, []).
  Types: `Connection :: connection(), Patterns :: Pattern | [Pattern], Pattern :: PatternString | {Tag, PatternString}, Tag :: term(), PatternString :: unicode:charlist(), Match :: MatchResult | [MatchResult], MatchResult :: [CaptureData | {Tag, CaptureData}] | [[CaptureData | {Tag, CaptureData}]], CaptureData :: string() | {error, string(), binary()} | {incomplete, string(), binary()}, HaltReason :: MatchResult, Reason :: term()`.
  """.
  -spec expect(Connection, Patterns) -> {ok, Match} | {ok, Match, HaltReason} | {error, Reason} | no_return().

  -doc """
  Gets data from Telnet and waits for the expected pattern.
  Types: `Connection :: connection(), Patterns :: Pattern | [Pattern], Pattern :: PatternString | {Tag, PatternString}, Tag :: term(), PatternString :: unicode:charlist(), Opts :: [Option], Option :: {idle_timeout, non_neg_integer()} | {total_timeout, non_neg_integer()} | ignore_prompt | no_prompt_check | wait_for_prompt | repeat | {repeat, non_neg_integer()} | sequence | {halt, Patterns}, Match :: MatchResult | [MatchResult], MatchResult :: [CaptureData | {Tag, CaptureData}] | [[CaptureData | {Tag, CaptureData}]], CaptureData :: string() | {error, string(), binary()} | {incomplete, string(), binary()}, HaltReason :: MatchResult, Reason :: term()`.
  """.
  -spec expect(Connection, Patterns, Opts) -> {ok, Match} | {ok, Match, HaltReason} | {error, Reason} | no_return().

  -doc """
  Gets all data received by the Telnet client since the last command was sent. Only newline-terminated strings are returned. If the last received string has not yet been terminated, the connection can be polled automatically until the string is complete.
  Types: `Connection :: connection(), Data :: string(), Reason :: term()`.
  """.
  -spec get_data(Connection) -> {ok, Data} | {error, Reason}.

  -doc """
  Equivalent to open(Name, telnet).
  Types: `Name :: atom(), Handle :: handle(), Reason :: term()`.
  """.
  -spec open(Name) -> {ok, Handle} | {error, Reason}.

  -doc """
  Opens a Telnet connection to the specified target host.
  Types: `Name :: atom(), ConnType :: connection_type(), Handle :: handle(), Reason :: term()`.
  """.
  -spec open(Name, ConnType) -> {ok, Handle} | {error, Reason}.

  -doc """
  Equivalent to open(KeyOrName, ConnType, TargetMod, KeyOrName).
  Types: `KeyOrName :: ct:key_or_name(), ConnType :: connection_type(), TargetMod :: module(), Handle :: handle(), Reason :: term()`.
  """.
  -spec open(KeyOrName, ConnType, TargetMod) -> {ok, Handle} | {error, Reason}.

  -doc """
  Opens a Telnet connection to the specified target host.
  Types: `KeyOrName :: ct:key_or_name(), ConnType :: connection_type(), TargetMod :: module(), Extra :: term(), Handle :: handle(), Reason :: term()`.
  """.
  -spec open(KeyOrName, ConnType, TargetMod, Extra) -> {ok, Handle} | {error, Reason}.

  -doc """
  Equivalent to send(Connection, Cmd, []).
  Types: `Connection :: connection(), Cmd :: iodata(), Reason :: term()`.
  """.
  -spec send(Connection, Cmd) -> ok | {error, Reason}.

  -doc """
  Sends a Telnet command and returns immediately.
  Types: `Connection :: connection(), Cmd :: iodata(), Opts :: [newline_option()], Reason :: term()`.
  """.
  -spec send(Connection, Cmd, Opts) -> ok | {error, Reason}.

  -doc """
  Equivalent to sendf(Connection, CmdFormat, Args, []).
  Types: `Connection :: connection(), CmdFormat :: io:format(), Args :: [term()], Reason :: term()`.
  """.
  -spec sendf(Connection, CmdFormat, Args) -> ok | {error, Reason}.

  -doc """
  Sends a Telnet command and returns immediately (uses a format string and a list of arguments to build the command).
  Types: `Connection :: connection(), CmdFormat :: io:format(), Args :: [term()], Opts :: [newline_option()], Reason :: term()`.
  """.
  -spec sendf(Connection, CmdFormat, Args, Opts) -> ok | {error, Reason}.
