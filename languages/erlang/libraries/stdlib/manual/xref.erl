-doc """
Erlang/OTP tools module. Call its exports as `xref:Function(Args)`.
""".
-module(xref).

  -doc """
  Equivalent to add_application(XrefServer, Directory, []).
  Types: `XrefServer :: xref(), Directory :: directory(), Reason :: {application_clash, {application(), directory(), directory()}} | add_dir_rsn()`.
  """.
  -spec add_application(XrefServer, Directory) -> {ok, application()} | {error, module(), Reason}.

  -doc """
  Adds an application, the modules of the application, and module data of the modules to an Xref server.
  Types: `XrefServer :: xref(), Directory :: directory(), Options :: Option | [Option], Option :: {builtins, boolean()} | {name, application()} | {verbose, boolean()} | {warnings, boolean()} | builtins | verbose | warnings, Reason :: {application_clash, {application(), directory(), directory()}} | add_dir_rsn()`.
  """.
  -spec add_application(XrefServer, Directory, Options) -> {ok, application()} | {error, module(), Reason}.

  -doc """
  Equivalent to add_directory(Name, Directory, []).
  Types: `XrefServer :: xref(), Directory :: directory(), Modules :: [module()], Reason :: {application_clash, {application(), directory(), directory()}} | add_dir_rsn()`.
  """.
  -spec add_directory(XrefServer, Directory) -> {ok, Modules} | {error, module(), Reason}.

  -doc """
  Adds the modules found in the given directory and the modules' data to an Xref server.
  Types: `XrefServer :: xref(), Directory :: directory(), Options :: Option | [Option], Option :: {builtins, boolean()} | {recurse, boolean()} | {verbose, boolean()} | {warnings, boolean()} | builtins | recurse | verbose | warnings, Modules :: [module()], Reason :: add_dir_rsn()`.
  """.
  -spec add_directory(XrefServer, Directory, Options) -> {ok, Modules} | {error, module(), Reason}.

  -doc """
  Equivalent to add_module(Name, File, []).
  Types: `XrefServer :: xref(), File :: file:filename(), Reason :: add_mod_rsn()`.
  """.
  -spec add_module(XrefServer, File) -> {ok, module()} | {error, module(), Reason}.

  -doc """
  Adds a module and its module data to an Xref server.
  Types: `XrefServer :: xref(), File :: file:filename(), Options :: Option | [Option], Option :: {builtins, boolean()} | {verbose, boolean()} | {warnings, boolean()} | builtins | verbose | warnings, Reason :: add_mod_rsn()`.
  """.
  -spec add_module(XrefServer, File, Options) -> {ok, module()} | {error, module(), Reason}.

  -doc """
  Equivalent to add_release(Name, Directory, []).
  Types: `XrefServer :: xref(), Directory :: directory(), Reason :: {application_clash, {application(), directory(), directory()}} | {release_clash, {release(), directory(), directory()}} | add_dir_rsn()`.
  """.
  -spec add_release(XrefServer, Directory) -> {ok, release()} | {error, module(), Reason}.

  -doc """
  Adds a release, the applications of the release, the modules of the applications, and module data of the modules to an Xref server.
  Types: `XrefServer :: xref(), Directory :: directory(), Options :: Option | [Option], Option :: {builtins, boolean()} | {name, release()} | {verbose, boolean()} | {warnings, boolean()} | builtins | verbose | warnings, Reason :: {application_clash, {application(), directory(), directory()}} | {release_clash, {release(), directory(), directory()}} | add_dir_rsn()`.
  """.
  -spec add_release(XrefServer, Directory, Options) -> {ok, release()} | {error, module(), Reason}.

  -doc """
  Equivalent to analyze(XrefServer, Analysis, []).
  Types: `XrefServer :: xref(), Analysis :: analysis(), Answer :: [term()], Reason :: analyze_rsn()`.
  """.
  -spec analyze(XrefServer, Analysis) -> {ok, Answer} | {error, module(), Reason}.

  -doc """
  Evaluates a predefined analysis.
  Types: `XrefServer :: xref(), Analysis :: analysis(), Options :: Option | [Option], Option :: {verbose, boolean()} | verbose, Answer :: [term()], Reason :: analyze_rsn()`.
  """.
  -spec analyze(XrefServer, Analysis, Options) -> {ok, Answer} | {error, module(), Reason}.

  -doc """
  The modules found in the given directory are checked for calls to deprecated functions, calls to undefined functions, and for unused local functions.
  Types: `Directory :: directory(), DebugInfoResult :: {deprecated, [funcall()]} | {undefined, [funcall()]} | {unused, [mfa()]}, NoDebugInfoResult :: {deprecated, [xmfa()]} | {undefined, [xmfa()]}, Reason :: {file_error, file(), file_error()} | {invalid_filename, term()} | {unrecognized_file, file()} | beam_lib:chnk_rsn()`.
  """.
  -spec d(Directory) -> [DebugInfoResult] | [NoDebugInfoResult] | {error, module(), Reason}.

  -doc """
  Removes all user variables of an Xref server.
  Types: `XrefServer :: xref()`.
  """.
  -spec forget(XrefServer) -> ok.

  -doc """
  Removes the user variables given by Variables from an Xref server.
  Types: `XrefServer :: xref(), Variables :: variable() | [variable()], Reason :: {not_user_variable, term()}`.
  """.
  -spec forget(XrefServer, Variables) -> ok | {error, module(), Reason}.

  -doc """
  Given the error returned by any function of this module, the function format_error returns a descriptive string of the error in English.
  Types: `Error :: {error, module(), Reason :: term()}`.
  """.
  -spec format_error(Error) -> io_lib:chars().

  -doc """
  Returns a list of all options and their default values.
  Types: `XrefServer :: xref(), Option :: builtins | recurse | verbose | warnings, Value :: boolean()`.
  """.
  -spec get_default(XrefServer) -> [{Option, Value}].

  -doc """
  Returns the default value for option Option.
  Types: `XrefServer :: xref(), Option :: builtins | recurse | verbose | warnings, Value :: boolean(), Reason :: {invalid_options, term()}`.
  """.
  -spec get_default(XrefServer, Option) -> {ok, Value} | {error, module(), Reason}.

  -doc """
  Returns the library path.
  Types: `XrefServer :: xref(), LibraryPath :: library_path()`.
  """.
  -spec get_library_path(XrefServer) -> {ok, LibraryPath}.

  -doc """
  The info/1 function returns information as a list of pairs {Tag, term() in some order about the state and the module data of an Xref server.
  Types: `XrefServer :: xref(), Info :: info()`.
  """.
  -spec info(XrefServer) -> [Info].

  -doc """
  Returns information about all items belonging to category Category. See info/3 for details.
  Types: `XrefServer :: xref(), Category :: modules | applications | releases | libraries, Item :: module() | application() | release() | library(), Info :: info()`.
  """.
  -spec info(XrefServer, Category) -> [{Item, [Info]}] | {error, module(), {no_such_info, Category}}.

  -doc """
  The info functions return information as a list of pairs {Tag, term()} in some order about the state and the module data of an Xref server.
  Types: `XrefServer :: xref(), Category :: modules | applications | releases | libraries, Items :: Item | [Item], Item :: module() | application() | release() | library(), Info :: info(), Reason :: {no_such_application, Item} | {no_such_info, Category} | {no_such_library, Item} | {no_such_module, Item} | {no_such_release, Item}`.
  """.
  -spec info(XrefServer, Category, Items) -> [{Item, [Info]}] | {error, module(), Reason}.

  -doc """
  The given BEAM file (with or without the .beam extension) or the file found by calling code:which(Module) is checked for calls to deprecated functions, calls to undefined functions, and for unused local functions.
  Types: `FileOrModule :: file:filename() | module(), DebugInfoResult :: {deprecated, [funcall()]} | {undefined, [funcall()]} | {unused, [mfa()]}, NoDebugInfoResult :: {deprecated, [xmfa()]} | {undefined, [xmfa()]}, Reason :: {cover_compiled, Module :: module()} | {file_error, file(), file_error()} | {interpreted, Module :: module()} | {invalid_filename, term()} | {no_such_module, Module :: module()} | beam_lib:chnk_rsn()`.
  """.
  -spec m(FileOrModule) -> [DebugInfoResult] | [NoDebugInfoResult] | {error, module(), Reason}.

  -doc """
  Equivalent to q(XrefServer, Query, []).
  Types: `XrefServer :: xref(), Query :: string() | atom(), Answer :: answer(), Reason :: q_rsn()`.
  """.
  -spec q(XrefServer, Query) -> {ok, Answer} | {error, module(), Reason}.

  -doc """
  Evaluates a query in the context of an Xref server, and returns the value of the last statement.
  Types: `XrefServer :: xref(), Query :: string() | atom(), Options :: Option | [Option], Option :: {verbose, boolean()} | verbose, Answer :: answer(), Reason :: q_rsn()`.
  """.
  -spec q(XrefServer, Query, Options) -> {ok, Answer} | {error, module(), Reason}.

  -doc """
  Removes applications and their modules and module data from an Xref server.
  Types: `XrefServer :: xref(), Applications :: application() | [application()], Reason :: {no_such_application, application()}`.
  """.
  -spec remove_application(XrefServer, Applications) -> ok | {error, module(), Reason}.

  -doc """
  Removes analyzed modules and module data from an Xref server.
  Types: `XrefServer :: xref(), Modules :: module() | [module()], Reason :: {no_such_module, module()}`.
  """.
  -spec remove_module(XrefServer, Modules) -> ok | {error, module(), Reason}.

  -doc """
  Removes releases and their applications, modules, and module data from an Xref server.
  Types: `XrefServer :: xref(), Releases :: release() | [release()], Reason :: {no_such_release, release()}`.
  """.
  -spec remove_release(XrefServer, Releases) -> ok | {error, module(), Reason}.

  -doc """
  Equivalent to replace_application(XrefServer, Application, Directory, []).
  Types: `XrefServer :: xref(), Application :: application(), Directory :: directory(), Reason :: {no_such_application, Application} | add_dir_rsn()`.
  """.
  -spec replace_application(XrefServer, Application, Directory) -> {ok, Application} | {error, module(), Reason}.

  -doc """
  Replaces the modules of an application with other modules read from an application directory.
  Types: `XrefServer :: xref(), Application :: application(), Directory :: directory(), Options :: Option | [Option], Option :: {builtins, boolean()} | {verbose, boolean()} | {warnings, boolean()} | builtins | verbose | warnings, Reason :: {application_clash, {application(), directory(), directory()}} | {no_such_application, Application} | add_dir_rsn()`.
  """.
  -spec replace_application(XrefServer, Application, Directory, Options) -> {ok, Application} | {error, module(), Reason}.

  -doc """
  Equivalent to replace_module(XrefServer, Module, File, []).
  Types: `XrefServer :: xref(), Module :: module(), File :: file(), Reason :: {module_mismatch, Module, ReadModule :: module()} | {no_such_module, Module} | add_mod_rsn()`.
  """.
  -spec replace_module(XrefServer, Module, File) -> {ok, Module} | {error, module(), Reason}.

  -doc """
  Replaces module data of an analyzed module with data read from a BEAM file.
  Types: `XrefServer :: xref(), Module :: module(), File :: file(), Options :: Option | [Option], Option :: {verbose, boolean()} | {warnings, boolean()} | verbose | warnings, Reason :: {module_mismatch, Module, ReadModule :: module()} | {no_such_module, Module} | add_mod_rsn()`.
  """.
  -spec replace_module(XrefServer, Module, File, Options) -> {ok, Module} | {error, module(), Reason}.

  -doc """
  Sets default values for multiple options given by OptionValues.
  Types: `XrefServer :: xref(), OptionValues :: OptionValue | [OptionValue], OptionValue :: {Option, Value}, Option :: builtins | recurse | verbose | warnings, Value :: boolean(), Reason :: {invalid_options, term()}`.
  """.
  -spec set_default(XrefServer, OptionValues) -> ok | {error, module(), Reason}.

  -doc """
  Sets the default value of one or more options.
  Types: `XrefServer :: xref(), Option :: builtins | recurse | verbose | warnings, Value :: boolean(), OldValue :: boolean(), Reason :: {invalid_options, term()}`.
  """.
  -spec set_default(XrefServer, Option, Value) -> {ok, OldValue} | {error, module(), Reason}.

  -doc """
  Equivalent to set_library_path(XrefServer, LibraryPath, []).
  Types: `XrefServer :: xref(), LibraryPath :: library_path(), Reason :: {file_error, file(), file_error()} | {invalid_options, term()} | {invalid_path, term()}`.
  """.
  -spec set_library_path(XrefServer, LibraryPath) -> ok | {error, module(), Reason}.

  -doc """
  Sets the library path.
  Types: `XrefServer :: xref(), LibraryPath :: library_path(), Options :: Option | [Option], Option :: {verbose, boolean()} | verbose, Reason :: {invalid_options, term()} | {invalid_path, term()}`.
  """.
  -spec set_library_path(XrefServer, LibraryPath, Options) -> ok | {error, module(), Reason}.

  -doc """
  Creates an Xref server.
  Types: `NameOrOptions :: Name | Options, Name :: atom(), Options :: Option | [Option], Option :: {xref_mode, mode()} | term()`.
  """.
  -spec start(NameOrOptions) -> {ok, pid()} | {error, {already_started, pid()}}.

  -doc """
  Creates an Xref server with a given name.
  Types: `Name :: atom(), Options :: Option | [Option], Option :: {xref_mode, mode()} | term()`.
  """.
  -spec start(Name, Options) -> {ok, pid()} | {error, {already_started, pid()}}.

  -doc """
  Stops an Xref server.
  Types: `XrefServer :: xref()`.
  """.
  -spec stop(XrefServer) -> stopped.

  -doc """
  Equivalent to update(XrefServer, []).
  Types: `XrefServer :: xref(), Modules :: [module()], Reason :: {module_mismatch, module(), ReadModule :: module()} | add_mod_rsn()`.
  """.
  -spec update(XrefServer) -> {ok, Modules} | {error, module(), Reason}.

  -doc """
  Replaces the module data of all analyzed modules the BEAM files of which have been modified since last read by an add function or update.
  Types: `XrefServer :: xref(), Options :: Option | [Option], Option :: {verbose, boolean()} | {warnings, boolean()} | verbose | warnings, Modules :: [module()], Reason :: {module_mismatch, module(), ReadModule :: module()} | add_mod_rsn()`.
  """.
  -spec update(XrefServer, Options) -> {ok, Modules} | {error, module(), Reason}.

  -doc """
  Equivalent to variables(XrefServer, []).
  Types: `XrefServer :: xref(), VariableInfo :: {predefined, [variable()]} | {user, [variable()]}`.
  """.
  -spec variables(XrefServer) -> {ok, [VariableInfo]}.

  -doc """
  Returns a sorted lists of the names of the variables of an Xref server.
  Types: `XrefServer :: xref(), Options :: Option | [Option], Option :: predefined | user | {verbose, boolean()} | verbose, VariableInfo :: {predefined, [variable()]} | {user, [variable()]}`.
  """.
  -spec variables(XrefServer, Options) -> {ok, [VariableInfo]}.
