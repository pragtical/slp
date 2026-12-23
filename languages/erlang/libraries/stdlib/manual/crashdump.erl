-doc """
Erlang/OTP tools module. Call its exports as `crashdump:Function(Args)`.
""".
-module(crashdump).

  -doc """
  Decrypts the Erlang crash dump at EncryptedFile using PrivateKey.
  Types: `EncryptedFile :: file:name(), PrivateKey :: public_key:private_key(), Reason :: dynamic()`.
  """.
  -spec decrypt(EncryptedFile, PrivateKey) -> {ok, erlang:iovec()} | {error, Reason}.

  -doc """
  Decrypts the Erlang crash dump at EncryptedFile using PrivateKey, writing the result to DecryptedFile.
  Types: `EncryptedFile :: file:name(), PrivateKey :: public_key:private_key(), DecryptedFile :: file:name(), Reason :: dynamic()`.
  """.
  -spec decrypt(EncryptedFile, PrivateKey, DecryptedFile) -> ok | {error, Reason}.

  -doc """
  This is a convenience wrapper around crashdump:decrypt/2 that handles key extraction from a given PEM file.
  Types: `EncryptedFile :: file:name(), KeyFile :: file:name(), Reason :: dynamic()`.
  """.
  -spec pem_decrypt(EncryptedFile, KeyFile) -> {ok, erlang:iovec()} | {error, Reason}.

  -doc """
  This is a convenience wrapper around crashdump:decrypt/3 that handles key extraction from a given PEM file.
  Types: `EncryptedFile :: file:name(), KeyFile :: file:name(), DecryptedFile :: file:name(), Reason :: dynamic()`.
  """.
  -spec pem_decrypt(EncryptedFile, KeyFile, DecryptedFile) -> ok | {error, Reason}.
