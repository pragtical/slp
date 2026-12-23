-doc """
Erlang/OTP stdlib module. Call its exports as `erl_expand_records:Function(Args)`.
""".
-module(erl_expand_records).

  -doc """
  Expands all records in a module to use explicit tuple operations and adds explicit module names to calls to BIFs and imported functions. The returned module has no references to records, attributes, or code.
  Types: `AbsForms :: [erl_parse:abstract_form()], AbsForms2 :: [erl_parse:abstract_form()], CompileOptions :: [compile:option()]`.
  """.
  -spec module(AbsForms, CompileOptions) -> AbsForms2.
