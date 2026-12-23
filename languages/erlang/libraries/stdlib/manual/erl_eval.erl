-doc """
Erlang/OTP stdlib module. Call its exports as `erl_eval:Function(Args)`.
""".
-module(erl_eval).

  -doc """
  Adds binding Name=Value to BindingStruct. Returns an updated binding structure.
  Types: `Name :: name(), Value :: value(), BindingStruct :: binding_struct()`.
  """.
  -spec add_binding(Name, Value, BindingStruct) -> binding_struct().

  -doc """
  Returns the binding of Name in BindingStruct.
  Types: `Name :: name(), BindingStruct :: binding_struct()`.
  """.
  -spec binding(Name, BindingStruct) -> {value, value()} | unbound.

  -doc """
  Returns the list of bindings contained in the binding structure.
  """.
  -spec bindings(BindingStruct :: binding_struct()) -> bindings().

  -doc """
  Removes the binding of Name in BindingStruct. Returns an updated binding structure.
  Types: `Name :: name(), BindingStruct :: binding_struct()`.
  """.
  -spec del_binding(Name, BindingStruct) -> binding_struct().

  -doc """
  Equivalent to expr(Expression, Bindings, none).
  Types: `Expression :: expression(), Bindings :: binding_struct(), Value :: value(), NewBindings :: binding_struct()`.
  """.
  -spec expr(Expression, Bindings) -> {value, Value, NewBindings}.

  -doc """
  Equivalent to expr(Expression, Bindings, LocalFunctionHandler, none).
  Types: `Expression :: expression(), Bindings :: binding_struct(), LocalFunctionHandler :: local_function_handler(), Value :: value(), NewBindings :: binding_struct()`.
  """.
  -spec expr(Expression, Bindings, LocalFunctionHandler) -> {value, Value, NewBindings}.

  -doc """
  Equivalent to expr(Expression, Bindings, LocalFunctionHandler, NonLocalFunctionHandler, none).
  Types: `Expression :: expression(), Bindings :: binding_struct(), LocalFunctionHandler :: local_function_handler(), NonLocalFunctionHandler :: non_local_function_handler(), Value :: value(), NewBindings :: binding_struct()`.
  """.
  -spec expr(Expression, Bindings, LocalFunctionHandler, NonLocalFunctionHandler) -> {value, Value, NewBindings}.

  -doc """
  Evaluates Expression with the set of bindings Bindings. Expression is an expression in abstract syntax.
  Types: `Expression :: expression(), Bindings :: binding_struct(), LocalFunctionHandler :: local_function_handler(), NonLocalFunctionHandler :: non_local_function_handler(), ReturnFormat :: none | value, Value :: value(), NewBindings :: binding_struct()`.
  """.
  -spec expr(Expression, Bindings, LocalFunctionHandler, NonLocalFunctionHandler, ReturnFormat) -> {value, Value, NewBindings} | Value.

  -doc """
  Equivalent to expr_list(ExpressionList, Bindings, none).
  Types: `ExpressionList :: expression_list(), Bindings :: binding_struct(), ValueList :: [value()], NewBindings :: binding_struct()`.
  """.
  -spec expr_list(ExpressionList, Bindings) -> {ValueList, NewBindings}.

  -doc """
  Equivalent to expr_list(ExpressionList, Bindings, LocalFunctionHandler, none).
  Types: `ExpressionList :: expression_list(), Bindings :: binding_struct(), LocalFunctionHandler :: local_function_handler(), ValueList :: [value()], NewBindings :: binding_struct()`.
  """.
  -spec expr_list(ExpressionList, Bindings, LocalFunctionHandler) -> {ValueList, NewBindings}.

  -doc """
  Evaluates a list of expressions in parallel, using the same initial bindings for each expression. Attempts are made to merge the bindings returned from each evaluation.
  Types: `ExpressionList :: expression_list(), Bindings :: binding_struct(), LocalFunctionHandler :: local_function_handler(), NonLocalFunctionHandler :: non_local_function_handler(), ValueList :: [value()], NewBindings :: binding_struct()`.
  """.
  -spec expr_list(ExpressionList, Bindings, LocalFunctionHandler, NonLocalFunctionHandler) -> {ValueList, NewBindings}.

  -doc """
  Equivalent to exprs(Expressions, Bindings, none).
  Types: `Expressions :: expressions(), Bindings :: binding_struct(), Value :: value(), NewBindings :: binding_struct()`.
  """.
  -spec exprs(Expressions, Bindings) -> {value, Value, NewBindings}.

  -doc """
  Equivalent to exprs(Expressions, Bindings, LocalFunctionHandler, none).
  Types: `Expressions :: expressions(), Bindings :: binding_struct(), LocalFunctionHandler :: local_function_handler(), Value :: value(), NewBindings :: binding_struct()`.
  """.
  -spec exprs(Expressions, Bindings, LocalFunctionHandler) -> {value, Value, NewBindings}.

  -doc """
  Evaluates Expressions with the set of bindings Bindings, where Expressions is a sequence of expressions (in abstract syntax) of a type that can be returned by io:parse_erl_exprs/2.
  Types: `Expressions :: expressions(), Bindings :: binding_struct(), LocalFunctionHandler :: local_function_handler(), NonLocalFunctionHandler :: non_local_function_handler(), Value :: value(), NewBindings :: binding_struct()`.
  """.
  -spec exprs(Expressions, Bindings, LocalFunctionHandler, NonLocalFunctionHandler) -> {value, Value, NewBindings}.

  -doc """
  Returns an empty binding structure.
  """.
  -spec new_bindings() -> binding_struct().
