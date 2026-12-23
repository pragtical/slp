-doc """
Erlang/OTP runtime_tools module. Call its exports as `dyntrace:Function(Args)`.
""".
-module(dyntrace).

  -doc """
  This function uses the NIF library to determine if dynamic tracing is available.
  """.
  -spec available() -> true | false.

  -doc """
  This function returns the user tag set in the current process. If no tag is set or dynamic tracing is not available, it returns undefined.
  """.
  -spec get_tag() -> binary() | undefined.

  -doc """
  Calling this function triggers the "user" trace probe user_trace_i4s4 in the dyntrace NIF module, sending a trace message containing only the user tag and zeroes/empty strings in all other fields.
  """.
  -spec p() -> true | false | error | badarg.

  -doc """
  Calling this function will trigger the "user" trace probe user_trace_i4s4 in the dyntrace NIF module, sending a trace message containing the user tag and the integer or string parameter in the first integer/string field.
  """.
  -spec p(probe_arg()) -> true | false | error | badarg.

  -doc """
  Calling this function will trigger the "user" trace probe user_trace_i4s4 in the dyntrace NIF module, sending a trace message containing the user tag and the integer() or string() parameters as the first fields of their respective type.
  """.
  -spec p(probe_arg(), probe_arg()) -> true | false | error | badarg.

  -doc """
  Calling this function will trigger the "user" trace probe user_trace_i4s4 in the dyntrace NIF module, sending a trace message containing the user tag and the integer() or string() parameters as the first fields of their respective type.
  """.
  -spec p(probe_arg(), probe_arg(), probe_arg()) -> true | false | error | badarg.

  -doc """
  Calling this function will trigger the "user" trace probe user_trace_i4s4 in the dyntrace NIF module, sending a trace message containing the user tag and the integer() or string() parameters as the first fields of their respective type.
  """.
  -spec p(probe_arg(), probe_arg(), probe_arg(), probe_arg()) -> true | false | error | badarg.

  -doc """
  Calling this function will trigger the "user" trace probe user_trace_i4s4 in the dyntrace NIF module, sending a trace message containing the user tag and the integer() or string() parameters as the first fields of their respective type.
  """.
  -spec p(probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg()) -> true | false | error | badarg.

  -doc """
  Calling this function will trigger the "user" trace probe user_trace_i4s4 in the dyntrace NIF module, sending a trace message containing the user tag and the integer() or string() parameters as the first fields of their respective type.
  """.
  -spec p(probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg()) -> true | false | error | badarg.

  -doc """
  Calling this function will trigger the "user" trace probe user_trace_i4s4 in the dyntrace NIF module, sending a trace message containing the user tag and the integer() or string() parameters as the first fields of their respective type.
  """.
  -spec p(probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg()) -> true | false | error | badarg.

  -doc """
  Calling this function will trigger the "user" trace probe user_trace_i4s4 in the dyntrace NIF module, sending a trace message containing all the integer() and string() parameters provided, as well as any user tag set in the current process.
  """.
  -spec p(probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg(), probe_arg()) -> true | false | error | badarg.

  -doc """
  This function sets the user tag of the current process.
  """.
  -spec put_tag(undefined | iodata()) -> binary() | undefined.

  -doc """
  Restores the previous state of user tags and their spreading as it was before a call to spread_tag/1.
  """.
  -spec restore_tag(true | {non_neg_integer(), binary() | []}) -> true.

  -doc """
  This function controls if user tags are to be spread to other processes with the next message.
  """.
  -spec spread_tag(boolean()) -> true | {non_neg_integer(), binary() | []}.
