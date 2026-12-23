-doc """
Erlang/OTP megaco module. Call its exports as `megaco_codec_transform:Function(Args)`.
""".
-module(megaco_codec_transform).

  -doc """
  Equivalent to export_messages/1.
  Types: `MessagePackage :: atom(), Reason :: term()`.
  """.
  -spec export_messages(MessagePackage) -> ok | {error, Reason}.
