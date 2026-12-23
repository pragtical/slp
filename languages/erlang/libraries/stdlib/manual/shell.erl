-doc """
Erlang/OTP stdlib module. Call its exports as `shell:Function(Args)`.
""".
-module(shell).

  -doc """
  Sets the exception handling of the evaluator process. The previous exception handling is returned. The default (false) is to kill the evaluator process when an exception occurs, which causes the shell to create a new evaluator process. When the exception handling is set to true, the evaluator process lives on, which means that, for example, ports and ETS tables as well as processes linked to the evaluator process survive the exception.
  Types: `Bool :: boolean()`.
  """.
  -spec catch_exception(Bool) -> boolean().

  -doc """
  Configures the multiline prompt as two trailing dots. This is the default function but it may also be set explicitly as -stdlib shell_multiline_prompt {shell, default_multiline_prompt}.
  """.
  -spec default_multiline_prompt(unicode:chardata()) -> unicode:chardata().

  -doc """
  A formatting function that can be set with format_shell_func/1 that will make expressions submitted to the shell prettier.
  Types: `String :: string(), String2 :: string()`.
  """.
  -spec erl_pp_format_func(String) -> String2.

  -doc """
  Can be used to set the formatting of the Erlang shell output.
  Types: `ShellFormatFunc :: default | {module(), function()} | string(), ShellFormatFunc2 :: default | {module(), function()} | string()`.
  """.
  -spec format_shell_func(ShellFormatFunc) -> ShellFormatFunc2.

  -doc """
  Sets printing of shell hints. The previous value of the flag is returned.
  Types: `Hints :: boolean(), OldHints :: boolean()`.
  """.
  -spec hints(Hints) -> OldHints.

  -doc """
  Sets the number of previous commands to keep in the history list to N. The previous number is returned. Defaults to 20.
  Types: `N :: non_neg_integer()`.
  """.
  -spec history(N) -> non_neg_integer().

  -doc """
  Configures the multiline prompt as inverted space. It may be set explicitly as -stdlib shell_multiline_prompt {shell, inverted_space_prompt} or calling multiline_prompt_func({shell, inverted_space_prompt}).
  """.
  -spec inverted_space_prompt(unicode:chardata()) -> unicode:chardata().

  -doc """
  Sets the shell multiline prompt function to PromptFunc. The previous prompt function is returned.
  Types: `PromptFunc :: default | {module(), function()} | string(), PromptFunc2 :: default | {module(), function()} | string()`.
  """.
  -spec multiline_prompt_func(PromptFunc) -> PromptFunc2.

  -doc """
  Sets the shell prompt function to PromptFunc. The previous prompt function is returned.
  Types: `PromptFunc :: default | {module(), atom()}, PromptFunc2 :: default | {module(), atom()}`.
  """.
  -spec prompt_func(PromptFunc) -> PromptFunc2.

  -doc """
  Equivalent to prompt_width/2 with Encoding set to the encoding used by io:user/0.
  """.
  -spec prompt_width(unicode:chardata()) -> non_neg_integer().

  -doc """
  It receives a prompt and computes its width, considering its Unicode characters and ANSI escapes.
  """.
  -spec prompt_width(unicode:chardata(), unicode | latin1) -> non_neg_integer().

  -doc """
  Sets the number of results from previous commands to keep in the history list to N. The previous number is returned. Defaults to 20.
  Types: `N :: non_neg_integer()`.
  """.
  -spec results(N) -> non_neg_integer().

  -doc """
  Starts the interactive shell if it has not already been started. It can be used to programatically start the shell from an escript or when erl is started with the -noinput or -noshell flags.
  """.
  -spec start_interactive() -> ok | {error, already_started}.

  -doc """
  Starts the interactive shell if it has not already been started. It can be used to programatically start the shell from an escript or when erl is started with the -noinput or -noshell flags. The following options are allowed:
  """.
  -spec start_interactive(noshell | {noshell, raw | cooked} | {module(), atom(), [term()]}) -> ok | {error, already_started}; ({remote, string()}) -> ok | {error, already_started | noconnection}; ({node(), {module(), atom(), [term()]}} | {remote, string(), {module(), atom(), [term()]}}) -> ok | {error, already_started | noconnection | badfile | nofile | on_load_failure}.

  -doc """
  Exits a normal shell and starts a restricted shell. Module specifies the callback module for the functions local_allowed/3 and non_local_allowed/3. The function is meant to be called from the shell.
  Types: `Module :: module(), Reason :: code:load_error_rsn()`.
  """.
  -spec start_restricted(Module) -> {error, Reason}.

  -doc """
  Exits a restricted shell and starts a normal shell. The function is meant to be called from the shell.
  """.
  -spec stop_restricted() -> no_return().

  -doc """
  Sets pretty printing of lists to Strings. The previous value of the flag is returned.
  Types: `Strings :: boolean(), Strings2 :: boolean()`.
  """.
  -spec strings(Strings) -> Strings2.

  -doc """
  Returns the current shell process on the node where the calling process' group_leader is located. If that node has no shell this function will return undefined.
  """.
  -spec whereis() -> pid() | undefined.
