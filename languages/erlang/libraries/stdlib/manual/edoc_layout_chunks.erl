-doc """
Erlang/OTP edoc module. Call its exports as `edoc_layout_chunks:Function(Args)`.
""".
-module(edoc_layout_chunks).

  -doc """
  Convert EDoc module documentation to an EEP-48 style doc chunk.
  """.
  -spec module(edoc:edoc_module(), proplists:proplist()) -> binary().

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec overview(Element :: term(), proplists:proplist()) -> term().
