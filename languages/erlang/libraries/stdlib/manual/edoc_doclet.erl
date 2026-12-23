-doc """
Erlang/OTP edoc module. Call its exports as `edoc_doclet:Function(Args)`.
""".
-module(edoc_doclet).

  -doc """
  Main doclet entry point. See the file edoc_doclet.hrl for the data structures used for passing parameters.
  """.
  -spec run(edoc_doclet:command(), edoc_doclet:context()) -> ok.
