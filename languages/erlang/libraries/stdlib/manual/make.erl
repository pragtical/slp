-doc """
Erlang/OTP tools module. Call its exports as `make:Function(Args)`.
""".
-module(make).

  -doc """
  Equivalent to all([]).
  """.
  -spec all() -> up_to_date | error.

  -doc """
  This function determines the set of modules to compile and the compile options to use, by first looking for the emake make option, if not present reads the configuration from a file named Emakefile (see below). If no such file is found, the set of modules to compile defaults to all modules in the current working directory.
  Types: `Options :: [Option], Option :: noexec | load | netload | {emake, Emake} | compile:option(), Emake :: [EmakeElement], EmakeElement :: Modules | {Modules, [compile:option()]}, Modules :: atom() | [atom()]`.
  """.
  -spec all(Options) -> up_to_date | error.

  -doc """
  Equivalent to files(ModFiles, []).
  Types: `ModFiles :: [(Module :: module()) | (File :: file:filename())]`.
  """.
  -spec files(ModFiles) -> up_to_date | error.

  -doc """
  This function does exactly the same thing as all/0,1, but for the specified ModFiles, which is a list of module or file names.
  Types: `ModFiles :: [(Module :: module()) | (File :: file:filename())], Options :: [Option], Option :: noexec | load | netload | compile:option()`.
  """.
  -spec files(ModFiles, Options) -> up_to_date | error.
