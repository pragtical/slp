-doc """
Erlang/OTP et module. Call its exports as `et:Function(Args)`.
""".
-module(et).

  -doc """
  Equivalent to phone_home/5.
  Types: `DetailLevel :: level(), FromTo :: actor(), Label :: atom() | string() | term(), Contents :: [{Key :: term(), Value :: term()}] | term()`.
  """.
  -spec phone_home(DetailLevel, FromTo, Label, Contents) -> hopefully_traced.

  -doc """
  These functions sends a signal to the outer space and the caller hopes that someone is listening. In other words, they invoke et:trace_me/4 and et:trace_me/5 respectively.
  Types: `DetailLevel :: level(), From :: actor(), To :: actor(), Label :: atom() | string() | term(), Contents :: [{Key :: term(), Value :: term()}] | term()`.
  """.
  -spec phone_home(DetailLevel, From, To, Label, Contents) -> hopefully_traced.

  -doc """
  Equivalent to report_event/5.
  Types: `DetailLevel :: level(), FromTo :: actor(), Label :: atom() | string() | term(), Contents :: [{Key :: term(), Value :: term()}] | term()`.
  """.
  -spec report_event(DetailLevel, FromTo, Label, Contents) -> hopefully_traced.

  -doc """
  Deprecated functions which for the time being are kept for backwards compatibility. Invokes et:trace_me/4 and et:trace_me/5 respectively.
  Types: `DetailLevel :: level(), From :: actor(), To :: actor(), Label :: atom() | string() | term(), Contents :: [{Key :: term(), Value :: term()}] | term()`.
  """.
  -spec report_event(DetailLevel, From, To, Label, Contents) -> hopefully_traced.

  -doc """
  Invokes et:trace_me/5 with both From and To set to FromTo.
  Types: `DetailLevel :: level(), FromTo :: actor(), Label :: atom() | string() | term(), Contents :: [{Key :: term(), Value :: term()}] | term()`.
  """.
  -spec trace_me(DetailLevel, FromTo, Label, Contents) -> hopefully_traced.

  -doc """
  A function that is intended to be traced.
  Types: `DetailLevel :: level(), From :: actor(), To :: actor(), Label :: atom() | string() | term(), Contents :: [{Key :: term(), Value :: term()}] | term()`.
  """.
  -spec trace_me(DetailLevel, From, To, Label, Contents) -> hopefully_traced.
