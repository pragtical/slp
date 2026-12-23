-doc """
Erlang/OTP kernel module. Call its exports as `error_handler:Function(Args)`.
""".
-module(error_handler).

  -doc """
  Raises an undef exception with a stacktrace, indicating that Module:Function/N is undefined.
  Types: `Module :: atom(), Function :: atom(), Args :: list()`.
  """.
  -spec raise_undef_exception(Module, Function, Args) -> no_return().

  -doc """
  This function is called by the runtime system if a call is made to Module:Function(Arg1,.., ArgN) and Module:Function/N is undefined. Notice that this function is evaluated inside the process making the original call.
  Types: `Module :: atom(), Function :: atom(), Args :: list()`.
  """.
  -spec undefined_function(Module, Function, Args) -> any().

  -doc """
  This function is evaluated if a call is made to Fun(Arg1,.., ArgN) when the module defining the fun is not loaded. The function is evaluated inside the process making the original call.
  Types: `Module :: atom(), Fun :: fun(), Args :: list()`.
  """.
  -spec undefined_lambda(Module, Fun, Args) -> term().
