-doc """
Erlang/OTP stdlib module. Call its exports as `ms_transform:Function(Args)`.
""".
-module(ms_transform).

  -doc """
  Takes an error code returned by one of the other functions in the module and creates a textual description of the error.
  Types: `Error :: Code | {Code, _} | {Code, _, _} | {Code, _, _, _}, Code :: non_neg_integer(), Chars :: io_lib:chars()`.
  """.
  -spec format_error(Error) -> Chars.

  -doc """
  Implements the transformation at compile time. This function is called by the compiler to do the source code transformation if and when header file ms_transform.hrl is included in the source code.
  Types: `Forms :: [erl_parse:abstract_form() | erl_parse:form_info()], Forms2 :: [erl_parse:abstract_form() | erl_parse:form_info()], Options :: term(), Errors :: {error, ErrInfo :: [tuple()], WarnInfo :: []}, Warnings :: {warning, Forms2, WarnInfo :: [tuple()]}`.
  """.
  -spec parse_transform(Forms, Options) -> Forms2 | Errors | Warnings.

  -doc """
  Implements the transformation when the fun2ms/1 functions are called from the shell. In this case, the abstract form is for one single fun (parsed by the Erlang shell). All imported variables are to be in the key-value list passed as BoundEnvironment. The result is a term, normalized, that is, not in abstract format.
  Types: `Dialect :: ets | dbg, Clauses :: [erl_parse:abstract_clause()], BoundEnvironment :: erl_eval:binding_struct()`.
  """.
  -spec transform_from_shell(Dialect, Clauses, BoundEnvironment) -> term().
