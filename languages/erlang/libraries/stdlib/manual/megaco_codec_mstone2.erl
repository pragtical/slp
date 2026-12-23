-doc """
Erlang/OTP megaco module. Call its exports as `megaco_codec_mstone2:Function(Args)`.
""".
-module(megaco_codec_mstone2).

  -doc """
  Equivalent to start/1.
  Types: `RunTime :: pos_integer(); (MessagePackage) -> ok when MessagePackage :: atom()`.
  """.
  -spec start(RunTime) -> ok.
