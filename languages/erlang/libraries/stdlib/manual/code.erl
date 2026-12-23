-doc """
Erlang/OTP kernel module. Call its exports as `code:Function(Args)`.
""".
-module(code).

  -doc """
  Equivalent to add_pathz(Dir, nocache).
  Types: `Dir :: file:filename()`.
  """.
  -spec add_path(Dir) -> add_path_ret().

  -doc """
  Equivalent to add_pathz(Dir, Cache).
  Types: `Dir :: file:filename()`.
  """.
  -spec add_path(Dir, cache()) -> add_path_ret().

  -doc """
  Equivalent to add_patha(Dir, nocache).
  Types: `Dir :: file:filename()`.
  """.
  -spec add_patha(Dir) -> add_path_ret().

  -doc """
  Adds Dir to the beginning of the code path.
  Types: `Dir :: file:filename()`.
  """.
  -spec add_patha(Dir, cache()) -> add_path_ret().

  -doc """
  Equivalent to add_pathsz(Dirs, nocache).
  Types: `Dirs :: [Dir :: file:filename()]`.
  """.
  -spec add_paths(Dirs) -> ok.

  -doc """
  Equivalent to add_pathsz(Dirs, Cache).
  Types: `Dirs :: [Dir :: file:filename()]`.
  """.
  -spec add_paths(Dirs, cache()) -> ok.

  -doc """
  Equivalent to add_pathsa(Dirs, nocache).
  Types: `Dirs :: [Dir :: file:filename()]`.
  """.
  -spec add_pathsa(Dirs) -> ok.

  -doc """
  Traverses Dirs and adds each Dir to the beginning of the code path.
  Types: `Dirs :: [Dir :: file:filename()]`.
  """.
  -spec add_pathsa(Dirs, cache()) -> ok.

  -doc """
  Equivalent to add_pathsz(Dirs, nocache).
  Types: `Dirs :: [Dir :: file:filename()]`.
  """.
  -spec add_pathsz(Dirs) -> ok.

  -doc """
  Adds the directories in Dirs to the end of the code path.
  Types: `Dirs :: [Dir :: file:filename()]`.
  """.
  -spec add_pathsz(Dirs, cache()) -> ok.

  -doc """
  Equivalent to add_pathz(Dir, nocache).
  Types: `Dir :: file:filename()`.
  """.
  -spec add_pathz(Dir) -> add_path_ret().

  -doc """
  Adds Dir as the directory last in the code path.
  Types: `Dir :: file:filename()`.
  """.
  -spec add_pathz(Dir, cache()) -> add_path_ret().

  -doc """
  Returns a list of tuples {Module, Filename, Loaded} for all available modules.
  Types: `Module :: string(), Filename :: loaded_filename(), Loaded :: boolean()`.
  """.
  -spec all_available() -> [{Module, Filename, Loaded}].

  -doc """
  Returns a list of tuples {Module, Loaded} for all loaded modules.
  Types: `Module :: module(), Loaded :: loaded_filename()`.
  """.
  -spec all_loaded() -> [{Module, Loaded}].

  -doc """
  Tries to load all of the modules in the list Modules atomically.
  Types: `Modules :: [Module | {Module, Filename, Binary}], Module :: module(), Filename :: file:filename(), Binary :: binary(), What :: badfile | nofile | on_load_not_allowed | duplicated | not_purged | sticky_directory | pending_on_load`.
  """.
  -spec atomic_load(Modules) -> ok | {error, [{Module, What}]}.

  -doc """
  Searches all directories in the code path for module names with identical names and writes a report to stdout.
  """.
  -spec clash() -> ok.

  -doc """
  Clears the code path cache.
  """.
  -spec clear_cache() -> ok.

  -doc """
  Returns the compiler library directory.
  """.
  -spec compiler_dir() -> file:filename().

  -doc """
  Returns true if the system supports coverage and false otherwise.
  Types: `Supported :: boolean()`.
  """.
  -spec coverage_support() -> Supported.

  -doc """
  Deletes a directory from the code path.
  Types: `NameOrDir :: Name | Dir, Name :: atom(), Dir :: file:filename(), What :: bad_name`.
  """.
  -spec del_path(NameOrDir) -> boolean() | {error, What}.

  -doc """
  Deletes directories from the code path.
  Types: `NamesOrDirs :: [Name | Dir], Name :: atom(), Dir :: file:filename()`.
  """.
  -spec del_paths(NamesOrDirs) -> ok.

  -doc """
  Removes the current code for Module, that is, the current code for Module is made old.
  Types: `Module :: module()`.
  """.
  -spec delete(Module) -> boolean().

  -doc """
  Tries to load a module in the same way as load_file/1, unless the module is already loaded.
  Types: `Module :: module(), What :: embedded | badfile | nofile | on_load_failure`.
  """.
  -spec ensure_loaded(Module) -> {module, Module} | {error, What}.

  -doc """
  Tries to load any modules not already loaded in the list Modules in the same way as load_file/1.
  Types: `Module :: module(), What :: badfile | nofile | on_load_failure`.
  """.
  -spec ensure_modules_loaded([Module]) -> ok | {error, [{Module, What}]}.

  -doc """
  Tries to load code for all modules that have been previously prepared by prepare_loading/1.
  Types: `Prepared :: prepared_code(), Module :: module(), What :: not_purged | sticky_directory | pending_on_load`.
  """.
  -spec finish_loading(Prepared) -> ok | {error, [{Module, What}]}.

  -doc """
  Return either function or line coverage data for module Module.
  Types: `Level :: function | line | cover_id_line, Result :: [{Entity, CoverageInfo}], Entity :: {Function, Arity} | Line | CoverId, CoverageInfo :: Covered | Counter, Function :: atom(), Arity :: arity(), Line :: non_neg_integer(), CoverId :: pos_integer(), Covered :: boolean(), Counter :: non_neg_integer()`.
  """.
  -spec get_coverage(Level, module()) -> Result.

  -doc """
  Returns the coverage mode as set by option +JPcover for erl or set_coverage_mode/1.
  Types: `Mode :: coverage_mode()`.
  """.
  -spec get_coverage_mode() -> Mode.

  -doc """
  Get coverage mode for the given module.
  Types: `Module :: module(), Mode :: coverage_mode()`.
  """.
  -spec get_coverage_mode(Module) -> Mode.

  -doc """
  Returns EEP 48 style documentation for Module if available.
  Types: `Module :: module(), DebugInfo :: debug_info()`.
  """.
  -spec get_debug_info(Module) -> DebugInfo.

  -doc """
  Returns EEP 48 style documentation for Module if available.
  Types: `Mod :: module(), Res :: #docs_v1{anno :: term(), beam_language :: term(), format :: term(), module_doc :: term(), metadata :: term(), docs :: term()}, Reason :: non_existing | missing | file:posix()`.
  """.
  -spec get_doc(Mod) -> {ok, Res} | {error, Reason}.

  -doc """
  Returns an atom describing the mode of the code server: interactive or embedded.
  """.
  -spec get_mode() -> embedded | interactive.

  -doc """
  Returns the object code for module Module if found in the code path.
  Types: `Module :: module(), Binary :: binary(), Filename :: file:filename()`.
  """.
  -spec get_object_code(Module) -> {Module, Binary, Filename} | error.

  -doc """
  Returns the code path.
  Types: `Path :: [Dir :: file:filename()]`.
  """.
  -spec get_path() -> Path.

  -doc """
  Checks whether Module is loaded.
  Types: `Module :: module(), Loaded :: loaded_filename()`.
  """.
  -spec is_loaded(Module) -> {file, Loaded} | false.

  -doc """
  Returns true if Module is the name of a module that has been loaded from a sticky directory (in other words: an attempt to reload the module will fail), or false if Module is not a loaded module or is not sticky.
  Types: `Module :: module()`.
  """.
  -spec is_sticky(Module) -> boolean().

  -doc """
  Returns the library directory, $OTPROOT/lib, where $OTPROOT is the root directory of Erlang/OTP.
  """.
  -spec lib_dir() -> file:filename().

  -doc """
  Returns the path for the library directory, the top directory, for an application Name located under $OTPROOT/lib or in a directory referred to with environment variable ERL_LIBS.
  Types: `Name :: atom()`.
  """.
  -spec lib_dir(Name) -> file:filename() | {error, bad_name}.

  -doc """
  Returns the path to a subdirectory directly under the top directory of an application.
  Types: `Name :: atom(), SubDir :: atom()`.
  """.
  -spec lib_dir(Name, SubDir) -> file:filename() | {error, bad_name}.

  -doc """
  Equivalent to load_file(Module), except that Filename is an absolute or relative filename.
  Types: `Filename :: file:filename()`.
  """.
  -spec load_abs(Filename) -> load_ret().

  -doc """
  Loads object code from a binary.
  Types: `Module :: module(), Filename :: loaded_filename(), Binary :: binary(), What :: badarg | load_error_rsn()`.
  """.
  -spec load_binary(Module, Filename, Binary) -> {module, Module} | {error, What}.

  -doc """
  Tries to load the Erlang module Module using the code path.
  Types: `Module :: module()`.
  """.
  -spec load_file(Module) -> load_ret().

  -doc """
  Returns the list of all currently loaded modules for which module_status/1 returns modified.
  """.
  -spec modified_modules() -> [module()].

  -doc """
  See module_status/1 and all_loaded/0 for details.
  """.
  -spec module_status() -> [{module(), module_status()}].

  -doc """
  Returns the status of Module in relation to object file on disk.
  """.
  -spec module_status(Module :: module() | [module()]) -> module_status() | [{module(), module_status()}].

  -doc """
  Returns the object code file extension corresponding to the Erlang machine used.
  """.
  -spec objfile_extension() -> nonempty_string().

  -doc """
  Prepares to load the modules in the list Modules.
  Types: `Modules :: [Module | {Module, Filename, Binary}], Module :: module(), Filename :: file:filename(), Binary :: binary(), Prepared :: prepared_code(), What :: badfile | nofile | on_load_not_allowed | duplicated`.
  """.
  -spec prepare_loading(Modules) -> {ok, Prepared} | {error, [{Module, What}]}.

  -doc """
  Returns the path to the priv directory in an application.
  Types: `Name :: atom()`.
  """.
  -spec priv_dir(Name) -> file:filename() | {error, bad_name}.

  -doc """
  Purges the code for Module, that is, removes code marked as old.
  Types: `Module :: module()`.
  """.
  -spec purge(Module) -> boolean().

  -doc """
  Equivalent to replace_path(Name, Dir, nocache).
  Types: `Name :: atom(), Dir :: file:filename()`.
  """.
  -spec replace_path(Name, Dir) -> replace_path_ret().

  -doc """
  Replaces an old occurrence of a directory named .../Name[-Vsn][/ebin] in the code path, with Dir.
  Types: `Name :: atom(), Dir :: file:filename()`.
  """.
  -spec replace_path(Name, Dir, cache()) -> replace_path_ret().

  -doc """
  Resets coverage information for module Module.
  Types: `Module :: module()`.
  """.
  -spec reset_coverage(Module) -> ok.

  -doc """
  Returns the root directory of Erlang/OTP, which is the directory where it is installed.
  """.
  -spec root_dir() -> file:filename().

  -doc """
  Sets the coverage mode for modules that are subsequently loaded, similar to option +JPcover for erl.
  Types: `Mode :: coverage_mode(), OldMode :: coverage_mode()`.
  """.
  -spec set_coverage_mode(Mode) -> OldMode.

  -doc """
  Equivalent to set_path(PathList, nocache).
  Types: `Path :: [Dir :: file:filename()]`.
  """.
  -spec set_path(Path) -> set_path_ret().

  -doc """
  Sets the code path to the list of directories Path.
  Types: `Path :: [Dir :: file:filename()]`.
  """.
  -spec set_path(Path, cache()) -> set_path_ret().

  -doc """
  Purges the code for Module, that is, removes code marked as old, but only if no processes linger in it.
  Types: `Module :: module()`.
  """.
  -spec soft_purge(Module) -> boolean().

  -doc """
  Marks Dir as sticky.
  Types: `Dir :: file:filename()`.
  """.
  -spec stick_dir(Dir) -> ok | error.

  -doc """
  Unsticks a directory that is marked as sticky.
  Types: `Dir :: file:filename()`.
  """.
  -spec unstick_dir(Dir) -> ok | error.

  -doc """
  Searches the code path for Filename, which is a file of arbitrary type.
  Types: `Filename :: file:filename(), Absname :: file:filename()`.
  """.
  -spec where_is_file(Filename) -> non_existing | Absname.

  -doc """
  If the module is not loaded, this function searches the code path for the first file containing object code for Module and returns the absolute filename.
  Types: `Module :: module(), Which :: loaded_filename() | non_existing`.
  """.
  -spec which(Module) -> Which.
