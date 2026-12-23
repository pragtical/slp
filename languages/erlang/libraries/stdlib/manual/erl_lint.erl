-doc """
Erlang/OTP stdlib module. Call its exports as `erl_lint:Function(Args)`.
""".
-module(erl_lint).

  -doc """
  Takes an ErrorDescriptor and returns a string that describes the error or warning. This function is usually called implicitly when processing an ErrorInfo structure (see section Error Information).
  Types: `ErrorDescriptor :: error_description()`.
  """.
  -spec format_error(ErrorDescriptor) -> io_lib:chars().

  -doc """
  Tests if Expr is a legal guard test. Expr is an Erlang term representing the abstract form for the expression. erl_parse:parse_exprs(Tokens) can be used to generate a list of Expr.
  Types: `Expr :: erl_parse:abstract_expr()`.
  """.
  -spec is_guard_test(Expr) -> boolean().

  -doc """
  Equivalent to module/3.
  Types: `AbsForms :: [erl_parse:abstract_form() | erl_parse:form_info()], Warnings :: [{SourceFile, [ErrorInfo]}], Errors :: [{SourceFile, [ErrorInfo]}], SourceFile :: file:filename(), ErrorInfo :: error_info()`.
  """.
  -spec module(AbsForms) -> {ok, Warnings} | {error, Errors, Warnings}.

  -doc """
  Equivalent to module/3.
  Types: `AbsForms :: [erl_parse:abstract_form() | erl_parse:form_info()], FileName :: atom() | string(), Warnings :: [{SourceFile, [ErrorInfo]}], Errors :: [{SourceFile, [ErrorInfo]}], SourceFile :: file:filename(), ErrorInfo :: error_info()`.
  """.
  -spec module(AbsForms, FileName) -> {ok, Warnings} | {error, Errors, Warnings}.

  -doc """
  Checks all the forms in a module for errors. It returns:
  Types: `AbsForms :: [erl_parse:abstract_form() | erl_parse:form_info()], FileName :: atom() | string(), CompileOptions :: [compile:option()], Warnings :: [{SourceFile, [ErrorInfo]}], Errors :: [{SourceFile, [ErrorInfo]}], SourceFile :: file:filename(), ErrorInfo :: error_info()`.
  """.
  -spec module(AbsForms, FileName, CompileOptions) -> {ok, Warnings} | {error, Errors, Warnings}.
