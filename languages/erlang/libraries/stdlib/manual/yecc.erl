-doc """
Erlang/OTP parsetools module. Call its exports as `yecc:Function(Args)`.
""".
-module(yecc).

  -doc """
  Equivalent to file(GrammarFile, [report_errors, report_warnings]).
  Types: `GrammarFile :: file:filename()`.
  """.
  -spec file(GrammarFile) -> yecc_ret().

  -doc """
  Generates an Erlang file with the parser for the language described by GrammarFile.
  Types: `GrammarFile :: file:filename(), Options :: Option | [Option], Option :: option()`.
  """.
  -spec file(GrammarFile, Options) -> yecc_ret().

  -doc """
  Returns a descriptive string in English of an error reason ErrorDescriptor returned by yecc:file/1,2.
  Types: `ErrorDescriptor :: term()`.
  """.
  -spec format_error(ErrorDescriptor) -> io_lib:chars().
