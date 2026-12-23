-doc """
Erlang/OTP edoc module. Call its exports as `edoc_run:Function(Args)`.
""".
-module(edoc_run).

  -doc """
  Calls edoc:application/3 with the corresponding arguments. The strings in the list are parsed as Erlang constant terms. The list can be either [App], [App, Options] or [App, Dir, Options]. In the first case edoc:application/1 is called instead; in the second case, edoc:application/2 is called.
  """.
  -spec application(args()) -> no_return().

  -doc """
  Calls edoc:file/2 with the corresponding arguments. The strings in the list are parsed as Erlang constant terms. The list can be either [File] or [File, Options]. In the first case, an empty list of options is passed to edoc:file/2.
  """.
  -spec file(args()) -> no_return().

  -doc """
  Calls edoc:files/2 with the corresponding arguments. The strings in the list are parsed as Erlang constant terms. The list can be either [Files] or [Files, Options]. In the first case, edoc:files/1 is called instead.
  """.
  -spec files(args()) -> no_return().
