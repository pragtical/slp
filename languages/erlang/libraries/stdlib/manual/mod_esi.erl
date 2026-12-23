-doc """
Erlang/OTP inets module. Call its exports as `mod_esi:Function(Args)`.
""".
-module(mod_esi).

  -doc """
  Sends data from an ESI script back to the client.
  Types: `SessionID :: session_id(), Data :: iolist(), Reason :: bad_sessionID`.
  """.
  -spec deliver(SessionID, Data) -> ok | {error, Reason}.
