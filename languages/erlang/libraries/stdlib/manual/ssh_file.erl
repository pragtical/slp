-doc """
Erlang/OTP ssh module. Call its exports as `ssh_file:Function(Args)`.
""".
-module(ssh_file).

  -doc """
  Implements ssh_client_key_api:add_host_key/4.
  Types: `Host :: inet:ip_address() | inet:hostname() | [inet:ip_address() | inet:hostname()], Port :: inet:port_number(), Key :: public_key:public_key(), Options :: ssh_client_key_api:client_key_cb_options(none()), Result :: ok | {error, term()}`.
  """.
  -spec add_host_key(Host, Port, Key, Options) -> Result.

  -doc """
  Decodes an SSH file-binary.
  Types: `SshBin :: binary(), Type :: ssh2_pubkey | public_key | openssh_key | rfc4716_key | openssh_key_v1 | known_hosts | auth_keys, Decoded :: Decoded_ssh2_pubkey | Decoded_public | Decoded_openssh | Decoded_rfc4716 | Decoded_openssh_key_v1 | Decoded_known_hosts | Decoded_auth_keys, Decoded_ssh2_pubkey :: public_key:public_key(), Decoded_public :: Decoded_rfc4716 | Decoded_openssh_key_v1 | Decoded_openssh, Decoded_openssh :: [{public_key:public_key(), [{comment, string()}]}], Decoded_rfc4716 :: [{key(), [{headers, Attrs}]}], Decoded_openssh_key_v1 :: experimental_openssh_key_v1_decode(), Decoded_known_hosts :: [{public_key:public_key(), [{comment, string()} | {hostnames, [string()]}]}], Decoded_auth_keys :: [{public_key:public_key(), [{comment, string()} | {options, [string()]}]}], Attrs :: {Key :: string(), Value :: string()}`.
  """.
  -spec decode(SshBin, Type) -> Decoded | {error, term()}.

  -doc """
  Encodes a list of SSH file entries (public keys and attributes) to a binary.
  Types: `Type :: ssh2_pubkey | openssh_key | rfc4716_key | openssh_key_v1 | known_hosts | auth_keys, InData :: InData_ssh2_pubkey | InData_openssh | InData_rfc4716 | InData_openssh_key_v1 | InData_known_hosts | InData_auth_keys, InData_ssh2_pubkey :: public_key:public_key(), InData_openssh :: [{public_key:public_key(), [{comment, string()}]}], InData_rfc4716 :: [{key(), [{headers, Attrs}]}], InData_openssh_key_v1 :: experimental_openssh_key_v1_encode(), InData_known_hosts :: [{public_key:public_key(), [{comment, string()} | {hostnames, [string()]}]}], InData_auth_keys :: [{public_key:public_key(), [{comment, string()} | {options, [string()]}]}], Attrs :: {Key :: string(), Value :: string()}`.
  """.
  -spec encode(InData, Type) -> binary() | {error, term()}.

  -doc """
  Fetches the public key from a private key.
  Types: `PrivKey :: public_key:private_key(), PubKey :: public_key:public_key()`.
  """.
  -spec extract_public_key(PrivKey) -> PubKey.

  -doc """
  Implements ssh_server_key_api:host_key/2.
  Types: `Algorithm :: ssh:pubkey_alg(), Result :: {ok, public_key:private_key()} | {error, term()}, Options :: ssh_server_key_api:daemon_key_cb_options(none())`.
  """.
  -spec host_key(Algorithm, Options) -> Result.

  -doc """
  Implements ssh_server_key_api:is_auth_key/3.
  Types: `Key :: public_key:public_key(), User :: string(), Options :: ssh_server_key_api:daemon_key_cb_options(optimize_key_lookup())`.
  """.
  -spec is_auth_key(Key, User, Options) -> boolean().

  -doc """
  Implements ssh_client_key_api:is_host_key/5.
  Types: `Key :: public_key:public_key(), Host :: inet:ip_address() | inet:hostname() | [inet:ip_address() | inet:hostname()], Port :: inet:port_number(), Algorithm :: ssh:pubkey_alg(), Options :: ssh_client_key_api:client_key_cb_options(optimize_key_lookup()), Result :: boolean() | {error, term()}`.
  """.
  -spec is_host_key(Key, Host, Port, Algorithm, Options) -> Result.

  -doc """
  Implements ssh_client_key_api:user_key/2.
  Types: `Algorithm :: ssh:pubkey_alg(), Result :: {ok, public_key:private_key()} | {error, string()}, Options :: ssh_client_key_api:client_key_cb_options(none())`.
  """.
  -spec user_key(Algorithm, Options) -> Result.
