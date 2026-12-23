-doc """
Erlang/OTP edoc module. Call its exports as `edoc_doclet_chunks:Function(Args)`.
""".
-module(edoc_doclet_chunks).

  -doc """
  Main doclet entry point.
  """.
  -spec run(edoc_doclet:command(), edoc_doclet:context()) -> ok.
