-doc """
Erlang/OTP sasl module. Call its exports as `systools:Function(Args)`.
""".
-module(systools).

  -doc """
  Equivalent to make_relup(Name, UpFrom, DownTo, []).
  Types: `Name :: string(), UpFrom :: [Name | {Name, Descr}], DownTo :: [Name | {Name, Descr}], Descr :: term(), Result :: ok | error | {ok, Relup :: term(), Module, Warnings} | {error, Module, Error}, Module :: atom(), Warnings :: term(), Error :: term()`.
  """.
  -spec make_relup(Name, UpFrom, DownTo) -> Result.

  -doc """
  Generates a release upgrade file relup containing instructions for upgrading from or downgrading to one or more previous releases.
  Types: `Name :: string(), UpFrom :: [Name | {Name, Descr}], DownTo :: [Name | {Name, Descr}], Descr :: term(), Opt :: {path, [Dir]} | restart_emulator | silent | noexec | {outdir, Dir} | warnings_as_errors, Dir :: string(), Result :: ok | error | {ok, Relup :: term(), Module, Warnings} | {error, Module, Error}, Module :: atom(), Warnings :: term(), Error :: term()`.
  """.
  -spec make_relup(Name, UpFrom, DownTo, [Opt]) -> Result.

  -doc """
  Equivalent to make_script/2.
  Types: `Name :: string(), Result :: ok | error | {ok, Module, Warnings} | {error, Module, Error}, Module :: atom(), Warnings :: term(), Error :: term()`.
  """.
  -spec make_script(Name) -> Result.

  -doc """
  Generates a boot script Name.script and its binary version, the boot file Name.boot, unless the {script_name, ScriptName} option is given, in which case the names are ScriptName.script and ScriptName.boot.
  Types: `Name :: string(), Opt :: src_tests | {path, [Dir]} | local | {variables, [Var]} | exref | {exref, [App]} | silent | {outdir, Dir} | no_dot_erlang | no_warn_sasl | warnings_as_errors | {script_name, Name}, Dir :: string(), Var :: {VarName, Prefix}, VarName :: string(), Prefix :: string(), App :: atom(), Result :: ok | error | {ok, Module, Warnings} | {error, Module, Error}, Module :: atom(), Warnings :: term(), Error :: term()`.
  """.
  -spec make_script(Name, [Opt]) -> Result.

  -doc """
  Equivalent to make_tar(Name, []).
  Types: `Name :: string(), Result :: ok | error | {ok, Module :: module(), Warnings :: term()} | {error, Module :: module(), Error :: term()}`.
  """.
  -spec make_tar(Name) -> Result.

  -doc """
  Creates a release package file Name.tar.gz.
  Types: `Name :: string(), Opts :: [Opt], Opt :: {dirs, [IncDir]} | {path, [Dir]} | {variables, [Var]} | {var_tar, VarTar} | {erts, Dir} | erts_all | src_tests | exref | {exref, [App]} | silent | {outdir, Dir} | no_warn_sasl | warnings_as_errors | {extra_files, ExtraFiles}, Dir :: file:filename_all(), IncDir :: src | include | atom(), Var :: {VarName, PreFix}, VarName :: string(), PreFix :: string(), VarTar :: include | ownfile | omit, App :: atom(), Result :: ok | error | {ok, Module :: module(), Warnings :: term()} | {error, Module :: module(), Error :: term()}, ExtraFiles :: [{file:filename_all(), NameInArchive}], NameInArchive :: string()`.
  """.
  -spec make_tar(Name, Opts) -> Result.

  -doc """
  This function transforms the File.script boot script to a binary term, which is stored in the File.boot file.
  Types: `File :: string()`.
  """.
  -spec script2boot(File) -> ok | error.
