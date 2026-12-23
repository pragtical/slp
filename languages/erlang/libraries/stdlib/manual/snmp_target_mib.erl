-doc """
Erlang/OTP snmp module. Call its exports as `snmp_target_mib:Function(Args)`.
""".
-module(snmp_target_mib).

  -doc """
  Adds a target address definition to the agent config. Equivalent to one line in the target_addr.conf file.
  Types: `Name :: name(), TDomain :: snmpa_conf:transportDomain(), TAddr :: snmpa_conf:transportAddress(), Timeout :: snmp:time_interval(), Retry :: integer(), TagList :: tag_list(), Params :: params(), EngineId :: snmp_framework_mib:engine_id(), TMask :: tmask(), MMS :: snmp_framework_mib:max_message_size(), Key :: term(), Reason :: term(); (Name, Ip, Port, Timeout, Retry, TagList, Params, EngineId, TMask, MMS) -> {ok, Key} | {error, Reason} when Name :: name(), Ip :: snmpa_conf:transportAddressWithoutPort(), Port :: inet:port_number(), Timeout :: snmp:time_interval(), Retry :: integer(), TagList :: tag_list(), Params :: params(), EngineId :: snmp_framework_mib:engine_id(), TMask :: tmask(), MMS :: snmp_framework_mib:max_message_size(), Key :: term(), Reason :: term()`.
  """.
  -spec add_addr(Name, TDomain, TAddr, Timeout, Retry, TagList, Params, EngineId, TMask, MMS) -> {ok, Key} | {error, Reason}.

  -doc """
  Adds a target parameter definition to the agent config. Equivalent to one line in the target_params.conf file.
  Types: `Name :: name(), MPModel :: snmp_framework_mib:message_processing_model(), SecModel :: snmp_framework_mib:security_model(), SecName :: snmp_framework_mib:admin_string(), SecLevel :: snmp_framework_mib:security_level(), Key :: term(), Reason :: term()`.
  """.
  -spec add_params(Name, MPModel, SecModel, SecName, SecLevel) -> {ok, Key} | {error, Reason}.

  -doc """
  This function is called from the supervisor at system start-up.
  Types: `ConfDir :: string()`.
  """.
  -spec configure(ConfDir) -> snmp:void().

  -doc """
  Delete a target address definition from the agent config.
  Types: `Key :: term(), Reason :: term()`.
  """.
  -spec delete_addr(Key) -> ok | {error, Reason}.

  -doc """
  Delete a target parameter definition from the agent config.
  Types: `Key :: term(), Reason :: term()`.
  """.
  -spec delete_params(Key) -> ok | {error, Reason}.

  -doc """
  Inserts all data in the configuration files into the database and destroys all old data, including the rows with StorageType nonVolatile. The rows created from the configuration file will have StorageType nonVolatile.
  Types: `ConfDir :: string()`.
  """.
  -spec reconfigure(ConfDir) -> snmp:void().

  -doc """
  Changes the engine id for a target in the snmpTargetAddrTable. If notifications are sent as Inform requests to a target, its engine id must be set.
  Types: `TargetAddrName :: name(), EngineId :: snmp_framework_mib:engine_id()`.
  """.
  -spec set_target_engine_id(TargetAddrName, EngineId) -> boolean().
