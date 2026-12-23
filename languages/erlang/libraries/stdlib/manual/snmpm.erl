-doc """
Erlang/OTP snmp module. Call its exports as `snmpm:Function(Args)`.
""".
-module(snmpm).

  -doc """
  Retrieve agent config.
  Types: `TargetName :: target_name(), Item :: agent_config_item(), Value :: term(), Reason :: term()`.
  """.
  -spec agent_info(TargetName, Item) -> {ok, Value} | {error, Reason}.

  -doc """
  Equivalent to async_get2/4.
  Types: `UserId :: user_id(), TargetName :: target_name(), Oids :: [snmp:oid()], ReqId :: request_id(), Reason :: term()`.
  """.
  -spec async_get2(UserId, TargetName, Oids) -> {ok, ReqId} | {error, Reason}.

  -doc """
  Asynchronous get-request.
  Types: `UserId :: user_id(), TargetName :: target_name(), Oids :: [snmp:oid()], SendOpts :: [SendOpt], SendOpt :: {context, snmp:context_name()} | {timeout, pos_integer()} | {community, snmp:community()} | {sec_model, snmp:sec_model()} | {sec_name, snmp:sec_name()} | {sec_level, snmp:sec_level()} | {max_message_size, snmp:mms()} | {extra, term()}, ReqId :: request_id(), Reason :: term()`.
  """.
  -spec async_get2(UserId, TargetName, Oids, SendOpts) -> {ok, ReqId} | {error, Reason}.

  -doc """
  Equivalent to async_get_bulk2/6.
  Types: `UserId :: user_id(), TargetName :: target_name(), NonRep :: non_neg_integer(), MaxRep :: non_neg_integer(), Oids :: [snmp:oid()], ReqId :: request_id(), Reason :: term()`.
  """.
  -spec async_get_bulk2(UserId, TargetName, NonRep, MaxRep, Oids) -> {ok, ReqId} | {error, Reason}.

  -doc """
  Asynchronous get-bulk-request (See RFC1905).
  Types: `UserId :: user_id(), TargetName :: target_name(), NonRep :: non_neg_integer(), MaxRep :: non_neg_integer(), Oids :: [snmp:oid()], SendOpts :: [SendOpt], SendOpt :: {context, snmp:context_name()} | {timeout, pos_integer()} | {community, snmp:community()} | {sec_model, snmp:sec_model()} | {sec_name, snmp:sec_name()} | {sec_level, snmp:sec_level()} | {max_message_size, snmp:mms()} | {extra, term()}, ReqId :: request_id(), Reason :: term()`.
  """.
  -spec async_get_bulk2(UserId, TargetName, NonRep, MaxRep, Oids, SendOpts) -> {ok, ReqId} | {error, Reason}.

  -doc """
  Equivalent to async_get_next2/4.
  Types: `UserId :: user_id(), TargetName :: target_name(), Oids :: [snmp:oid()], ReqId :: request_id(), Reason :: term()`.
  """.
  -spec async_get_next2(UserId, TargetName, Oids) -> {ok, ReqId} | {error, Reason}.

  -doc """
  Asynchronous get-next-request.
  Types: `UserId :: user_id(), TargetName :: target_name(), Oids :: [snmp:oid()], SendOpts :: [SendOpt], SendOpt :: {context, snmp:context_name()} | {timeout, pos_integer()} | {community, snmp:community()} | {sec_model, snmp:sec_model()} | {sec_name, snmp:sec_name()} | {sec_level, snmp:sec_level()} | {max_message_size, snmp:mms()} | {extra, term()}, ReqId :: request_id(), Reason :: term()`.
  """.
  -spec async_get_next2(UserId, TargetName, Oids, SendOpts) -> {ok, ReqId} | {error, Reason}.

  -doc """
  Equivalent to async_set2/4.
  Types: `UserId :: user_id(), TargetName :: target_name(), VarsAndVals :: [var_and_val()], ReqId :: request_id(), Reason :: term()`.
  """.
  -spec async_set2(UserId, TargetName, VarsAndVals) -> {ok, ReqId} | {error, Reason}.

  -doc """
  Asynchronous set-request.
  Types: `UserId :: user_id(), TargetName :: target_name(), VarsAndVals :: [var_and_val()], SendOpts :: [SendOpt], SendOpt :: {context, snmp:context_name()} | {timeout, pos_integer()} | {community, snmp:community()} | {sec_model, snmp:sec_model()} | {sec_name, snmp:sec_name()} | {sec_level, snmp:sec_level()} | {max_message_size, snmp:mms()} | {extra, term()}, ReqId :: request_id(), Reason :: term()`.
  """.
  -spec async_set2(UserId, TargetName, VarsAndVals, SendOpts) -> {ok, ReqId} | {error, Reason}.

  -doc """
  Backup persistent data handled by the manager.
  Types: `BackupDir :: snmp:dir(), Reason :: term()`.
  """.
  -spec backup(BackupDir) -> ok | {error, Reason}.

  -doc """
  Cancel a previous asynchronous request.
  Types: `UserId :: user_id(), ReqId :: request_id(), Reason :: term()`.
  """.
  -spec cancel_async_request(UserId, ReqId) -> ok | {error, Reason}.

  -doc """
  Cancel a previous request to be notified of SNMP manager start.
  Types: `Pid :: pid()`.
  """.
  -spec cancel_notify_started(Pid) -> snmp:void().

  -doc """
  Changes the log size of the Audit Trail Log. The application must be configured to use the audit trail log function. Please refer to disk_log(3) in Kernel Reference Manual for a description of how to change the log size.
  Types: `NewSize :: snmp:log_size(), Reason :: term()`.
  """.
  -spec change_log_size(NewSize) -> ok | {error, Reason}.

  -doc """
  Turn off monitoring of the SNMP manager.
  Types: `Ref :: reference()`.
  """.
  -spec demonitor(Ref) -> true.

  -doc """
  Equivalent to format_reason/2.
  Types: `Reason :: term(), FReason :: string()`.
  """.
  -spec format_reason(Reason) -> FReason.

  -doc """
  This utility function is used to create a formatted (pretty printable) string of the error reason received from either:
  Types: `Prefix :: non_neg_integer() | string(), Reason :: term(), FReason :: string()`.
  """.
  -spec format_reason(Prefix, Reason) -> FReason.

  -doc """
  Returns a list (a dictionary) containing information about the manager. Information includes statistics counters, miscellaneous info about each process (e.g. memory allocation), and so on.
  Types: `Key :: atom(), Value :: term()`.
  """.
  -spec info() -> [{Key, Value}].

  -doc """
  Load a Mib into the manager. The MibName is the name of the Mib, including the path to where the compiled mib is found. For example,
  Types: `MibName :: snmp:mib_name(), Reason :: term()`.
  """.
  -spec load_mib(MibName) -> ok | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: snmp:dir(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: snmp:dir(), Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], LogName :: string(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], LogName :: string(), Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName, LogFile) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName, LogFile, Start) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Start :: null | snmp:log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | snmp:log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName, LogFile, Start, Stop) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Start :: null | snmp:log_time(), Stop :: null | snmp:log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile, Block, Start) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Converts an Audit Trail Log to a readable format and prints it on stdio. LogName defaults to "snmpm_log". LogFile defaults to "snmpm.log".
  Types: `LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | snmp:log_time(), Stop :: null | snmp:log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile, Block, Start, Stop) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_txt/8.
  """.
  -spec log_to_txt(LogDir :: snmp:dir()) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  """.
  -spec log_to_txt(LogDir :: snmp:dir(), Block :: boolean()) -> snmp:void(); (LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()]) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  """.
  -spec log_to_txt(LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], Block :: boolean()) -> snmp:void(); (LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename()) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  """.
  -spec log_to_txt(LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), Block :: boolean()) -> snmp:void(); (LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string()) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  """.
  -spec log_to_txt(LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), Block :: boolean()) -> snmp:void(); (LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string()) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  """.
  -spec log_to_txt(LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string(), Block :: boolean()) -> snmp:void(); (LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string(), Start :: null | snmp:log_time()) -> snmp:void().

  -doc """
  Equivalent to log_to_txt/8.
  """.
  -spec log_to_txt(LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | snmp:log_time()) -> snmp:void(); (LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string(), Start :: null | snmp:log_time(), Stop :: null | snmp:log_time()) -> snmp:void().

  -doc """
  Converts an Audit Trail Log to a readable text file. OutFile defaults to "./snmpm_log.txt". LogName defaults to "snmpm_log". LogFile defaults to "snmpm.log".
  """.
  -spec log_to_txt(LogDir :: snmp:dir(), Mibs :: [snmp:mib_name()], OutFile :: file:filename(), LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: snmp:log_time(), Stop :: snmp:log_time()) -> snmp:void().

  -doc """
  Monitor the SNMP manager. In case of a crash, the calling (monitoring) process will get a 'DOWN' message (see the erlang module for more info).
  Types: `MRef :: reference()`.
  """.
  -spec monitor() -> MRef.

  -doc """
  Transform a alias-name to its oid.
  Types: `AliasName :: atom(), OIDs :: [snmp:oid()], Reason :: term()`.
  """.
  -spec name_to_oid(AliasName) -> {ok, OIDs} | {error, Reason}.

  -doc """
  Request a notification (message) when the SNMP manager has started.
  Types: `Timeout :: non_neg_integer(), Pid :: pid(); (Args) -> Pid when Args :: map(), Pid :: pid()`.
  """.
  -spec notify_started(Timeout) -> Pid.

  -doc """
  Transform a oid to its aliasname.
  Types: `OID :: snmp:oid(), AliasName :: atom(), Reason :: term()`.
  """.
  -spec oid_to_name(OID) -> {ok, AliasName} | {error, Reason}.

  -doc """
  Retrieve the type (asn1 bertype) of an oid.
  Types: `OID :: snmp:oid(), Type :: atom(), Reason :: term()`.
  """.
  -spec oid_to_type(OID) -> {ok, Type} | {error, Reason}.

  -doc """
  Explicitly instruct the manager to handle this agent, with UserId as the responsible user.
  Types: `UserId :: user_id(), TargetName :: target_name(), Config :: [ConfigEntry], ConfigEntry :: {Item, Value}, Item :: agent_config_item(), Value :: term(), Reason :: term()`.
  """.
  -spec register_agent(UserId, TargetName, Config) -> ok | {error, Reason}.

  -doc """
  Equivalent to register_user/4.
  Types: `UserId :: user_id(), Module :: snmpm_user(), Data :: term(), Reason :: term()`.
  """.
  -spec register_user(UserId, Module, Data) -> ok | {error, Reason}.

  -doc """
  Register the manager entity (=user) responsible for specific agent(s).
  Types: `UserId :: user_id(), Module :: snmpm_user(), Data :: term(), DefaultAgentConfig :: [DefaultConfigEntry], DefaultConfigEntry :: {Item, Value}, Item :: agent_config_item(), Value :: term(), Reason :: term()`.
  """.
  -spec register_user(UserId, Module, Data, DefaultAgentConfig) -> ok | {error, Reason}.

  -doc """
  Equivalent to register_user_monitor/4.
  Types: `UserId :: user_id(), Module :: snmpm_user(), Data :: term(), Reason :: term()`.
  """.
  -spec register_user_monitor(UserId, Module, Data) -> ok | {error, Reason}.

  -doc """
  Register the monitored manager entity (=user) responsible for specific agent(s).
  Types: `UserId :: user_id(), Module :: snmpm_user(), Data :: term(), DefaultAgentConfig :: [DefaultConfigEntry], DefaultConfigEntry :: {Item, Value}, Item :: agent_config_item(), Value :: term(), Reason :: term()`.
  """.
  -spec register_user_monitor(UserId, Module, Data, DefaultAgentConfig) -> ok | {error, Reason}.

  -doc """
  Explicitly instruct the manager to handle this USM user. Note that there is an alternate way to do the same thing: Add the usm user to the manager config files (see usm.conf).
  Types: `EngineID :: snmp:engine_id(), UserName :: snmp:usm_name(), Config :: [ConfigEntry], ConfigEntry :: {Item, Value}, Item :: usm_config_item(), Value :: term(), Reason :: term()`.
  """.
  -spec register_usm_user(EngineID, UserName, Config) -> ok | {error, Reason}.

  -doc """
  Restart the indicated process (What). Note that its not without risk to restart a process, and should therefore be used with care.
  Types: `What :: net_if`.
  """.
  -spec restart(What) -> snmp:void().

  -doc """
  Changes the run-time Audit Trail log type.
  Types: `NewType :: snmp:atl_type(), OldType :: snmp:atl_type(), Reason :: term()`.
  """.
  -spec set_log_type(NewType) -> {ok, OldType} | {error, Reason}.

  -doc """
  Equivalent to sync_get2/4.
  Types: `UserId :: user_id(), TargetName :: target_name(), Oids :: [snmp:oid()], SnmpReply :: snmp_reply(), Remaining :: non_neg_integer(), Reason :: {send_failed, ReqId, ActualReason} | {invalid_sec_info, SecInfo, SnmpInfo} | term(), ReqId :: request_id(), ActualReason :: term(), SecInfo :: {SecTag, ExpectedValue, ReceivedValue}, SecTag :: atom(), ExpectedValue :: term(), ReceivedValue :: term(), SnmpInfo :: term()`.
  """.
  -spec sync_get2(UserId, TargetName, Oids) -> {ok, SnmpReply, Remaining} | {error, Reason}.

  -doc """
  Synchronous get-request.
  Types: `UserId :: user_id(), TargetName :: target_name(), Oids :: [snmp:oid()], SendOpts :: [SendOpt], SendOpt :: {context, snmp:context_name()} | {timeout, pos_integer()} | {community, snmp:community()} | {sec_model, snmp:sec_model()} | {sec_name, snmp:sec_name()} | {sec_level, snmp:sec_level()} | {max_message_size, snmp:mms()} | {extra, term()}, SnmpReply :: snmp_reply(), Remaining :: non_neg_integer(), Reason :: {send_failed, ReqId, ActualReason} | {invalid_sec_info, SecInfo, SnmpInfo} | term(), ReqId :: request_id(), ActualReason :: term(), SecInfo :: {SecTag, ExpectedValue, ReceivedValue}, SecTag :: atom(), ExpectedValue :: term(), ReceivedValue :: term(), SnmpInfo :: term()`.
  """.
  -spec sync_get2(UserId, TargetName, Oids, SendOpts) -> {ok, SnmpReply, Remaining} | {error, Reason}.

  -doc """
  Equivalent to sync_get_bulk2/6.
  Types: `UserId :: user_id(), TargetName :: target_name(), NonRep :: non_neg_integer(), MaxRep :: non_neg_integer(), Oids :: [snmp:oid()], SnmpReply :: snmp_reply(), Remaining :: non_neg_integer(), Reason :: {send_failed, ReqId, ActualReason} | {invalid_sec_info, SecInfo, SnmpInfo} | term(), ReqId :: request_id(), ActualReason :: term(), SecInfo :: {SecTag, ExpectedValue, ReceivedValue}, SecTag :: atom(), ExpectedValue :: term(), ReceivedValue :: term(), SnmpInfo :: term()`.
  """.
  -spec sync_get_bulk2(UserId, TargetName, NonRep, MaxRep, Oids) -> {ok, SnmpReply, Remaining} | {error, Reason}.

  -doc """
  Synchronous get-bulk-request (See RFC1905).
  Types: `UserId :: user_id(), TargetName :: target_name(), NonRep :: non_neg_integer(), MaxRep :: non_neg_integer(), Oids :: [snmp:oid()], SendOpts :: [SendOpt], SendOpt :: {context, snmp:context_name()} | {timeout, pos_integer()} | {community, snmp:community()} | {sec_model, snmp:sec_model()} | {sec_name, snmp:sec_name()} | {sec_level, snmp:sec_level()} | {max_message_size, snmp:mms()} | {extra, term()}, ReqId :: request_id(), SnmpReply :: snmp_reply(), Remaining :: non_neg_integer(), Reason :: {send_failed, ReqId, ActualReason} | {invalid_sec_info, SecInfo, SnmpInfo} | term(), ReqId :: request_id(), ActualReason :: term(), SecInfo :: {SecTag, ExpectedValue, ReceivedValue}, SecTag :: atom(), ExpectedValue :: term(), ReceivedValue :: term(), SnmpInfo :: term()`.
  """.
  -spec sync_get_bulk2(UserId, TargetName, NonRep, MaxRep, Oids, SendOpts) -> {ok, SnmpReply, Remaining} | {error, Reason}.

  -doc """
  Equivalent to sync_get_next2/4.
  Types: `UserId :: user_id(), TargetName :: target_name(), Oids :: [snmp:oid()], SnmpReply :: snmp_reply(), Remaining :: non_neg_integer(), Reason :: {send_failed, ReqId, ActualReason} | {invalid_sec_info, SecInfo, SnmpInfo} | term(), ReqId :: request_id(), ActualReason :: term(), SecInfo :: {SecTag, ExpectedValue, ReceivedValue}, SecTag :: atom(), ExpectedValue :: term(), ReceivedValue :: term(), SnmpInfo :: term()`.
  """.
  -spec sync_get_next2(UserId, TargetName, Oids) -> {ok, SnmpReply, Remaining} | {error, Reason}.

  -doc """
  Synchronous get-next-request.
  Types: `UserId :: user_id(), TargetName :: target_name(), Oids :: [snmp:oid()], SendOpts :: [SendOpt], SendOpt :: {context, snmp:context_name()} | {timeout, pos_integer()} | {community, snmp:community()} | {sec_model, snmp:sec_model()} | {sec_name, snmp:sec_name()} | {sec_level, snmp:sec_level()} | {max_message_size, snmp:mms()} | {extra, term()}, SnmpReply :: snmp_reply(), Remaining :: non_neg_integer(), Reason :: {send_failed, ReqId, ActualReason} | {invalid_sec_info, SecInfo, SnmpInfo} | term(), ReqId :: request_id(), ActualReason :: term(), SecInfo :: {SecTag, ExpectedValue, ReceivedValue}, SecTag :: atom(), ExpectedValue :: term(), ReceivedValue :: term(), SnmpInfo :: term()`.
  """.
  -spec sync_get_next2(UserId, TargetName, Oids, SendOpts) -> {ok, SnmpReply, Remaining} | {error, Reason}.

  -doc """
  Equivalent to sync_set2/4.
  Types: `UserId :: user_id(), TargetName :: target_name(), VarsAndVals :: [var_and_val()], SnmpReply :: snmp_reply(), Remaining :: non_neg_integer(), Reason :: {send_failed, ReqId, ActualReason} | {invalid_sec_info, SecInfo, SnmpInfo} | term(), ReqId :: request_id(), ActualReason :: term(), SecInfo :: {SecTag, ExpectedValue, ReceivedValue}, SecTag :: atom(), ExpectedValue :: term(), ReceivedValue :: term(), SnmpInfo :: term()`.
  """.
  -spec sync_set2(UserId, TargetName, VarsAndVals) -> {ok, SnmpReply, Remaining} | {error, Reason}.

  -doc """
  Synchronous set-request.
  Types: `UserId :: user_id(), TargetName :: target_name(), VarsAndVals :: [var_and_val()], SendOpts :: [SendOpt], SendOpt :: {context, snmp:context_name()} | {timeout, pos_integer()} | {community, snmp:community()} | {sec_model, snmp:sec_model()} | {sec_name, snmp:sec_name()} | {sec_level, snmp:sec_level()} | {max_message_size, snmp:mms()} | {extra, term()}, SnmpReply :: snmp_reply(), Remaining :: non_neg_integer(), Reason :: {send_failed, ReqId, ActualReason} | {invalid_sec_info, SecInfo, SnmpInfo} | term(), ReqId :: request_id(), ActualReason :: term(), SecInfo :: {SecTag, ExpectedValue, ReceivedValue}, SecTag :: atom(), ExpectedValue :: term(), ReceivedValue :: term(), SnmpInfo :: term()`.
  """.
  -spec sync_set2(UserId, TargetName, VarsAndVals, SendOpts) -> {ok, SnmpReply, Remaining} | {error, Reason}.

  -doc """
  Unload a Mib from the manager. The MibName is the name of the Mib, including the path to where the compiled mib is found. For example,
  Types: `MibName :: snmp:mib_name(), Reason :: term()`.
  """.
  -spec unload_mib(MibName) -> ok | {error, Reason}.

  -doc """
  Unregister the agent.
  Types: `UserId :: user_id(), TargetName :: target_name(), Reason :: term()`.
  """.
  -spec unregister_agent(UserId, TargetName) -> ok | {error, Reason}.

  -doc """
  Unregister the user.
  Types: `UserId :: user_id(), Reason :: term()`.
  """.
  -spec unregister_user(UserId) -> ok | {error, Reason}.

  -doc """
  Unregister this USM user.
  Types: `EngineID :: snmp:engine_id(), UserName :: snmp:usm_name(), Reason :: term()`.
  """.
  -spec unregister_usm_user(EngineID, UserName) -> ok | {error, Reason}.

  -doc """
  Update agent config.
  Types: `UserId :: user_id(), TargetName :: target_name(), Info :: [{Item, Value}], Item :: agent_config_item(), Value :: term(), Reason :: term()`.
  """.
  -spec update_agent_info(UserId, TargetName, Info) -> ok | {error, Reason}.

  -doc """
  Update agent config.
  Types: `UserId :: user_id(), TargetName :: target_name(), Item :: agent_config_item(), Value :: term(), Reason :: term()`.
  """.
  -spec update_agent_info(UserId, TargetName, Item, Value) -> ok | {error, Reason}.

  -doc """
  Update usm user config.
  Types: `EngineID :: snmp:engine_id(), UserName :: snmp:usm_name(), Item :: usm_config_item(), Value :: term(), Reason :: term()`.
  """.
  -spec update_usm_user_info(EngineID, UserName, Item, Value) -> ok | {error, Reason}.

  -doc """
  Retrieve usm user config.
  Types: `EngineID :: snmp:engine_id(), UserName :: snmp:usm_name(), Item :: usm_config_item(), Value :: term(), Reason :: term()`.
  """.
  -spec usm_user_info(EngineID, UserName, Item) -> {ok, Value} | {error, Reason}.

  -doc """
  Sets verbosity for the designated process. For the lowest verbosity silence, nothing is printed. The higher the verbosity, the more is printed.
  Types: `Target :: config | server | net_if | note_store | all, Verbosity :: snmp:verbosity()`.
  """.
  -spec verbosity(Target, Verbosity) -> snmp:void().

  -doc """
  Equivalent to which_agents/1.
  Types: `Agents :: [target_name()]`.
  """.
  -spec which_agents() -> Agents.

  -doc """
  Get a list of all registered agents or all agents registered by a specific user.
  Types: `UserId :: user_id(), Agents :: [target_name()]`.
  """.
  -spec which_agents(UserId) -> Agents.

  -doc """
  Get a list of all the mib's loaded into the manager.
  Types: `Mibs :: [{MibName, MibFile}], MibName :: snmp:mib_name(), MibFile :: string()`.
  """.
  -spec which_mibs() -> Mibs.

  -doc """
  Get a list of the identities of all registered users.
  Types: `Users :: [user_id()]`.
  """.
  -spec which_users() -> Users.

  -doc """
  Get a list of all registered usm users.
  Types: `UsmUsers :: [{EngineID, UserName}], EngineID :: snmp:engine_id(), UserName :: snmp:usm_name()`.
  """.
  -spec which_usm_users() -> UsmUsers.

  -doc """
  Get a list of all registered usm users with engine-id EngineID.
  Types: `EngineID :: snmp:engine_id(), UsmUsers :: [UserName], UserName :: snmp:usm_name()`.
  """.
  -spec which_usm_users(EngineID) -> UsmUsers.
