-doc """
Erlang/OTP megaco module. Call its exports as `megaco_codec_meas:Function(Args)`.
""".
-module(megaco_codec_meas).

  -doc """
  Equivalent to start/1.
  Types: `MessagePackage :: atom(); (MessagePackage) -> ok when MessagePackage :: atom(); (Factor) -> ok when Factor :: pos_integer()`.
  """.
  -spec start([MessagePackage]) -> ok.
