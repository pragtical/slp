-doc """
Erlang/OTP stdlib module. Call its exports as `erl_internal:Function(Args)`.
""".
-module(erl_internal).

  -doc """
  Adds to Forms the code for the standard pre-defined functions (such as module_info/0) that are to be included in every module.
  Types: `Forms :: [erl_parse:abstract_form() | erl_parse:form_info()], UpdatedForms :: [erl_parse:abstract_form() | erl_parse:form_info()]`.
  """.
  -spec add_predefined_functions(Forms) -> UpdatedForms.

  -doc """
  Returns true if OpName/Arity is an arithmetic operator, otherwise false.
  Types: `OpName :: atom(), Arity :: arity()`.
  """.
  -spec arith_op(OpName, Arity) -> boolean().

  -doc """
  Returns true if Name/Arity is an Erlang BIF that is automatically recognized by the compiler, otherwise false.
  Types: `Name :: atom(), Arity :: arity()`.
  """.
  -spec bif(Name, Arity) -> boolean().

  -doc """
  Returns true if OpName/Arity is a Boolean operator, otherwise false.
  Types: `OpName :: atom(), Arity :: arity()`.
  """.
  -spec bool_op(OpName, Arity) -> boolean().

  -doc """
  Returns true if OpName/Arity is a comparison operator, otherwise false.
  Types: `OpName :: atom(), Arity :: arity()`.
  """.
  -spec comp_op(OpName, Arity) -> boolean().

  -doc """
  Returns true if Name/Arity is an Erlang BIF that is allowed in guards, otherwise false.
  Types: `Name :: atom(), Arity :: arity()`.
  """.
  -spec guard_bif(Name, Arity) -> boolean().

  -doc """
  Returns true if OpName/Arity is a list operator, otherwise false.
  Types: `OpName :: atom(), Arity :: arity()`.
  """.
  -spec list_op(OpName, Arity) -> boolean().

  -doc """
  Returns the Type of operator that OpName/Arity belongs to, or generates a function_clause error if it is not an operator.
  Types: `OpName :: atom(), Arity :: arity(), Type :: arith | bool | comp | list | send`.
  """.
  -spec op_type(OpName, Arity) -> Type.

  -doc """
  Returns true if OpName/Arity is a send operator, otherwise false.
  Types: `OpName :: atom(), Arity :: arity()`.
  """.
  -spec send_op(OpName, Arity) -> boolean().

  -doc """
  Returns true if Name/Arity is a valid Erlang type test, otherwise false.
  Types: `Name :: atom(), Arity :: arity()`.
  """.
  -spec type_test(Name, Arity) -> boolean().
