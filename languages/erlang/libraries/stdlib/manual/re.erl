-doc """
Erlang/OTP stdlib module. Call its exports as `re:Function(Args)`.
""".
-module(re).

  -doc """
  The same as compile(Regexp,[])
  Types: `Regexp :: iodata(), ErrSpec :: {ErrString :: string(), Position :: non_neg_integer()}`.
  """.
  -spec compile(Regexp) -> {ok, mp()} | {error, ErrSpec}.

  -doc """
  Compiles a regular expression, with the syntax described below, into an internal format to be used later as a parameter to run/2 and run/3.
  Types: `Regexp :: iodata() | unicode:charlist(), Options :: [Option], Option :: compile_option() | export, ErrSpec :: {ErrString :: string(), Position :: non_neg_integer()}`.
  """.
  -spec compile(Regexp, Options) -> {ok, mp() | exported()} | {error, ErrSpec}.

  -doc """
  Imports a regular expression compiled with option export. The importing is cheap if the importing node is compatible enough to the exporting node. If incompatible, as a fallback the import/1 function will re-compile the regular expression from its string format, which is included in exported().
  """.
  -spec import(Exported :: exported()) -> mp().

  -doc """
  Takes a compiled regular expression and an item, and returns the relevant data from the regular expression.
  Types: `MP :: mp(), Item :: namelist`.
  """.
  -spec inspect(MP, Item) -> {namelist, [binary()]}.

  -doc """
  Equivalent to replace(Subject, RE, Replacement, []).
  Types: `Subject :: iodata() | unicode:charlist(), RE :: mp() | iodata(), Replacement :: iodata() | unicode:charlist() | replace_fun()`.
  """.
  -spec replace(Subject, RE, Replacement) -> iodata() | unicode:charlist().

  -doc """
  Replaces the matched part of the Subject string with Replacement.
  Types: `Subject :: iodata() | unicode:charlist(), RE :: mp() | iodata() | unicode:charlist(), Replacement :: iodata() | unicode:charlist() | replace_fun(), Options :: [Option], Option :: anchored | global | notbol | noteol | notempty | notempty_atstart | {offset, non_neg_integer()} | {match_limit, non_neg_integer()} | {match_limit_recursion, non_neg_integer()} | {return, ReturnType} | CompileOpt, ReturnType :: iodata | list | binary, CompileOpt :: compile_option()`.
  """.
  -spec replace(Subject, RE, Replacement, Options) -> iodata() | unicode:charlist().

  -doc """
  Equivalent to run(Subject, RE, []).
  Types: `Subject :: iodata() | unicode:charlist(), RE :: mp() | iodata(), Captured :: [CaptureData], CaptureData :: {integer(), integer()}`.
  """.
  -spec run(Subject, RE) -> {match, Captured} | nomatch.

  -doc """
  Executes a regular expression matching, and returns match/{match, Captured} or nomatch.
  Types: `Subject :: iodata() | unicode:charlist(), RE :: mp() | iodata() | unicode:charlist(), Options :: options(), Captured :: [CaptureData] | [[CaptureData]], CaptureData :: {integer(), integer()} | ListConversionData | binary(), ListConversionData :: string() | {error, string(), binary()} | {incomplete, string(), binary()}, ErrType :: match_limit | match_limit_recursion | {compile, CompileErr}, CompileErr :: {ErrString :: string(), Position :: non_neg_integer()}`.
  """.
  -spec run(Subject, RE, Options) -> {match, Captured} | match | nomatch | {error, ErrType}.

  -doc """
  Equivalent to split(Subject, RE, []).
  Types: `Subject :: iodata() | unicode:charlist(), RE :: mp() | iodata(), SplitList :: [iodata() | unicode:charlist()]`.
  """.
  -spec split(Subject, RE) -> SplitList.

  -doc """
  Splits the input into parts by finding tokens according to the regular expression supplied.
  Types: `Subject :: iodata() | unicode:charlist(), RE :: mp() | iodata() | unicode:charlist(), Options :: [Option], Option :: anchored | notbol | noteol | notempty | notempty_atstart | {offset, non_neg_integer()} | {match_limit, non_neg_integer()} | {match_limit_recursion, non_neg_integer()} | {return, ReturnType} | {parts, NumParts} | group | trim | CompileOpt, NumParts :: non_neg_integer() | infinity, ReturnType :: iodata | list | binary, CompileOpt :: compile_option(), SplitList :: [RetData] | [GroupedRetData], GroupedRetData :: [RetData], RetData :: iodata() | unicode:charlist() | binary() | list()`.
  """.
  -spec split(Subject, RE, Options) -> SplitList.

  -doc """
  The return of this function is a string with the PCRE version of the system that was used in the Erlang/OTP compilation.
  """.
  -spec version() -> binary().
