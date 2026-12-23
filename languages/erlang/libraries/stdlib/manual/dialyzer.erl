-doc """
Erlang/OTP dialyzer module. Call its exports as `dialyzer:Function(Args)`.
""".
-module(dialyzer).

  -doc """
  Get a string from warnings as returned by run/1.
  Types: `Warnings :: dial_warning()`.
  """.
  -spec format_warning(Warnings) -> string().

  -doc """
  Get a string from warnings as returned by run/1.
  Types: `Warnings :: dial_warning(), Options :: filename_opt() | [format_option()]`.
  """.
  -spec format_warning(Warnings, Options) -> string().

  -doc """
  Returns information about the specified PLT.
  Types: `Plt :: file:filename(), ClassicResult :: [{files, [file:filename()]}], IncrementalResult :: {incremental, [{modules, [module()]}]}, Reason :: not_valid | no_such_file | read_error`.
  """.
  -spec plt_info(Plt) -> {ok, ClassicResult | IncrementalResult} | {error, Reason}.

  -doc """
  Run Dialyzer and return warnings.
  Types: `Options :: [dial_option()], Warnings :: [dial_warning()]`.
  """.
  -spec run(Options) -> Warnings.
