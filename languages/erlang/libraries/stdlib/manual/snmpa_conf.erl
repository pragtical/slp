-doc """
Erlang/OTP snmp module. Call its exports as `snmpa_conf:Function(Args)`.
""".
-module(snmpa_conf).

  -doc """
  Create an entry for the agent config file, agent.conf.
  Types: `Tag :: intAgentTransports | intAgentUDPPort | snmpEngineMaxMessageSize | snmpEngineID, Val :: term(), AgentEntry :: agent_entry()`.
  """.
  -spec agent_entry(Tag, Val) -> AgentEntry.

  -doc """
  Append the config to the current agent config file.
  Types: `Dir :: snmp:dir(), Conf :: [agent_entry()]`.
  """.
  -spec append_agent_config(Dir, Conf) -> ok.

  -doc """
  Append the community config to the current agent community config file.
  Types: `Dir :: snmp:dir(), Conf :: [community_entry()]`.
  """.
  -spec append_community_config(Dir, Conf) -> ok.

  -doc """
  Append the context config to the current agent context config file.
  Types: `Dir :: snmp:dir(), Conf :: [context_entry()]`.
  """.
  -spec append_context_config(Dir, Conf) -> ok.

  -doc """
  Append the notify config to the current agent notify config file.
  Types: `Dir :: snmp:dir(), Conf :: [notify_entry()]`.
  """.
  -spec append_notify_config(Dir, Conf) -> ok.

  -doc """
  Append the standard config to the current agent standard config file.
  Types: `Dir :: snmp:dir(), Conf :: [standard_entry()]`.
  """.
  -spec append_standard_config(Dir, Conf) -> ok.

  -doc """
  Append the target_addr config to the current agent target_addr config file.
  Types: `Dir :: snmp:dir(), Conf :: [target_addr_entry()]`.
  """.
  -spec append_target_addr_config(Dir, Conf) -> ok.

  -doc """
  Append the target_params config to the current agent target_params config file.
  Types: `Dir :: snmp:dir(), Conf :: [target_params_entry()]`.
  """.
  -spec append_target_params_config(Dir, Conf) -> ok.

  -doc """
  Append the usm config to the current agent usm config file.
  Types: `Dir :: snmp:dir(), Conf :: [usm_entry()]`.
  """.
  -spec append_usm_config(Dir, Conf) -> ok.

  -doc """
  Append the vacm config to the current agent vacm config file.
  Types: `Dir :: snmp:dir(), Conf :: [vacm_entry()]`.
  """.
  -spec append_vacm_config(Dir, Conf) -> ok.

  -doc """
  Create an entry for the agent community config file, community.conf.
  Types: `CommIndex :: snmp_framework_mib:admin_string(), CommunityEntry :: community_entry()`.
  """.
  -spec community_entry(CommIndex) -> CommunityEntry.

  -doc """
  Create an entry for the agent community config file, community.conf.
  Types: `CommIndex :: snmp_community_mib:index(), CommName :: snmp_community_mib:name(), SecName :: snmp_community_mib:security_name(), CtxName :: snmp_community_mib:context_name(), TransportTag :: snmp_community_mib:transport_tag(), CommunityEntry :: community_entry()`.
  """.
  -spec community_entry(CommIndex, CommName, SecName, CtxName, TransportTag) -> CommunityEntry.

  -doc """
  Create an entry for the agent context config file, context.conf.
  Types: `Ctx :: snmp_community_mib:context_name(), ContextEntry :: context_entry()`.
  """.
  -spec context_entry(Ctx) -> ContextEntry.

  -doc """
  Create an entry for the agent notify config file, notify.conf.
  Types: `Name :: snmp_notification_mib:notify_name(), Tag :: snmp_notification_mib:notify_tag(), Type :: snmp_notification_mib:notify_type(), NotifyEntry :: notify_entry()`.
  """.
  -spec notify_entry(Name, Tag, Type) -> NotifyEntry.

  -doc """
  Read the current agent config file.
  Types: `Dir :: snmp:dir(), Conf :: [agent_entry()], Reason :: term()`.
  """.
  -spec read_agent_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current agent community config file.
  Types: `Dir :: snmp:dir(), Conf :: [community_entry()], Reason :: term()`.
  """.
  -spec read_community_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current agent context config file.
  Types: `Dir :: snmp:dir(), Conf :: [context_entry()], Reason :: term()`.
  """.
  -spec read_context_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current agent notify config file.
  Types: `Dir :: snmp:dir(), Conf :: [notify_entry()], Reason :: term()`.
  """.
  -spec read_notify_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current agent standard config file.
  Types: `Dir :: snmp:dir(), Conf :: [standard_entry()], Reason :: term()`.
  """.
  -spec read_standard_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current agent target_addr config file.
  Types: `Dir :: snmp:dir(), Conf :: [target_addr_entry()], Reason :: term()`.
  """.
  -spec read_target_addr_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current agent target_params config file.
  Types: `Dir :: snmp:dir(), Conf :: [target_params_entry()], Reason :: term()`.
  """.
  -spec read_target_params_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current agent usm config file.
  Types: `Dir :: snmp:dir(), Conf :: [usm_entry()], Reason :: term()`.
  """.
  -spec read_usm_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Read the current agent vacm config file.
  Types: `Dir :: snmp:dir(), Conf :: [vacm_entry()], Reason :: term()`.
  """.
  -spec read_vacm_config(Dir) -> {ok, Conf} | {error, Reason}.

  -doc """
  Create an entry for the agent standard config file, standard.conf.
  Types: `Tag :: sysDescr | sysObjectID | sysContact | sysName | sysLocation | sysServices | snmpEnableAuthenTraps, Val :: term(), StandardEntry :: standard_entry()`.
  """.
  -spec standard_entry(Tag, Val) -> StandardEntry.

  -doc """
  Create an entry for the agent target_addr config file, target_addr.conf.
  Types: `Name :: snmp_target_mib:name(), Domain :: transportDomain(), Addr :: transportAddress(), Timeout :: snmp:time_interval(), RetryCount :: snmp_target_mib:retry_count(), TagList :: snmp_target_mib:tag_list(), ParamsName :: snmp_framework_mib:admin_string(), EngineId :: snmp_framework_mib:engine_id(), TMask :: snmp_target_mib:tmask(), MaxMessageSize :: snmp_target_mib:mms(), TargetAddrEntry :: target_addr_entry()`.
  """.
  -spec target_addr_entry(Name, Domain, Addr, Timeout, RetryCount, TagList, ParamsName, EngineId, TMask, MaxMessageSize) -> TargetAddrEntry.

  -doc """
  Create an entry for the agent target_addr config file, target_addr.conf.
  Types: `Name :: snmp_target_mib:name(), Domain :: transportDomain(), Addr :: transportAddress(), TagList :: snmp_target_mib:tag_list(), ParamsName :: snmp_target_mib:params(), EngineId :: snmp_framework_mib:engine_id(), TargetAddrEntry :: target_addr_entry(); (Name, IP, TagList, ParamsName, EngineId, TMask) -> TargetAddrEntry when Name :: snmp_target_mib:name(), IP :: inet:ip_address(), TagList :: snmp_target_mib:tag_list(), ParamsName :: snmp_target_mib:params(), EngineId :: snmp_framework_mib:engine_id(), TMask :: snmp_target_mib:tmask(), TargetAddrEntry :: target_addr_entry()`.
  """.
  -spec target_addr_entry(Name, Domain, Addr, TagList, ParamsName, EngineId) -> TargetAddrEntry.

  -doc """
  Create an entry for the agent target_addr config file, target_addr.conf.
  Types: `Name :: snmp_target_mib:name(), Domain :: transportDomain(), Addr :: transportAddress(), TagList :: snmp_target_mib:tag_list(), ParamsName :: snmp_target_mib:params(), EngineId :: snmp_framework_mib:engine_id(), TMask :: snmp_target_mib:tmask(), TargetAddrEntry :: target_addr_entry(); (Name, IP, Port, TagList, ParamsName, EngineId, TMask) -> TargetAddrEntry when Name :: snmp_target_mib:name(), IP :: inet:ip_address(), Port :: inet:port_number(), TagList :: snmp_target_mib:tag_list(), ParamsName :: snmp_target_mib:params(), EngineId :: snmp_framework_mib:engine_id(), TMask :: snmp_target_mib:tmask(), TargetAddrEntry :: target_addr_entry()`.
  """.
  -spec target_addr_entry(Name, Domain, Addr, TagList, ParamsName, EngineId, TMask) -> TargetAddrEntry.

  -doc """
  Create an entry for the agent target_addr config file, target_addr.conf.
  Types: `Name :: snmp_target_mib:name(), Domain :: transportDomain(), Addr :: transportAddress(), TagList :: snmp_target_mib:tag_list(), ParamsName :: snmp_target_mib:params(), EngineId :: snmp_framework_mib:engine_id(), TMask :: snmp_target_mib:tmask(), MaxMessageSize :: snmp_target_mib:mms(), TargetAddrEntry :: target_addr_entry(); (Name, IP, Port, TagList, ParamsName, EngineId, TMask, MaxMessageSize) -> TargetAddrEntry when Name :: snmp_target_mib:name(), IP :: inet:ip_address(), Port :: inet:port_number(), TagList :: snmp_target_mib:tag_list(), ParamsName :: snmp_target_mib:params(), EngineId :: snmp_framework_mib:engine_id(), TMask :: snmp_target_mib:tmask(), MaxMessageSize :: snmp_target_mib:mms(), TargetAddrEntry :: target_addr_entry()`.
  """.
  -spec target_addr_entry(Name, Domain, Addr, TagList, ParamsName, EngineId, TMask, MaxMessageSize) -> TargetAddrEntry.

  -doc """
  Create an entry for the agent target_params config file, target_params.conf.
  Types: `Name :: snmp_target_mib:name(), Vsn :: snmp:version(), TargetParamsEntry :: target_params_entry()`.
  """.
  -spec target_params_entry(Name, Vsn) -> TargetParamsEntry.

  -doc """
  Create an entry for the agent target_params config file, target_params.conf.
  Types: `Name :: snmp_target_mib:name(), Vsn :: snmp:version(), SecName :: snmp_framework_mib:admin_string(), SecLevel :: snmp_framework_mib:security_level(), TargetParamsEntry :: target_params_entry()`.
  """.
  -spec target_params_entry(Name, Vsn, SecName, SecLevel) -> TargetParamsEntry.

  -doc """
  Create an entry for the agent target_params config file, target_params.conf.
  Types: `Name :: snmp_target_mib:name(), MPModel :: snmp_framework_mib:message_processing_model(), SecModel :: snmp_framework_mib:security_model(), SecName :: snmp_framework_mib:admin_string(), SecLevel :: snmp_framework_mib:security_level(), TargetParamsEntry :: target_params_entry()`.
  """.
  -spec target_params_entry(Name, MPModel, SecModel, SecName, SecLevel) -> TargetParamsEntry.

  -doc """
  Create an entry for the agent usm config file, usm.conf.
  Types: `EngineID :: snmp_framework_mib:engine_id(), UsmEntry :: usm_entry()`.
  """.
  -spec usm_entry(EngineID) -> UsmEntry.

  -doc """
  Create an entry for the agent usm config file, usm.conf.
  Types: `EngineID :: snmp_framework_mib:engine_id(), UserName :: snmp_user_based_sm_mib:name(), SecName :: snmp_framework_mib:admin_string(), Clone :: snmp_user_based_sm_mib:clone_from(), AuthP :: snmp_user_based_sm_mib:auth_protocol(), AuthKeyC :: snmp_user_based_sm_mib:key_change(), OwnAuthKeyC :: snmp_user_based_sm_mib:key_change(), PrivP :: snmp_user_based_sm_mib:priv_protocol(), PrivKeyC :: snmp_user_based_sm_mib:key_change(), OwnPrivKeyC :: snmp_user_based_sm_mib:key_change(), Public :: snmp_user_based_sm_mib:public(), AuthKey :: snmp_user_based_sm_mib:auth_key(), PrivKey :: snmp_user_based_sm_mib:priv_key(), UsmEntry :: usm_entry()`.
  """.
  -spec usm_entry(EngineID, UserName, SecName, Clone, AuthP, AuthKeyC, OwnAuthKeyC, PrivP, PrivKeyC, OwnPrivKeyC, Public, AuthKey, PrivKey) -> UsmEntry.

  -doc """
  Create an (access) entry for the agent vacm config file, vacm.conf.
  Types: `GroupName :: snmp_framework_mib:admin_string(), Prefix :: snmp_view_based_acm_mib:context_prefix(), SecModel :: snmp_framework_mib:security_model(), SecLevel :: snmp_framework_mib:security_level(), Match :: snmp_view_based_acm_mib:context_match(), RV :: snmp_framework_mib:admin_string(), WV :: snmp_framework_mib:admin_string(), NV :: snmp_framework_mib:admin_string(), VacmAccEntry :: vacm_acc_entry()`.
  """.
  -spec vacm_acc_entry(GroupName, Prefix, SecModel, SecLevel, Match, RV, WV, NV) -> VacmAccEntry.

  -doc """
  Create an (security to group) entry for the agent vacm config file, vacm.conf.
  Types: `SecModel :: snmp_framework_mib:security_model(), SecName :: snmp_view_based_acm_mib:security_name(), GroupName :: snmp_framework_mib:admin_string(), VacmS2GEntry :: vacm_s2g_entry()`.
  """.
  -spec vacm_s2g_entry(SecModel, SecName, GroupName) -> VacmS2GEntry.

  -doc """
  Create an (view tree family) entry for the agent vacm config file, vacm.conf.
  Types: `ViewName :: snmp_framework_mib:admin_string(), ViewSubtree :: snmp:oid(), VacmVtfEntry :: VacmVtfEntry`.
  """.
  -spec vacm_vtf_entry(ViewName, ViewSubtree) -> VacmVtfEntry.

  -doc """
  Create an (view tree family) entry for the agent vacm config file, vacm.conf.
  Types: `ViewName :: snmp_framework_mib:admin_string(), ViewSubtree :: snmp:oid(), ViewType :: snmp_view_based_acm_mib:view_type(), ViewMask :: null | snmp_view_based_acm_mib:view_mask(), VacmVtfEntry :: VacmVtfEntry`.
  """.
  -spec vacm_vtf_entry(ViewName, ViewSubtree, ViewType, ViewMask) -> VacmVtfEntry.

  -doc """
  Equivalent to write_agent_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [agent_entry()]`.
  """.
  -spec write_agent_config(Dir, Conf) -> ok.

  -doc """
  Write the agent config to the agent config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [agent_entry()]`.
  """.
  -spec write_agent_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_community_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [community_entry()]`.
  """.
  -spec write_community_config(Dir, Conf) -> ok.

  -doc """
  Write the agent community config to the agent community config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [community_entry()]`.
  """.
  -spec write_community_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_context_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [context_entry()]`.
  """.
  -spec write_context_config(Dir, Conf) -> ok.

  -doc """
  Write the agent context config to the agent context config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [context_entry()]`.
  """.
  -spec write_context_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_notify_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [notify_entry()]`.
  """.
  -spec write_notify_config(Dir, Conf) -> ok.

  -doc """
  Write the agent notify config to the agent notify config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [notify_entry()]`.
  """.
  -spec write_notify_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_standard_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [standard_entry()]`.
  """.
  -spec write_standard_config(Dir, Conf) -> ok.

  -doc """
  Write the agent standard config to the agent standard config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [standard_entry()]`.
  """.
  -spec write_standard_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_target_addr_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [target_addr_entry()]`.
  """.
  -spec write_target_addr_config(Dir, Conf) -> ok.

  -doc """
  Write the agent target_addr config to the agent target_addr config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [target_addr_entry()]`.
  """.
  -spec write_target_addr_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_target_params_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [target_params_entry()]`.
  """.
  -spec write_target_params_config(Dir, Conf) -> ok.

  -doc """
  Write the agent target_params config to the agent target_params config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [target_params_entry()]`.
  """.
  -spec write_target_params_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_usm_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [usm_entry()]`.
  """.
  -spec write_usm_config(Dir, Conf) -> ok.

  -doc """
  Write the agent usm config to the agent usm config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [usm_entry()]`.
  """.
  -spec write_usm_config(Dir, Hdr, Conf) -> ok.

  -doc """
  Equivalent to write_vacm_config/3.
  Types: `Dir :: snmp:dir(), Conf :: [vacm_entry()]`.
  """.
  -spec write_vacm_config(Dir, Conf) -> ok.

  -doc """
  Write the agent vacm config to the agent vacm config file.
  Types: `Dir :: snmp:dir(), Hdr :: string(), Conf :: [vacm_entry()]`.
  """.
  -spec write_vacm_config(Dir, Hdr, Conf) -> ok.
