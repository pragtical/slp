-doc """
Erlang/OTP stdlib module. Call its exports as `erl_pp:Function(Args)`.
""".
-module(erl_pp).

  -doc """
  Equivalent to attribute(Attribute, none).
  Types: `Attribute :: erl_parse:abstract_form()`.
  """.
  -spec attribute(Attribute) -> io_lib:chars().

  -doc """
  Same as form/1,2, but only for attribute Attribute.
  Types: `Attribute :: erl_parse:abstract_form(), Options :: options()`.
  """.
  -spec attribute(Attribute, Options) -> io_lib:chars().

  -doc """
  Equivalent to expr(Expression, none).
  Types: `Expression :: erl_parse:abstract_expr()`.
  """.
  -spec expr(Expression) -> io_lib:chars().

  -doc """
  Equivalent to expr(Expression, 0, Options).
  Types: `Expression :: erl_parse:abstract_expr(), Options :: options()`.
  """.
  -spec expr(Expression, Options) -> io_lib:chars().

  -doc """
  Equivalent to expr(Expression, Indent, 0, Options).
  Types: `Expression :: erl_parse:abstract_expr(), Indent :: integer(), Options :: options()`.
  """.
  -spec expr(Expression, Indent, Options) -> io_lib:chars().

  -doc """
  Prints one expression.
  Types: `Expression :: erl_parse:abstract_expr(), Indent :: integer(), Precedence :: non_neg_integer(), Options :: options()`.
  """.
  -spec expr(Expression, Indent, Precedence, Options) -> io_lib:chars().

  -doc """
  Equivalent to exprs(Expressions, none).
  Types: `Expressions :: [erl_parse:abstract_expr()]`.
  """.
  -spec exprs(Expressions) -> io_lib:chars().

  -doc """
  Equivalent to exprs(Expressions, 0, Options).
  Types: `Expressions :: [erl_parse:abstract_expr()], Options :: options()`.
  """.
  -spec exprs(Expressions, Options) -> io_lib:chars().

  -doc """
  Same as form/1,2, but only for the sequence of expressions in Expressions.
  Types: `Expressions :: [erl_parse:abstract_expr()], Indent :: integer(), Options :: options()`.
  """.
  -spec exprs(Expressions, Indent, Options) -> io_lib:chars().

  -doc """
  Equivalent to form(Form, none).
  Types: `Form :: erl_parse:abstract_form() | erl_parse:form_info()`.
  """.
  -spec form(Form) -> io_lib:chars().

  -doc """
  Pretty prints a Form, which is an abstract form of a type that is returned by erl_parse:parse_form/1.
  Types: `Form :: erl_parse:abstract_form() | erl_parse:form_info(), Options :: options()`.
  """.
  -spec form(Form, Options) -> io_lib:chars().

  -doc """
  Equivalent to function(Function, none).
  Types: `Function :: erl_parse:abstract_form()`.
  """.
  -spec function(Function) -> io_lib:chars().

  -doc """
  Same as form/1,2, but only for function Function.
  Types: `Function :: erl_parse:abstract_form(), Options :: options()`.
  """.
  -spec function(Function, Options) -> io_lib:chars().

  -doc """
  Equivalent to guard(Guard, none).
  Types: `Guard :: [erl_parse:abstract_expr()]`.
  """.
  -spec guard(Guard) -> io_lib:chars().

  -doc """
  Same as form/1,2, but only for the guard test Guard.
  Types: `Guard :: [erl_parse:abstract_expr()], Options :: options()`.
  """.
  -spec guard(Guard, Options) -> io_lib:chars().

  -doc """
  The Erlang compiler will, when expanding records to tuples, introduce new variables in the abstract representation. As the expansion is done on the abstract representation, the compiler can safely name the new variables with names that are not syntactically valid in Erlang source code (the name starts with a lowercase letter), thus ensuring the uniqueness of the new names.
  Types: `Function :: erl_parse:abstract_form()`.
  """.
  -spec legalize_vars(Function) -> erl_parse:abstract_form().
