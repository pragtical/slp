-doc """
Erlang/OTP edoc module. Call its exports as `edoc_lib:Function(Args)`.
""".
-module(edoc_lib).

  -doc """
  Creates an environment data structure used by parts of EDoc for generating references, etc. See edoc:run/2 for a description of the options file_suffix, app_default and doc_path.
  Types: `App :: atom() | no_app, Modules :: [module()], Options :: proplist()`.
  """.
  -spec get_doc_env(App, Modules, Options) -> edoc:env().

  -doc """
  Infer application containing the given module.
  """.
  -spec infer_module_app(module()) -> no_app | {app, atom()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec write_file(Text, Dir, Name, Options) -> term().
