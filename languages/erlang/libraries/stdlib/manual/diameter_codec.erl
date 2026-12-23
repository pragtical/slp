-doc """
Erlang/OTP diameter module. Call its exports as `diameter_codec:Function(Args)`.
""".
-module(diameter_codec).

  -doc """
  Decode a Diameter message.
  Types: `Mod :: dictionary(), Bin :: binary(), Pkt :: packet()`.
  """.
  -spec decode(Mod, Bin) -> Pkt.

  -doc """
  Encode a Diameter message.
  Types: `Mod :: dictionary(), Msg :: message() | packet(), Pkt :: packet()`.
  """.
  -spec encode(Mod, Msg) -> Pkt.
