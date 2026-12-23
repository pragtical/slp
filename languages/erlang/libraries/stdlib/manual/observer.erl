-doc """
Erlang/OTP observer module. Call its exports as `observer:Function(Args)`.
""".
-module(observer).

  -doc """
  Starts the Observer GUI. To stop the tool, close the window or call stop/0.
  """.
  -spec start() -> ok | {error, term()}.

  -doc """
  Starts the Observer GUI and tries to connect it to Node.
  """.
  -spec start(Node :: node() | [node()]) -> ok | {error, term()}.

  -doc """
  Starts the Observer GUI and only return when it is either stopped or the window is closed
  """.
  -spec start_and_wait() -> ok.

  -doc """
  Starts the Observer GUI and only return when it is either stopped or the window is closed, connects it directly to Node like start/1.
  """.
  -spec start_and_wait(Node :: node() | [node()]) -> ok.

  -doc """
  Stops the Observer GUI.
  """.
  -spec stop() -> ok.
