-doc """
Erlang/OTP edoc module. Call its exports as `edoc_layout:Function(Args)`.
""".
-module(edoc_layout).

  -doc """
  The layout function.
  Types: `Element :: edoc:edoc_module(), Options :: options()`.
  """.
  -spec module(Element, Options) -> term().

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec overview(Element :: term(), Options :: options()) -> term().

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec type(Element :: term()) -> term().
