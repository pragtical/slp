-doc """
Erlang/OTP stdlib module. Call its exports as `erl_error:Function(Args)`.
""".
-module(erl_error).

  -doc """
  Equivalent to format_exception/4.
  Types: `Class :: error | exit | throw, Reason :: term(), StackTrace :: erlang:stacktrace()`.
  """.
  -spec format_exception(Class, Reason, StackTrace) -> unicode:chardata().

  -doc """
  Format the error reason and stack back-trace caught using try ... catch in the same style as the shell formats them.
  Types: `Class :: error | exit | throw, Reason :: term(), StackTrace :: erlang:stacktrace(), Options :: format_options()`.
  """.
  -spec format_exception(Class, Reason, StackTrace, Options) -> unicode:chardata().
