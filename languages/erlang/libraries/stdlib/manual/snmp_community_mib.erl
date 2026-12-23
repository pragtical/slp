-doc """
Erlang/OTP snmp module. Call its exports as `snmp_community_mib:Function(Args)`.
""".
-module(snmp_community_mib).

  -doc """
  Equivalent to add_community/6.
  Types: `Idx :: index(), CommName :: name(), SecName :: security_name(), CtxName :: context_name(), TransportTag :: transport_tag(), Key :: term(), Reason :: term()`.
  """.
  -spec add_community(Idx, CommName, SecName, CtxName, TransportTag) -> {ok, Key} | {error, Reason}.

  -doc """
  Adds a community to the agent config. Equivalent to one line in the community.conf file.
  Types: `Idx :: index(), CommName :: name(), SecName :: security_name(), EngineId :: snmp_framework_mib:engine_id(), CtxName :: context_name(), TransportTag :: transport_tag(), Key :: term(), Reason :: term()`.
  """.
  -spec add_community(Idx, CommName, SecName, EngineId, CtxName, TransportTag) -> {ok, Key} | {error, Reason}.

  -doc """
  This function is called from the supervisor at system start-up.
  Types: `ConfDir :: string()`.
  """.
  -spec configure(ConfDir) -> snmp:void().

  -doc """
  Delete a community from the agent config.
  Types: `Key :: term(), Reason :: term()`.
  """.
  -spec delete_community(Key) -> ok | {error, Reason}.

  -doc """
  Inserts all data in the configuration files into the database and destroys all old data, including the rows with StorageType nonVolatile. The rows created from the configuration file will have StorageType nonVolatile.
  Types: `ConfDir :: string()`.
  """.
  -spec reconfigure(ConfDir) -> snmp:void().
