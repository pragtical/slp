-doc """
Erlang/OTP stdlib module. Call its exports as `erl_id_trans:Function(Args)`.
""".
-module(erl_id_trans).

  -doc """
  Performs an identity transformation on Erlang forms, as an example.
  Types: `Forms :: [erl_parse:abstract_form() | erl_parse:form_info()], NewForms :: Forms, Options :: [compile:option()]`.
  """.
  -spec parse_transform(Forms, Options) -> NewForms.

  -doc """
  Returns information about the parse transform itself.
  """.
  -spec parse_transform_info() -> #{error_location => column | line}.
