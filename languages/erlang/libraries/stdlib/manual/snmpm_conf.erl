-doc """
Erlang/OTP snmp module. Call its exports as `snmpm_conf:Function(Args)`.
""".
-module(snmpm_conf).

  -doc """
  Create an entry for the manager agents config file, agents.conf.
  Types: `UserId :: snmpm:user_id(), TargetName :: snmpm:target_name(), Comm :: snmp:community(), TDomain :: snmp:tdomain(), TAddr :: snmp:taddress(), EngineID :: snmp:engine_id(), Timeout :: snmpm:register_timeout(), MaxMessageSize :: snmp:mms(), Version :: snmp:version(), SecModel :: snmp:sec_model(), SecName :: snmp:sec_name(), SecLevel :: snmp:sec_level(), Entry :: agent_entry(); (UserId, TargetName, Comm, Ip, Port, EngineID, Timeout, MaxMessageSize, Version, SecModel, SecName, SecLevel) -> Entry when UserId :: snmpm:user_id(), TargetName :: snmpm:target_name(), Comm :: snmp:community(), Ip :: inet:ip_address(), Port :: inet:port_number(), EngineID :: snmp:engine_id(), Timeout :: snmpm:register_timeout(), MaxMessageSize :: snmp:mms(), Version :: snmp:version(), SecModel :: snmp:sec_model(), SecName :: snmp:sec_name(), SecLevel :: snmp:sec_level(), Entry :: agent_entry()`.
  """.
  -spec agents_entry(UserId, TargetName, Comm, TDomain, TAddr, EngineID, Timeout, MaxMessageSize, Version, SecModel, SecName, SecLevel) -> Entry.

  -doc """
  Append the agents config to the current manager agents config file.
  Types: `Dir :: snmp:dir(), Conf :: [agent_entry()]`.
  """.
  -spec append_agents_config(Dir, Conf) -> ok.

  -doc """
  Append the config to the current manager config file.
  Types: `Dir :: snmp:dir(), Conf :: [manager_entry()]`.
  """.
  -spec append_manager_config(Dir, Conf) -> ok.

  -doc """
  Append the users config to the current manager users config file.
  Types: `Dir :: snmp:dir(), Conf :: [user_entry()]`.
  """.
  -spec append_users_config(Dir, Conf) -> ok.

  -doc """
  Append the usm config to the current manager usm config file.
  Types: `Dir :: snmp:dir(), Conf :: [usm_entry()]`.
  """.
  -spec append_usm_config(Dir, Conf) -> ok.

  -doc """
  Create an entry for the manager config file, manager.conf.
  Types: `Tag :: transports | port | engine_id | max_message_size, Val :: term(), ManagerEntry :: manager_entry(); (Tag, Val) -> ManagerEntry when Tag :: address, Val :: term(), ManagerEntry :: manager_entry()`.
  """.
  -spec manager_entry(Tag, Val) -> ManagerEntry.

  -doc """
  Read the current manager agents config file.
  Types: `Dir :: snmp:dir(), Conf :: [agent_entry()], Reason :: term()`.
  """.
  -spec read_agents_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current manager config file.
  Types: `Dir :: snmp:dir(), Conf :: [manager_entry()], Reason :: term()`.
  """.
  -spec read_manager_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current manager users config file.
  Types: `Dir :: snmp:dir(), Conf :: [user_entry()], Reason :: term()`.
  """.
  -spec read_users_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current manager usm config file.
  Types: `Dir :: snmp:dir(), Conf :: [usm_entry()], Reason :: term()`.
  """.
  -spec read_usm_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Equivalent to users_entry(UserId, snmpm_user_default).
  Types: `UserId :: snmpm:user_id(), UserEntry :: user_entry()`.
  """.
  -spec users_entry(UserId) -> UserEntry.

  -doc """
  Equivalent to users_entry(UserId, UserMod, undefined).
  Types: `UserId :: snmpm:user_id(), UserMod :: snmpm:snmpm_user(), UserEntry :: user_entry()`.
  """.
  -spec users_entry(UserId, UserMod) -> UserEntry.

  -doc """
  Equivalent to users_entry(UserId, UserMod, UserData, []).
  Types: `UserId :: snmpm:user_id(), UserMod :: snmpm:snmpm_user(), UserData :: term(), UserEntry :: user_entry()`.
  """.
  -spec users_entry(UserId, UserMod, UserData) -> UserEntry.

  -doc """
  Create an entry for the manager users config file, users.conf.
  Types: `UserId :: snmpm:user_id(), UserMod :: snmpm:snmpm_user(), UserData :: term(), DefaultAgentConfig :: [snmpm:agent_config()], UserEntry :: user_entry()`.
  """.
  -spec users_entry(UserId, UserMod, UserData, DefaultAgentConfig) -> UserEntry.

  -doc """
  Equivalent to usm_entry/7.
  Types: `EngineID :: snmp:engine_id(), UserName :: snmp:usm_name(), AuthP :: snmp:usm_auth_protocol(), AuthKey :: snmp:usm_auth_key(), PrivP :: snmp:usm_priv_protocol(), PrivKey :: snmp:usm_priv_key(), UsmEntry :: usm_entry()`.
  """.
  -spec usm_entry(EngineID, UserName, AuthP, AuthKey, PrivP, PrivKey) -> UsmEntry.

  -doc """
  Create an entry for the manager usm config file, usm.conf.
  Types: `EngineID :: snmp:engine_id(), UserName :: snmp:usm_name(), SecName :: snmp:sec_name(), AuthP :: snmp:usm_auth_protocol(), AuthKey :: snmp:usm_auth_key(), PrivP :: snmp:usm_priv_protocol(), PrivKey :: snmp:usm_priv_key(), UsmEntry :: usm_entry()`.
  """.
  -spec usm_entry(EngineID, UserName, SecName, AuthP, AuthKey, PrivP, PrivKey) -> UsmEntry.

  -doc """
  Equivalent to write_agents_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [agent_entry()]`.
  """.
  -spec write_agents_config(Dir, Conf) -> ok.

  -doc """
  Write the manager agents config to the manager agents config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [agent_entry()]`.
  """.
  -spec write_agents_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_manager_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [manager_entry()]`.
  """.
  -spec write_manager_config(Dir, Conf) -> ok.

  -doc """
  Write the manager config to the manager config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [manager_entry()]`.
  """.
  -spec write_manager_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_users_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [user_entry()]`.
  """.
  -spec write_users_config(Dir, Conf) -> ok.

  -doc """
  Write the manager users config to the manager users config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [user_entry()]`.
  """.
  -spec write_users_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_usm_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [user_entry()]`.
  """.
  -spec write_usm_config(Dir, Conf) -> ok.

  -doc """
  Write the manager usm config to the manager usm config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [user_entry()]`.
  """.
  -spec write_usm_config(Dir, Hdr, Conf) -> ok.
