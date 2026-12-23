-doc """
Erlang/OTP snmp module. Call its exports as `snmp_user_based_sm_mib:Function(Args)`.
""".
-module(snmp_user_based_sm_mib).

  -doc """
  Adds a USM security data (user) to the agent config. Equivalent to one line in the usm.conf file.
  Types: `EngineID :: snmp_framework_mib:engine_id(), Name :: name(), SecName :: snmp_framework_mib:admin_string(), Clone :: clone_from(), AuthP :: auth_protocol(), AuthKeyC :: key_change(), OwnAuthKeyC :: key_change(), PrivP :: priv_protocol(), PrivKeyC :: key_change(), OwnPrivKeyC :: key_change(), Public :: public(), AuthKey :: auth_key(), PrivKey :: priv_key(), Key :: term(), Reason :: term()`.
  """.
  -spec add_user(EngineID, Name, SecName, Clone, AuthP, AuthKeyC, OwnAuthKeyC, PrivP, PrivKeyC, OwnPrivKeyC, Public, AuthKey, PrivKey) -> {ok, Key} | {error, Reason}.

  -doc """
  This function is called from the supervisor at system start-up.
  Types: `ConfDir :: string()`.
  """.
  -spec configure(ConfDir) -> snmp:void().

  -doc """
  Delete a USM security data (user) from the agent config.
  Types: `Key :: term(), Reason :: term()`.
  """.
  -spec delete_user(Key) -> ok | {error, Reason}.

  -doc """
  Inserts all data in the configuration files into the database and destroys all old data, including the rows with StorageType nonVolatile. The rows created from the configuration file will have StorageType nonVolatile.
  Types: `ConfDir :: string()`.
  """.
  -spec reconfigure(ConfDir) -> snmp:void().
