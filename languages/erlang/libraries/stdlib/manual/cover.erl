-doc """
Erlang/OTP tools module. Call its exports as `cover:Function(Args)`.
""".
-module(cover).

  -doc """
  Equivalent to analyse('_', coverage, function).
  """.
  -spec analyse() -> {result, analyse_ok(), analyse_fail()} | {error, not_main_node}.

  -doc """
  Analyzes one or more modules as specified by Arg.
  Types: `Analysis :: analysis(); (Level) -> {result, analyse_ok(), analyse_fail()} | {error, not_main_node} when Level :: level(); (Modules) -> OneResult | {result, analyse_ok(), analyse_fail()} | {error, not_main_node} when Modules :: modules(), OneResult :: one_result()`.
  """.
  -spec analyse(Analysis) -> {result, analyse_ok(), analyse_fail()} | {error, not_main_node}.

  -doc """
  Analyzes one or more modules as specified by Arg1 and Arg2.
  Types: `Analysis :: analysis(), Level :: level(); (Modules, Analysis) -> OneResult | {result, analyse_ok(), analyse_fail()} | {error, not_main_node} when Analysis :: analysis(), Modules :: modules(), OneResult :: one_result(); (Modules, Level) -> OneResult | {result, analyse_ok(), analyse_fail()} | {error, not_main_node} when Level :: level(), Modules :: modules(), OneResult :: one_result()`.
  """.
  -spec analyse(Analysis, Level) -> {result, analyse_ok(), analyse_fail()} | {error, not_main_node}.

  -doc """
  Perform analysis of one or more cover-compiled modules, as specified by Analysis and Level, by examining the contents of the internal database.
  Types: `Analysis :: analysis(), Level :: level(), Modules :: modules(), OneResult :: one_result()`.
  """.
  -spec analyse(Modules, Analysis, Level) -> OneResult | {result, analyse_ok(), analyse_fail()} | {error, not_main_node}.

  -doc """
  Equivalent to analyse_to_file('_', []).
  """.
  -spec analyse_to_file() -> {result, analyse_file_ok(), analyse_file_fail()} | {error, not_main_node}.

  -doc """
  If Arg is a list of analyse_option() options, this call is equivalent to analyse_to_file('_', Arg).
  Types: `Modules :: modules(), Answer :: analyse_answer(); (Options) -> {result, analyse_file_ok(), analyse_file_fail()} | {error, not_main_node} when Options :: [analyse_option()]`.
  """.
  -spec analyse_to_file(Modules) -> Answer | {result, analyse_file_ok(), analyse_file_fail()} | {error, not_main_node}.

  -doc """
  Outputs copies of the source code for the given modules annotated with execution counts for each executable line.
  Types: `Modules :: modules(), Options :: [analyse_option()], Answer :: analyse_answer()`.
  """.
  -spec analyse_to_file(Modules, Options) -> Answer | {result, analyse_file_ok(), analyse_file_fail()} | {error, not_main_node}.

  -doc """
  Equivalent to async_analyse_to_file/3.
  Types: `Module :: module()`.
  """.
  -spec async_analyse_to_file(Module) -> pid().

  -doc """
  Equivalent to async_analyse_to_file/3.
  Types: `Module :: module(), OutFile :: file:filename(); (Module, Options) -> pid() when Module :: module(), Options :: [Option], Option :: html`.
  """.
  -spec async_analyse_to_file(Module, OutFile) -> pid().

  -doc """
  This function works the same way as analyse_to_file/2 except that it is asynchronous instead of synchronous.
  Types: `Module :: module(), OutFile :: file:filename(), Options :: [Option], Option :: html`.
  """.
  -spec async_analyse_to_file(Module, OutFile, Options) -> pid().

  -doc """
  Equivalent to compile_module(ModFiles, []).
  Types: `ModFiles :: mod_files(), Result :: compile_result()`.
  """.
  -spec compile(ModFiles) -> Result | [Result].

  -doc """
  Equivalent to compile_module(ModFile, Options).
  Types: `ModFiles :: mod_files(), Options :: [option()], Result :: compile_result()`.
  """.
  -spec compile(ModFiles, Options) -> Result | [Result].

  -doc """
  Cover-compiles one or more modules based .beam files containing abstract code (option debug_info).
  Types: `ModFiles :: beam_mod_files(), Result :: compile_beam_result()`.
  """.
  -spec compile_beam(ModFiles) -> Result | [Result].

  -doc """
  Equivalent to compile_beam_directory(".").
  Types: `Reason :: file_error(), Result :: compile_beam_result()`.
  """.
  -spec compile_beam_directory() -> [Result] | {error, Reason}.

  -doc """
  Cover-compiles all .beam files in directory Dir in the same way as compile_beam/1.
  Types: `Dir :: file:filename(), Reason :: file_error(), Result :: compile_beam_result()`.
  """.
  -spec compile_beam_directory(Dir) -> [Result] | {error, Reason}.

  -doc """
  Equivalent to compile_directory(".", []).
  Types: `Reason :: file_error(), Result :: compile_result()`.
  """.
  -spec compile_directory() -> [Result] | {error, Reason}.

  -doc """
  Equivalent to compile_directory(Dir, []).
  Types: `Dir :: file:filename(), Reason :: file_error(), Result :: compile_result()`.
  """.
  -spec compile_directory(Dir) -> [Result] | {error, Reason}.

  -doc """
  Compiles all modules (.erl files) in a directory Dir for Cover analysis the same way as compile_module/1,2 and returns a list of Result.
  Types: `Dir :: file:filename(), Options :: [option()], Reason :: file_error(), Result :: compile_result()`.
  """.
  -spec compile_directory(Dir, Options) -> [Result] | {error, Reason}.

  -doc """
  Equivalent to compile_module(ModFile, []).
  Types: `ModFiles :: mod_files(), Result :: compile_result()`.
  """.
  -spec compile_module(ModFiles) -> Result | [Result].

  -doc """
  Cover-compiles one or more modules.
  Types: `ModFiles :: mod_files(), Options :: [option()], Result :: compile_result()`.
  """.
  -spec compile_module(ModFiles, Options) -> Result | [Result].

  -doc """
  Equivalent to export(File, '_').
  Types: `File :: file:filename(), Reason :: export_reason()`.
  """.
  -spec export(File) -> ok | {error, Reason}.

  -doc """
  Exports the current coverage data for Module to the file ExportFile.
  Types: `File :: file:filename(), Module :: module(), Reason :: export_reason()`.
  """.
  -spec export(File, Module) -> ok | {error, Reason}.

  -doc """
  Fetches data from the Cover database on the remote nodes and stores it on the main node.
  Types: `Nodes :: node() | [node()]`.
  """.
  -spec flush(Nodes) -> ok | {error, not_main_node}.

  -doc """
  Imports coverage data from the file ExportFile created with export/1,2.
  Types: `ExportFile :: file:filename(), Reason :: {cant_open_file, ExportFile, FileReason :: term()} | not_main_node`.
  """.
  -spec import(ExportFile) -> ok | {error, Reason}.

  -doc """
  Returns a list of all imported files.
  """.
  -spec imported() -> [file:filename()] | {error, not_main_node}.

  -doc """
  Returns a list of all modules for which there are imported data.
  """.
  -spec imported_modules() -> [module()] | {error, not_main_node}.

  -doc """
  Returns {file, File} if the module Module is cover-compiled, or false otherwise.
  Types: `Module :: module()`.
  """.
  -spec is_compiled(Module) -> {file, File :: file:filename()} | false | {error, not_main_node}.

  -doc """
  Only support running Cover on the local node.
  """.
  -spec local_only() -> ok | {error, too_late}.

  -doc """
  Returns a list with all modules that are currently cover-compiled.
  """.
  -spec modules() -> [module()] | {error, not_main_node}.

  -doc """
  Resets all coverage data for all cover-compiled modules in the Cover database on all nodes.
  """.
  -spec reset() -> ok | {error, not_main_node}.

  -doc """
  Resets all coverage data for the cover-compiled module Module in the Cover database on all nodes.
  Types: `Module :: module()`.
  """.
  -spec reset(Module) -> ok | {error, not_main_node} | {error, {not_cover_compiled, Module}}.

  -doc """
  Starts the Cover server which owns the Cover internal database. This function is called automatically by the other functions in the module.
  Types: `Reason :: {already_started, pid()} | term()`.
  """.
  -spec start() -> {ok, pid()} | {error, Reason}.

  -doc """
  Starts a Cover server on the each of given nodes, and loads all cover compiled modules.
  Types: `Nodes :: node() | [node()], StartedNodes :: [node()]`.
  """.
  -spec start(Nodes) -> {ok, StartedNodes} | {error, not_main_node} | {error, local_only}.

  -doc """
  Stops the Cover server and unloads all cover-compiled code.
  """.
  -spec stop() -> ok | {error, not_main_node}.

  -doc """
  Stops the Cover server and unloads all cover-compiled code on the given nodes.
  Types: `Nodes :: node() | [node()]`.
  """.
  -spec stop(Nodes) -> ok | {error, not_main_node}.

  -doc """
  Returns a list with all nodes that are part of the coverage analysis.
  """.
  -spec which_nodes() -> [node()].
