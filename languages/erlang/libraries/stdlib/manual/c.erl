-doc """
Erlang/OTP stdlib module. Call its exports as `c:Function(Args)`.
""".
-module(c).

  -doc """
  Stack backtrace for a process. Equivalent to erlang:process_display(Pid, backtrace).
  Types: `Pid :: pid()`.
  """.
  -spec bt(Pid) -> ok | undefined.

  -doc """
  Works like c(Module, []).
  Types: `Module :: file:name(), ModuleName :: module()`.
  """.
  -spec c(Module) -> {ok, ModuleName} | error.

  -doc """
  Compiles and then purges and loads the code for a module. Module can be either a module name or a source file path, with or without .erl extension.
  Types: `Module :: file:name(), Options :: [compile:option()] | compile:option(), ModuleName :: module()`.
  """.
  -spec c(Module, Options) -> {ok, ModuleName} | error.

  -doc """
  Compiles and then purges and loads the code for module Module, which must be an atom.
  Types: `Module :: atom(), Options :: [compile:option()], Filter :: fun((compile:option()) -> boolean()), ModuleName :: module()`.
  """.
  -spec c(Module, Options, Filter) -> {ok, ModuleName} | error.

  -doc """
  Changes working directory to Dir, which can be a relative name, and then prints the name of the new working directory.
  Types: `Dir :: file:name()`.
  """.
  -spec cd(Dir) -> ok.

  -doc """
  Search PathList and load .erlang resource file if found.
  Types: `PathList :: [Dir :: file:name()]`.
  """.
  -spec erlangrc(PathList) -> {ok, file:filename()} | {error, term()}.

  -doc """
  Flushes any messages sent to the shell.
  """.
  -spec flush() -> ok.

  -doc """
  Print the documentation for Module
  """.
  -spec h(module()) -> h_return().

  -doc """
  Print the documentation for all Module:Functions (regardless of arity).
  """.
  -spec h(module(), function()) -> hf_return().

  -doc """
  Print the documentation for Module:Function/Arity.
  """.
  -spec h(module(), function(), arity()) -> hf_return().

  -doc """
  Print the callback documentation for Module
  """.
  -spec hcb(module()) -> h_return().

  -doc """
  Print the callback documentation for all Module:Callbacks (regardless of arity).
  """.
  -spec hcb(module(), Callback :: atom()) -> hcb_return().

  -doc """
  Print the callback documentation for Module:Callback/Arity.
  """.
  -spec hcb(module(), Callback :: atom(), arity()) -> hcb_return().

  -doc """
  Displays help information: all valid shell internal commands, and commands in this module.
  """.
  -spec help() -> ok.

  -doc """
  Print the type documentation for Module
  """.
  -spec ht(module()) -> h_return().

  -doc """
  Print the type documentation for Type in Module regardless of arity.
  """.
  -spec ht(module(), Type :: atom()) -> ht_return().

  -doc """
  Print the type documentation for Type/Arity in Module.
  """.
  -spec ht(module(), Type :: atom(), arity()) -> ht_return().

  -doc """
  Equivalent to ni/0.
  """.
  -spec i() -> ok.

  -doc """
  Old alias for pi(X, Y, Z). Note that the output of i(X, Y, Z) is very different from that of i(), so the new name is preferred.
  Types: `X :: non_neg_integer(), Y :: non_neg_integer(), Z :: non_neg_integer()`.
  """.
  -spec i(X, Y, Z) -> [{atom(), term()}].

  -doc """
  Purges and loads, or reloads, a module by calling code:purge(Module) followed by code:load_file(Module).
  Types: `Module :: module()`.
  """.
  -spec l(Module) -> code:load_ret().

  -doc """
  Compiles a list of files by calling compile:file(File, [report_errors, report_warnings]) for each File in Files.
  Types: `Files :: [File :: cmd_line_arg()]`.
  """.
  -spec lc(Files) -> ok | error.

  -doc """
  Reloads all currently loaded modules that have changed on disk (see mm/0). Returns the list of results from calling l(M) for each such M.
  """.
  -spec lm() -> [code:load_ret()].

  -doc """
  Lists files in the current directory.
  """.
  -spec ls() -> ok.

  -doc """
  Lists files in directory Dir or, if Dir is a file, only lists it.
  Types: `Dir :: file:name()`.
  """.
  -spec ls(Dir) -> ok.

  -doc """
  Displays information about the loaded modules, including the files from which they have been loaded.
  """.
  -spec m() -> ok.

  -doc """
  Displays information about Module.
  Types: `Module :: module()`.
  """.
  -spec m(Module) -> ok.

  -doc """
  Memory allocation information. Equivalent to erlang:memory/0.
  Types: `Type :: atom(), Size :: non_neg_integer()`.
  """.
  -spec memory() -> [{Type, Size}].

  -doc """
  Memory allocation information. Equivalent to erlang:memory/1.
  Types: `Type :: atom(), Size :: non_neg_integer(); (Types) -> [{Type, Size}] when Types :: [Type], Type :: atom(), Size :: non_neg_integer()`.
  """.
  -spec memory(Type) -> Size.

  -doc """
  Lists all modified modules. Shorthand for code:modified_modules/0.
  """.
  -spec mm() -> [module()].

  -doc """
  Equivalent to nc/2.
  Types: `File :: file:name(), Module :: module()`.
  """.
  -spec nc(File) -> {ok, Module} | error.

  -doc """
  Compiles and then loads the code for a file on all nodes. Options defaults to []. Compilation is equivalent to:
  Types: `File :: file:name(), Options :: [Option] | Option, Option :: compile:option(), Module :: module()`.
  """.
  -spec nc(File, Options) -> {ok, Module} | error.

  -doc """
  i/0 displays system information, listing information about all processes. ni/0 does the same, but for all nodes in the network.
  """.
  -spec ni() -> ok.

  -doc """
  Loads Module on all nodes.
  Types: `Module :: module()`.
  """.
  -spec nl(Module) -> abcast | error.

  -doc """
  Equivalent to regs/0.
  """.
  -spec nregs() -> ok.

  -doc """
  Displays information about a process, Equivalent to process_info(Pid), but location transparent.
  Types: `Pid :: pid()`.
  """.
  -spec pi(Pid) -> [{atom(), term()}].

  -doc """
  Equivalent to pi(pid(X, Y, Z)).
  Types: `X :: non_neg_integer(), Y :: non_neg_integer(), Z :: non_neg_integer()`.
  """.
  -spec pi(X, Y, Z) -> [{atom(), term()}].

  -doc """
  Converts X, Y, Z to pid <X.Y.Z>. This function is only to be used when debugging.
  Types: `X :: non_neg_integer(), Y :: non_neg_integer(), Z :: non_neg_integer()`.
  """.
  -spec pid(X, Y, Z) -> pid().

  -doc """
  Prints the name of the working directory.
  """.
  -spec pwd() -> ok.

  -doc """
  This function is shorthand for init:stop(), that is, it causes the node to stop in a controlled fashion.
  """.
  -spec q() -> no_return().

  -doc """
  regs/0 displays information about all registered processes. nregs/0 does the same, but for all nodes in the network.
  """.
  -spec regs() -> ok.

  -doc """
  Prints the node uptime (as specified by erlang:statistics(wall_clock)) in human-readable form.
  """.
  -spec uptime() -> ok.

  -doc """
  Finds undefined functions, unused functions, and calls to deprecated functions in a module by calling xref:m/1.
  """.
  -spec xm(module() | file:filename()) -> XRefMRet :: term().

  -doc """
  Generates an LALR-1 parser. Equivalent to:
  """.
  -spec y(file:name()) -> YeccFileRet :: term().

  -doc """
  Generates an LALR-1 parser. Equivalent to:
  """.
  -spec y(file:name(), [yecc:option()]) -> YeccFileRet :: yecc:yecc_ret().
