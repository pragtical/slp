-doc """
Erlang/OTP stdlib module. Call its exports as `log_mf_h:Function(Args)`.
""".
-module(log_mf_h).

  -doc """
  Equivalent to init(Dir, MaxBytes, MaxFiles, fun(_) -> true end).
  Types: `Dir :: file:filename(), MaxBytes :: non_neg_integer(), MaxFiles :: 1..255, Args :: args()`.
  """.
  -spec init(Dir, MaxBytes, MaxFiles) -> Args.

  -doc """
  Initiates the event handler. Returns Args, which is to be used in a call to gen_event:add_handler(EventMgr, log_mf_h, Args).
  Types: `Dir :: file:filename(), MaxBytes :: non_neg_integer(), MaxFiles :: 1..255, Pred :: fun((Event :: term()) -> boolean()), Args :: args()`.
  """.
  -spec init(Dir, MaxBytes, MaxFiles, Pred) -> Args.
