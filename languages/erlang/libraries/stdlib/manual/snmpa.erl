-doc """
Erlang/OTP snmp module. Call its exports as `snmpa:Function(Args)`.
""".
-module(snmpa).

  -doc """
  This function can be used to add an AGENT-CAPABILITY statement to the sysORTable in the agent. The table is defined in the SNMPv2-MIB.
  Types: `Oid :: snmp:oid(), Descr :: string(), Index :: integer()`.
  """.
  -spec add_agent_caps(Oid, Descr) -> Index.

  -doc """
  Equivalent to backup/2.
  Types: `BackupDir :: string(), Reason :: backup_in_progress | term()`.
  """.
  -spec backup(BackupDir) -> ok | {error, Reason}.

  -doc """
  Backup persistent/permanent data handled by the agent (such as local-db, mib-data and vacm).
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), BackupDir :: string(), Reason :: backup_in_progress | term()`.
  """.
  -spec backup(Agent, BackupDir) -> ok | {error, Reason}.

  -doc """
  Changes the log size of the Audit Trail Log. The application must be configured to use the audit trail log function. Please refer to disk_log(3) in Kernel Reference Manual for a description of how to change the log size.
  Types: `NewSize :: snmp:log_size(), Reason :: term()`.
  """.
  -spec change_log_size(NewSize) -> ok | {error, Reason}.

  -doc """
  This off-line utility function can be used to convert the old snmp application config (pre snmp-4.0) to the new snmp agent config (as of snmp-4.0).
  Types: `OldConfig :: list(), NewConfig :: list()`.
  """.
  -spec convert_config(OldConfig) -> NewConfig.

  -doc """
  Get the address of the request currently being processed by the agent.
  Types: `Address :: term()`.
  """.
  -spec current_address() -> {value, Address} | false.

  -doc """
  Get the community of the request currently being processed by the agent.
  Types: `Community :: snmp_community_mib:name()`.
  """.
  -spec current_community() -> {value, Community} | false.

  -doc """
  Get the context of the request currently being processed by the agent.
  Types: `Context :: snmp_community_mib:context_name()`.
  """.
  -spec current_context() -> {value, Context} | false.

  -doc """
  Get the request-id of the request currently being processed by the agent.
  Types: `RequestId :: integer()`.
  """.
  -spec current_request_id() -> {value, RequestId} | false.

  -doc """
  This function can be used to delete an AGENT-CAPABILITY statement to the sysORTable in the agent. This table is defined in the SNMPv2-MIB.
  Types: `Index :: integer()`.
  """.
  -spec del_agent_caps(Index) -> snmp:void().

  -doc """
  Equivalent to disable_mibs_cache/1.
  """.
  -spec disable_mibs_cache() -> snmp:void().

  -doc """
  Disable the mib server cache.
  Types: `Agent :: pid() | AgentName, AgentName :: atom()`.
  """.
  -spec disable_mibs_cache(Agent) -> snmp:void().

  -doc """
  Equivalent to disable_mibs_cache_autogc/1.
  """.
  -spec disable_mibs_cache_autogc() -> snmp:void().

  -doc """
  Disable automatic gc of the mib server cache.
  Types: `Agent :: pid() | AgentName, AgentName :: atom()`.
  """.
  -spec disable_mibs_cache_autogc(Agent) -> snmp:void().

  -doc """
  Equivalent to discovery/6.
  Types: `TargetName :: string(), Notification :: atom(), ManagerEngineID :: snmp_framework_mib:engine_id(), Reason :: term()`.
  """.
  -spec discovery(TargetName, Notification) -> {ok, ManagerEngineID} | {error, Reason}.

  -doc """
  Equivalent to discovery/6.
  Types: `TargetName :: string(), Notification :: atom(), Varbinds :: [Varbind], Varbind :: {Variable :: atom(), Value} | {OID :: snmp:oid(), Value} | {Column :: atom(), RowIndex :: snmp:row_index(), Value}, Value :: term(), ManagerEngineID :: snmp_framework_mib:engine_id(), Reason :: term(); (TargetName, Notification, ContextName) -> {ok, ManagerEngineID} | {error, Reason} when TargetName :: string(), Notification :: atom(), ContextName :: snmp_community_mib:context_name(), ManagerEngineID :: snmp_framework_mib:engine_id(), Reason :: term()`.
  """.
  -spec discovery(TargetName, Notification, Varbinds) -> {ok, ManagerEngineID} | {error, Reason}.

  -doc """
  Equivalent to discovery/6.
  Types: `TargetName :: string(), Notification :: atom(), ContextName :: snmp_community_mib:context_name(), Varbinds :: [Varbind], Varbind :: {Variable, Value} | {Column, RowIndex, Value} | {OID, Value}, Variable :: atom(), Column :: atom(), RowIndex :: snmp:row_index(), OID :: snmp:oid(), Value :: term(), ManagerEngineID :: snmp_framework_mib:engine_id(), Reason :: term(); (TargetName, Notification, Varbinds, DiscoHandler) -> {ok, ManagerEngineID} | {error, Reason} when TargetName :: string(), Notification :: atom(), Varbinds :: [Varbind], Varbind :: {Variable, Value} | {Column, RowIndex, Value} | {OID, Value}, Variable :: atom(), Column :: atom(), RowIndex :: snmp:row_index(), OID :: snmp:oid(), Value :: term(), DiscoHandler :: discovery_handler(), ManagerEngineID :: snmp_framework_mib:engine_id(), Reason :: term()`.
  """.
  -spec discovery(TargetName, Notification, ContextName, Varbinds) -> {ok, ManagerEngineID} | {error, Reason}.

  -doc """
  Equivalent to discovery/6.
  Types: `TargetName :: string(), Notification :: atom(), ContextName :: snmp_community_mib:context_name(), Varbinds :: [Varbind], Varbind :: {Variable, Value} | {Column, RowIndex, Value} | {OID, Value}, Variable :: atom(), Column :: atom(), RowIndex :: snmp:row_index(), OID :: snmp:oid(), Value :: term(), DiscoHandler :: discovery_handler(), ManagerEngineID :: snmp_framework_mib:engine_id(), Reason :: term()`.
  """.
  -spec discovery(TargetName, Notification, ContextName, Varbinds, DiscoHandler) -> {ok, ManagerEngineID} | {error, Reason}.

  -doc """
  Initiate the discovery process with the manager identified by TargetName using the notification Notification.
  Types: `TargetName :: string(), Notification :: atom(), ContextName :: snmp_community_mib:context_name(), Varbinds :: [Varbind], Varbind :: {Variable, Value} | {Column, RowIndex, Value} | {OID, Value}, Variable :: atom(), Column :: atom(), RowIndex :: snmp:row_index(), OID :: snmp:oid(), Value :: term(), DiscoHandler :: discovery_handler(), ExtraInfo :: term(), ManagerEngineID :: snmp_framework_mib:engine_id(), Reason :: term()`.
  """.
  -spec discovery(TargetName, Notification, ContextName, Varbinds, DiscoHandler, ExtraInfo) -> {ok, ManagerEngineID} | {error, Reason}.

  -doc """
  Equivalent to enable_mibs_cache/1.
  """.
  -spec enable_mibs_cache() -> snmp:void().

  -doc """
  Enable the mib server cache.
  Types: `Agent :: pid() | AgentName, AgentName :: atom()`.
  """.
  -spec enable_mibs_cache(Agent) -> snmp:void().

  -doc """
  Equivalent to enable_mibs_cache_autogc/1.
  """.
  -spec enable_mibs_cache_autogc() -> snmp:void().

  -doc """
  Enable automatic gc of the mib server cache.
  Types: `Agent :: pid() | AgentName, AgentName :: atom()`.
  """.
  -spec enable_mibs_cache_autogc(Agent) -> snmp:void().

  -doc """
  Equivalent to enum_to_int/3.
  Types: `Name :: atom(), Enum :: atom(), Int :: integer()`.
  """.
  -spec enum_to_int(Name, Enum) -> {value, Int} | false.

  -doc """
  Converts the symbolic value Enum to the corresponding integer of the enumerated object or type Name in a MIB. The MIB must be loaded.
  Types: `Db :: term(), Name :: atom(), Enum :: atom(), Int :: integer()`.
  """.
  -spec enum_to_int(Db, Name, Enum) -> {value, Int} | false.

  -doc """
  Equivalent to gc_mibs_cache/3.
  Types: `NumElementsGCed :: non_neg_integer(), Reason :: term()`.
  """.
  -spec gc_mibs_cache() -> {ok, NumElementsGCed} | {error, Reason}.

  -doc """
  Equivalent to gc_mibs_cache/3.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), NumElementsGCed :: non_neg_integer(), Reason :: term(); (Age) -> {ok, NumElementsGCed} | {error, Reason} when Age :: pos_integer(), NumElementsGCed :: non_neg_integer(), Reason :: term()`.
  """.
  -spec gc_mibs_cache(Agent) -> {ok, NumElementsGCed} | {error, Reason}.

  -doc """
  Equivalent to gc_mibs_cache/3.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Age :: pos_integer(), NumElementsGCed :: non_neg_integer(), Reason :: term(); (Age, GcLimit) -> {ok, NumElementsGCed} | {error, Reason} when Age :: pos_integer(), GcLimit :: pos_integer() | infinity, NumElementsGCed :: non_neg_integer(), Reason :: term()`.
  """.
  -spec gc_mibs_cache(Agent, Age) -> {ok, NumElementsGCed} | {error, Reason}.

  -doc """
  Perform mib server cache gc.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Age :: pos_integer(), GcLimit :: pos_integer() | infinity, NumElementsGCed :: non_neg_integer(), Reason :: term()`.
  """.
  -spec gc_mibs_cache(Agent, Age, GcLimit) -> {ok, NumElementsGCed} | {error, Reason}.

  -doc """
  Equivalent to get/3.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Vars :: [snmp:oid()], Values :: [term()], Reason :: term()`.
  """.
  -spec get(Agent, Vars) -> Values | {error, Reason}.

  -doc """
  Performs a GET operation on the agent. All loaded MIB objects are visible in this operation. The agent calls the corresponding instrumentation functions just as if it was a GET request coming from a manager.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Vars :: [snmp:oid()], Context :: snmp_community_mib:context_name(), Values :: [term()], Reason :: term()`.
  """.
  -spec get(Agent, Vars, Context) -> Values | {error, Reason}.

  -doc """
  Returns all AGENT-CAPABILITY statements in the sysORTable in the agent. This table is defined in the SNMPv2-MIB.
  Types: `Caps :: [[Cap]], Cap :: SysORIndex | SysORID | SysORDescr | SysORUpTime, SysORIndex :: integer(), SysORID :: snmp:oid(), SysORDescr :: string(), SysORUpTime :: integer()`.
  """.
  -spec get_agent_caps() -> Caps.

  -doc """
  Equivalent to get_next/3.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Vars :: [snmp:oid()], Values :: [{snmp:oid(), term()}], Reason :: term()`.
  """.
  -spec get_next(Agent, Vars) -> Values | {error, Reason}.

  -doc """
  Performs a GET-NEXT operation on the agent. All loaded MIB objects are visible in this operation. The agent calls the corresponding instrumentation functions just as if it was a GET request coming from a manager.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Vars :: [snmp:oid()], Context :: snmp_community_mib:context_name(), Values :: [{snmp:oid(), term()}], Reason :: {atom(), snmp:oid()}`.
  """.
  -spec get_next(Agent, Vars, Context) -> Values | {error, Reason}.

  -doc """
  Equivalent to info/1.
  Types: `Info :: [{Key, Value}], Key :: term(), Value :: term()`.
  """.
  -spec info() -> Info.

  -doc """
  Returns a list (a dictionary) containing information about the agent. Information includes loaded MIBs, registered sub-agents, some information about the memory allocation.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Info :: [{Key, Value}], Key :: term(), Value :: term()`.
  """.
  -spec info(Agent) -> Info.

  -doc """
  Equivalent to int_to_enum/3.
  Types: `Name :: atom(), Int :: integer(), Enum :: atom()`.
  """.
  -spec int_to_enum(Name, Int) -> {value, Enum} | false.

  -doc """
  Converts the integer Int to the corresponding symbolic value of the enumerated object or type Name in a MIB. The MIB must be loaded.
  Types: `Db :: term(), Name :: atom(), Int :: integer(), Enum :: atom()`.
  """.
  -spec int_to_enum(Db, Name, Int) -> {value, Enum} | false.

  -doc """
  Equivalent to invalidate_mibs_cache/1.
  """.
  -spec invalidate_mibs_cache() -> snmp:void().

  -doc """
  Invalidate the mib server cache.
  Types: `Agent :: pid() | AgentName, AgentName :: atom()`.
  """.
  -spec invalidate_mibs_cache(Agent) -> snmp:void().

  -doc """
  Equivalent to load_mib/2.
  Types: `Mib :: string(), Reason :: already_loaded | term()`.
  """.
  -spec load_mib(Mib) -> ok | {error, Reason}.

  -doc """
  Load a single Mib into an agent. The MibName is the name of the Mib, including the path to where the compiled mib is found. For example:
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Mib :: string(), Reason :: already_loaded | term()`.
  """.
  -spec load_mib(Agent, Mib) -> ok | {error, Reason}.

  -doc """
  Equivalent to load_mibs/3.
  Types: `Mibs :: [MibName], MibName :: string(), Reason :: {'load aborted at', MibName, InternalReason}, InternalReason :: already_loaded | term()`.
  """.
  -spec load_mibs(Mibs) -> ok | {error, Reason}.

  -doc """
  Equivalent to load_mibs/3.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Mibs :: [MibName], MibName :: string(), Reason :: {'load aborted at', MibName, InternalReason}, InternalReason :: already_loaded | term(); (Mibs, Force) -> ok | {error, Reason} when Mibs :: [MibName], MibName :: string(), Force :: boolean(), Reason :: {'load aborted at', MibName, InternalReason}, InternalReason :: already_loaded | term()`.
  """.
  -spec load_mibs(Agent, Mibs) -> ok | {error, Reason}.

  -doc """
  Load Mibs into an agent. If the agent cannot load all MIBs (the default value of the Force argument is false), it will indicate where loading was aborted. The MibName is the name of the Mib, including the path to where the compiled mib is found. For example,
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Mibs :: [MibName], MibName :: string(), Force :: boolean(), Reason :: {'load aborted at', MibName, InternalReason}, InternalReason :: already_loaded | term()`.
  """.
  -spec load_mibs(Agent, Mibs, Force) -> ok | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: string(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: string(), Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: string(), Mibs :: [snmp:mib_name()], Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: string(), Mibs :: [snmp:mib_name()], Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: string(), Mibs :: [snmp:mib_name()], LogName :: string(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: string(), Mibs :: [snmp:mib_name()], LogName :: string(), Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName, LogFile) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: string(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: string(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName, LogFile, Start) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: string(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Start :: null | snmp:log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: string(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | snmp:log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName, LogFile, Start, Stop) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: string(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Start :: null | snmp:log_time(), Stop :: null | snmp:log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile, Block, Start) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Converts an Audit Trail Log to a readable format and prints it on stdio. LogName defaults to "snmpa_log". LogFile defaults to "snmpa.log".
  Types: `LogDir :: string(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | snmp:log_time(), Stop :: null | snmp:log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile, Block, Start, Stop) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: snmp:dir()`.
  """.
  -spec log_to_txt(LogDir) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: snmp:dir(), Block :: boolean(); (LogDir, Mibs) -> snmp:void() when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()]`.
  """.
  -spec log_to_txt(LogDir, Block) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], Block :: boolean(); (LogDir, Mibs, OutFile) -> snmp:void() when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename()`.
  """.
  -spec log_to_txt(LogDir, Mibs, Block) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), Block :: boolean(); (LogDir, Mibs, OutFile, LogName) -> snmp:void() when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string()`.
  """.
  -spec log_to_txt(LogDir, Mibs, OutFile, Block) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), Block :: boolean(); (LogDir, Mibs, OutFile, LogName, LogFile) -> snmp:void() when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string()`.
  """.
  -spec log_to_txt(LogDir, Mibs, OutFile, LogName, Block) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | snmp:log_time()`.
  """.
  -spec log_to_txt(LogDir, Mibs, OutFile, LogName, LogFile, Block | Start) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | snmp:log_time(); (LogDir, Mibs, OutFile, LogName, LogFile, Start, Stop) -> snmp:void() when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string(), Start :: null | snmp:log_time(), Stop :: null | snmp:log_time()`.
  """.
  -spec log_to_txt(LogDir, Mibs, OutFile, LogName, LogFile, Block, Start) -> snmp:void().

  -doc """
  Converts an Audit Trail Log to a readable text file. OutFile defaults to "./snmpa_log.txt". LogName defaults to "snmpa_log". LogFile defaults to "snmpa.log".
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | snmp:log_time(), Stop :: null | snmp:log_time()`.
  """.
  -spec log_to_txt(LogDir, Mibs, OutFile, LogName, LogFile, Block, Start, Stop) -> snmp:void().

  -doc """
  Equivalent to me_of/2.
  Types: `Oid :: snmp:oid(), Me :: snmp:me(), Reason :: term()`.
  """.
  -spec me_of(Oid) -> {ok, Me} | {error, Reason}.

  -doc """
  Finds the mib entry corresponding to the Oid.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Oid :: snmp:oid(), Me :: snmp:me(), Reason :: term()`.
  """.
  -spec me_of(Agent, Oid) -> {ok, Me} | {error, Reason}.

  -doc """
  Equivalent to mib_of/2.
  Types: `Oid :: snmp:oid(), MibName :: atom(), Reason :: term()`.
  """.
  -spec mib_of(Oid) -> {ok, MibName} | {error, Reason}.

  -doc """
  Finds the mib corresponding to the Oid.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Oid :: snmp:oid(), MibName :: atom(), Reason :: term()`.
  """.
  -spec mib_of(Agent, Oid) -> {ok, MibName} | {error, Reason}.

  -doc """
  Equivalent to name_to_oid/2.
  Types: `Name :: atom(), Oid :: snmp:oid()`.
  """.
  -spec name_to_oid(Name) -> {value, Oid} | false.

  -doc """
  Looks up the OBJECT IDENTIFIER of a MIB object, given the symbolic name. Note, the OBJECT IDENTIFIER is given for the object, not for an instance.
  Types: `Db :: term(), Name :: atom(), Oid :: snmp:oid()`.
  """.
  -spec name_to_oid(Db, Name) -> {value, Oid} | false.

  -doc """
  Equivalent to oid_to_name/2.
  Types: `Oid :: snmp:oid(), Name :: atom()`.
  """.
  -spec oid_to_name(Oid) -> {value, Name} | false.

  -doc """
  Looks up the symbolic name of a MIB object, given OBJECT IDENTIFIER.
  Types: `Db :: term(), Oid :: snmp:oid(), Name :: atom()`.
  """.
  -spec oid_to_name(Db, Oid) -> {value, Name} | false.

  -doc """
  Prints the content of all the (snmp) tables and variables for all mibs handled by the snmp agent.
  """.
  -spec print_mib_info() -> snmp:void().

  -doc """
  Prints the content of all the (snmp) tables for all mibs handled by the snmp agent.
  """.
  -spec print_mib_tables() -> snmp:void().

  -doc """
  Prints the content of all the (snmp) variables for all mibs handled by the snmp agent.
  """.
  -spec print_mib_variables() -> snmp:void().

  -doc """
  Equivalent to register_notification_filter/5.
  Types: `Id :: nfilter_id(), Mod :: module(), Data :: term(), Reason :: term()`.
  """.
  -spec register_notification_filter(Id, Mod, Data) -> ok | {error, Reason}.

  -doc """
  Accepted type specifications are:
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Id :: nfilter_id(), Mod :: module(), Data :: term(), Where :: nfilter_position(), Reason :: term()`.
  """.
  -spec register_notification_filter(Agent | Id, Id | Mod, Mod | Data, Data | Where) -> ok | {error, Reason}.

  -doc """
  Registers a notification filter.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Id :: nfilter_id(), Mod :: module(), Data :: term(), Where :: nfilter_position(), Reason :: term()`.
  """.
  -spec register_notification_filter(Agent, Id, Mod, Data, Where) -> ok | {error, Reason}.

  -doc """
  Registers a sub-agent under a sub-tree of another agent.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), SubTree :: snmp:oid(), SubAgent :: pid(), Reason :: term()`.
  """.
  -spec register_subagent(Agent, SubTree, SubAgent) -> ok | {error, Reason}.

  -doc """
  Equivalent to restart_set_worker/1.
  """.
  -spec restart_set_worker() -> snmp:void().

  -doc """
  Restart the set worker process of a multi-threaded agent.
  Types: `Agent :: pid | AgentName, AgentName :: atom()`.
  """.
  -spec restart_set_worker(Agent) -> snmp:void().

  -doc """
  Equivalent to restart_worker/1.
  """.
  -spec restart_worker() -> snmp:void().

  -doc """
  Restart the worker process of a multi-threaded agent.
  Types: `Agent :: pid | AgentName, AgentName :: atom()`.
  """.
  -spec restart_worker(Agent) -> snmp:void().

  -doc """
  Equivalent to send_notification/7.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Notification :: atom(), Receiver :: no_receiver | {Tag, Recv} | notification_delivery_info(), Tag :: term(), Recv :: pid() | atom() | MFA, MFA :: {Mod, Func, Args}, Mod :: module(), Func :: atom(), Args :: list()`.
  """.
  -spec send_notification(Agent, Notification, Receiver) -> snmp:void().

  -doc """
  Equivalent to send_notification/7.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Notification :: atom(), Receiver :: no_receiver | {Tag, Recv} | notification_delivery_info(), Tag :: term(), Recv :: pid() | atom() | MFA, MFA :: {Mod, Func, Args}, Mod :: module(), Func :: atom(), Args :: list(), Varbinds :: [Varbind], Varbind :: {Variable, Value} | {Column, RowIndex, Value} | {Oid, Value}, Variable :: atom(), Column :: atom(), RowIndex :: snmp:row_index(), Oid :: snmp:oid(), Value :: term()`.
  """.
  -spec send_notification(Agent, Notification, Receiver, Varbinds) -> snmp:void().

  -doc """
  Equivalent to send_notification/7.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Notification :: atom(), Receiver :: no_receiver | {Tag, Recv} | notification_delivery_info(), Tag :: term(), Recv :: pid() | atom() | MFA, MFA :: {Mod, Func, Args}, Mod :: module(), Func :: atom(), Args :: list(), NotifyName :: snmp_notification_mib:notify_name(), Varbinds :: [Varbind], Varbind :: {Variable, Value} | {Column, RowIndex, Value} | {Oid, Value}, Variable :: atom(), Column :: atom(), RowIndex :: snmp:row_index(), Oid :: snmp:oid(), Value :: term()`.
  """.
  -spec send_notification(Agent, Notification, Receiver, NotifyName, Varbinds) -> snmp:void().

  -doc """
  Equivalent to send_notification/7.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Notification :: atom(), Receiver :: no_receiver | {Tag, Recv} | notification_delivery_info(), Tag :: term(), Recv :: pid() | atom() | MFA, MFA :: {Mod, Func, Args}, Mod :: module(), Func :: atom(), Args :: list(), NotifyName :: snmp_notification_mib:notify_name(), ContextName :: snmp_community_mib:context_name(), Varbinds :: [Varbind], Varbind :: {Variable, Value} | {Column, RowIndex, Value} | {Oid, Value}, Variable :: atom(), Column :: atom(), RowIndex :: snmp:row_index(), Oid :: snmp:oid(), Value :: term()`.
  """.
  -spec send_notification(Agent, Notification, Receiver, NotifyName, ContextName, Varbinds) -> snmp:void().

  -doc """
  Sends the notification Notification to the management targets defined for NotifyName in the snmpNotifyTable in SNMP-NOTIFICATION-MIB from the specified context.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Notification :: atom(), Receiver :: no_receiver | {Tag, Recv} | notification_delivery_info(), Tag :: term(), Recv :: pid() | atom() | MFA, MFA :: {Mod, Func, Args}, Mod :: module(), Func :: atom(), Args :: list(), NotifyName :: snmp_notification_mib:notify_name(), ContextName :: snmp_community_mib:context_name(), Varbinds :: [Varbind], Varbind :: {Variable, Value} | {Column, RowIndex, Value} | {Oid, Value}, Variable :: atom(), Column :: atom(), RowIndex :: snmp:row_index(), Oid :: snmp:oid(), Value :: term(), LocalEngineID :: snmp_framework_mib:engine_id()`.
  """.
  -spec send_notification(Agent, Notification, Receiver, NotifyName, ContextName, Varbinds, LocalEngineID) -> snmp:void().

  -doc """
  Send the notification Notification to the management targets defined for notify-name (name) in the snmpNotifyTable in SNMP-NOTIFICATION-MIB from the specified context.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Notification :: atom(), SendOpts :: [SendOpt], SendOpt :: {receiver, Receiver} | {name, snmp_notification_mib:notify_name()} | {context, snmp_community_mib:context_name()} | {varbinds, [Varbind]} | {local_engine_id, snmp_framework_mib:engine_id()} | {extra, term()}, Receiver :: no_receiver | {Tag, Recv} | notification_delivery_info(), Tag :: term(), Recv :: pid() | atom() | MFA, MFA :: {Mod, Func, Args}, Mod :: module(), Func :: atom(), Args :: list(), Varbind :: {Variable, Value} | {Column, RowIndex, Value} | {Oid, Value}, Variable :: atom(), Column :: atom(), RowIndex :: snmp:row_index(), Oid :: snmp:oid(), Value :: term()`.
  """.
  -spec send_notification2(Agent, Notification, SendOpts) -> snmp:void().

  -doc """
  Equivalent to set_log_type/2.
  Types: `NewType :: snmp:atl_type(), OldType :: snmp:atl_type(), Reason :: term()`.
  """.
  -spec set_log_type(NewType) -> {ok, OldType} | {error, Reason}.

  -doc """
  Changes the run-time Audit Trail log type.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), NewType :: snmp:atl_type(), OldType :: snmp:atl_type(), Reason :: term()`.
  """.
  -spec set_log_type(Agent, NewType) -> {ok, OldType} | {error, Reason}.

  -doc """
  Equivalent to set_request_limit/2.
  Types: `NewLimit :: infinity | non_neg_integer(), OldLimit :: infinity | non_neg_integer(), Reason :: term()`.
  """.
  -spec set_request_limit(NewLimit) -> {ok, OldLimit} | {error, Reason}.

  -doc """
  Changes the request limit.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), NewLimit :: infinity | non_neg_integer(), OldLimit :: infinity | non_neg_integer(), Reason :: term()`.
  """.
  -spec set_request_limit(Agent, NewLimit) -> {ok, OldLimit} | {error, Reason}.

  -doc """
  Equivalent to unload_mib/2.
  Types: `Mib :: string(), Reason :: not_loaded | term()`.
  """.
  -spec unload_mib(Mib) -> ok | {error, Reason}.

  -doc """
  Unload a single Mib from an agent.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Mib :: string(), Reason :: not_loaded | term()`.
  """.
  -spec unload_mib(Agent, Mib) -> ok | {error, Reason}.

  -doc """
  Equivalent to unload_mibs/3.
  Types: `Mibs :: [MibName], MibName :: string(), Reason :: {'unload aborted at', MibName, InternalReason}, InternalReason :: not_loaded | term()`.
  """.
  -spec unload_mibs(Mibs) -> ok | {error, Reason}.

  -doc """
  Equivalent to unload_mibs/3.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Mibs :: [MibName], MibName :: string(), Reason :: {'unload aborted at', MibName, InternalReason}, InternalReason :: not_loaded | term(); (Mibs, Force) -> ok | {error, Reason} when Mibs :: [MibName], MibName :: string(), Force :: boolean(), Reason :: {'unload aborted at', MibName, InternalReason}, InternalReason :: not_loaded | term()`.
  """.
  -spec unload_mibs(Agent, Mibs) -> ok | {error, Reason}.

  -doc """
  Unload Mibs from an agent. If it cannot unload all MIBs (the default value of the Force argument is false), it will indicate where unloading was aborted.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Mibs :: [MibName], MibName :: string(), Force :: boolean(), Reason :: {'unload aborted at', MibName, InternalReason}, InternalReason :: not_loaded | term()`.
  """.
  -spec unload_mibs(Agent, Mibs, Force) -> ok | {error, Reason}.

  -doc """
  Equivalent to unregister_notification_filter/2.
  Types: `Id :: nfilter_id(), Reason :: term()`.
  """.
  -spec unregister_notification_filter(Id) -> ok | {error, Reason}.

  -doc """
  Unregister a notification filter.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Id :: nfilter_id(), Reason :: term()`.
  """.
  -spec unregister_notification_filter(Agent, Id) -> ok | {error, Reason}.

  -doc """
  Unregister a sub-agent. If the second argument is a pid, then that sub-agent will be unregistered from all trees in Agent.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), SubAgentOidOrPid :: snmp:oid() | pid(), Reason :: term()`.
  """.
  -spec unregister_subagent(Agent, SubAgentOidOrPid) -> ok | {error, Reason}.

  -doc """
  Equivalent to update_mibs_cache_age/2.
  Types: `Age :: pos_integer(), Reason :: term()`.
  """.
  -spec update_mibs_cache_age(Age) -> ok | {error, Reason}.

  -doc """
  Change the mib server cache age property.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Age :: pos_integer(), Reason :: term()`.
  """.
  -spec update_mibs_cache_age(Agent, Age) -> ok | {error, Reason}.

  -doc """
  Equivalent to update_mibs_cache_gclimit/2.
  Types: `GcLimit :: pos_integer(), Reason :: term()`.
  """.
  -spec update_mibs_cache_gclimit(GcLimit) -> ok | {error, Reason}.

  -doc """
  Change the mib server cache gclimit property.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), GcLimit :: pos_integer(), Reason :: term()`.
  """.
  -spec update_mibs_cache_gclimit(Agent, GcLimit) -> ok | {error, Reason}.

  -doc """
  Sets 'verbosity' for the indicated process(s):
  Types: `Target :: all | LogicalName | PidOrAgentName, LogicalName :: net_if | note_store | mib_server | symbolic_store | local_db, PidOrAgentName :: pid() | master_agent | atom(), Verbosity :: SNMPVerb | SubAgent, SNMPVerb :: snmp:verbosity(), SubAgent :: {subagents, snmp:verbosity()}`.
  """.
  -spec verbosity(Target, Verbosity) -> snmp:void().

  -doc """
  Equivalent to whereis_mib/2.
  Types: `MibName :: atom(), MibFile :: string(), Reason :: term()`.
  """.
  -spec whereis_mib(MibName) -> {ok, MibFile} | {error, Reason}.

  -doc """
  Get the full path to the (compiled) mib-file.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), MibName :: atom(), MibFile :: string(), Reason :: term()`.
  """.
  -spec whereis_mib(Agent, MibName) -> {ok, MibFile} | {error, Reason}.

  -doc """
  Retrieve all alias-names known to the agent.
  Types: `AliasNames :: [AliasName], AliasName :: atom()`.
  """.
  -spec which_aliasnames() -> AliasNames.

  -doc """
  Equivalent to which_mibs/1.
  Types: `Mibs :: [{MibName, MibFile}], MibName :: atom(), MibFile :: string()`.
  """.
  -spec which_mibs() -> Mibs.

  -doc """
  Retrieve the list of all the mibs loaded into this agent. Default is the master agent.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Mibs :: [{MibName, MibFile}], MibName :: atom(), MibFile :: string()`.
  """.
  -spec which_mibs(Agent) -> Mibs.

  -doc """
  Equivalent to which_mibs_cache_size/1.
  Types: `Size :: non_neg_integer(), Reason :: term()`.
  """.
  -spec which_mibs_cache_size() -> {ok, Size} | {error, Reason}.

  -doc """
  Retrieve the size of the mib server cache.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Size :: non_neg_integer(), Reason :: term()`.
  """.
  -spec which_mibs_cache_size(Agent) -> {ok, Size} | {error, Reason}.

  -doc """
  Equivalent to which_notification_filter/1.
  Types: `Filters :: [FilterId], FilterId :: nfilter_id()`.
  """.
  -spec which_notification_filter() -> Filters.

  -doc """
  List all notification filters in an agent.
  Types: `Agent :: pid() | AgentName, AgentName :: atom(), Filters :: [FilterId], FilterId :: nfilter_id()`.
  """.
  -spec which_notification_filter(Agent) -> Filters.

  -doc """
  Retrieve all notifications (and traps) known to the agent.
  Types: `Notifications :: [{Name, MibName, Info}], Name :: atom(), MibName :: atom(), Info :: term()`.
  """.
  -spec which_notifications() -> Notifications.

  -doc """
  Retrieve all tables known to the agent.
  Types: `Tables :: [Table], Table :: atom()`.
  """.
  -spec which_tables() -> Tables.

  -doc """
  Retrieve all configured transports.
  Types: `Transports :: [Transport], Transport :: {TDomain, TAddress} | {TDomain, TAddress, Kind}, TDomain :: snmp:tdomain(), TAddress :: {IpAddr, IpPort}, IpAddr :: inet:ip_address(), IpPort :: inet:port_number(), Kind :: transport_kind()`.
  """.
  -spec which_transports() -> Transports.

  -doc """
  Retrieve all variables known to the agent.
  Types: `Variables :: [Variable], Variable :: atom()`.
  """.
  -spec which_variables() -> Variables.
