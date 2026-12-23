-doc """
Erlang/OTP ssh module. Call its exports as `ssh_agent:Function(Args)`.
""".
-module(ssh_agent).

  -doc """
  Equivalent to add_host_key/4.
  Types: `Options :: ssh_client_key_api:client_key_cb_options(call_ssh_file_option())`.
  """.
  -spec add_host_key(string(), public_key:public_key(), Options) -> ok | {error, Error :: term()}.

  -doc """
  This callback is delegated to the ssh_file module.
  Types: `Host :: inet:ip_address() | inet:hostname() | [inet:ip_address() | inet:hostname()], Options :: ssh_client_key_api:client_key_cb_options(call_ssh_file_option()), Result :: ok | {error, Error :: term()}`.
  """.
  -spec add_host_key(Host, inet:port_number(), public_key:public_key(), Options) -> Result.

  -doc """
  Equivalent to is_host_key/5.
  Types: `Options :: ssh_client_key_api:client_key_cb_options(call_ssh_file_option())`.
  """.
  -spec is_host_key(Key :: public_key:public_key(), Host :: string(), Algorithm :: ssh:pubkey_alg(), Options) -> boolean().

  -doc """
  This callback is delegated to the ssh_file module.
  Types: `Host :: inet:ip_address() | inet:hostname() | [inet:ip_address() | inet:hostname()], Options :: ssh_client_key_api:client_key_cb_options(call_ssh_file_option())`.
  """.
  -spec is_host_key(public_key:public_key(), Host, inet:port_number(), ssh:pubkey_alg(), Options) -> boolean().

  -doc """
  Types and description
  Types: `Result :: {ok, public_key:private_key()} | {ok, {ssh2_pubkey, PubKeyBlob :: binary()}} | {error, string()}, Options :: ssh_client_key_api:client_key_cb_options(socket_path_option() | timeout_option())`.
  """.
  -spec user_key(Algorithm :: ssh:pubkey_alg(), Options) -> Result.
