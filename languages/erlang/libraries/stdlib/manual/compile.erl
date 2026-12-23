-doc """
Erlang/OTP compiler module. Call its exports as `compile:Function(Args)`.
""".
-module(compile).

  -doc """
  Return compiler options given via the environment variable ERL_COMPILER_OPTIONS. If the value is a list, it is returned as is. If it is not a list, it is put into a list.
  """.
  -spec env_compiler_options() -> [term()].

  -doc """
  Is the same as file(File, [verbose,report_errors,report_warnings]).
  """.
  -spec file(module() | file:filename()) -> CompRet :: comp_ret().

  -doc """
  Compiles the code in the file File, which is an Erlang source code file without the .erl extension.
  """.
  -spec file(File :: module() | file:filename(), Options :: [option()] | option()) -> CompRet :: comp_ret().

  -doc """
  Uses an ErrorDescriptor and returns a deep list of characters that describes the error.
  """.
  -spec format_error(ErrorDescription :: error_description()) -> string().

  -doc """
  Is the same as forms(Forms, [verbose,report_errors,report_warnings]).
  """.
  -spec forms(forms()) -> CompRet :: comp_ret().

  -doc """
  Analogous to file/1, but takes a list of forms (in either Erlang abstract or Core Erlang format representation) as first argument.
  """.
  -spec forms(Forms :: forms(), Options :: [option()] | option()) -> CompRet :: comp_ret().

  -doc """
  Works like file/2, except that the environment variable ERL_COMPILER_OPTIONS is not consulted.
  """.
  -spec noenv_file(File :: module() | file:filename(), Options :: [option()] | option()) -> comp_ret().

  -doc """
  Works like forms/2, except that the environment variable ERL_COMPILER_OPTIONS is not consulted.
  """.
  -spec noenv_forms(Forms :: forms(), Options :: [option()] | option()) -> comp_ret().

  -doc """
  Works like output_generated/1, except that the environment variable ERL_COMPILER_OPTIONS is not consulted.
  """.
  -spec noenv_output_generated(Options :: [option()]) -> boolean().

  -doc """
  Determines whether the compiler generates a BEAM file with the given options.
  """.
  -spec output_generated(Options :: [option()]) -> boolean().
