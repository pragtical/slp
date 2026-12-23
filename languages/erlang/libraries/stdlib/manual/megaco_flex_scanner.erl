-doc """
Erlang/OTP megaco module. Call its exports as `megaco_flex_scanner:Function(Args)`.
""".
-module(megaco_flex_scanner).

  -doc """
  Is the flex scanner reentrant or not.
  """.
  -spec is_reentrant_enabled() -> boolean().

  -doc """
  Checks if a port is a flex scanner port or not (useful when if a port exits).
  Types: `Port :: port(), PortOrPorts :: megaco_ports()`.
  """.
  -spec is_scanner_port(Port, PortOrPorts) -> boolean().

  -doc """
  Scans a megaco message and generates a token list to be passed on the parser.
  Types: `Binary :: binary(), PortOrPorts :: megaco_ports(), Tokens :: list(), Version :: megaco_encoder:protocol_version(), LatestLine :: non_neg_integer(), Reason :: term()`.
  """.
  -spec scan(Binary, PortOrPorts) -> {ok, Tokens, Version, LatestLine} | {error, Reason, LatestLine}.

  -doc """
  This function is used to start the flex scanner. It locates the library and loads the linked in driver.
  Types: `PortOrPorts :: megaco_ports(), Reason :: term()`.
  """.
  -spec start() -> {ok, PortOrPorts} | {error, Reason}.

  -doc """
  This function is used to stop the flex scanner. It also unloads the driver.
  Types: `PortOrPorts :: megaco_ports()`.
  """.
  -spec stop(PortOrPorts) -> stopped.
