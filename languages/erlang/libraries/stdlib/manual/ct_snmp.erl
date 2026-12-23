-doc """
Erlang/OTP common_test module. Call its exports as `ct_snmp:Function(Args)`.
""".
-module(ct_snmp).

  -doc """
  Issues a synchronous SNMP get next request.
  Types: `Agent :: agent_name(), Oids :: oids(), MgrAgentConfName :: atom(), SnmpReply :: snmpreply()`.
  """.
  -spec get_next_values(Agent, Oids, MgrAgentConfName) -> SnmpReply.

  -doc """
  Issues a synchronous SNMP get request.
  Types: `Agent :: agent_name(), Oids :: oids(), MgrAgentConfName :: atom(), SnmpReply :: snmpreply()`.
  """.
  -spec get_values(Agent, Oids, MgrAgentConfName) -> SnmpReply.

  -doc """
  Loads the MIBs into agent snmp_master_agent.
  Types: `Mibs :: [MibName], MibName :: string(), Reason :: {'load aborted at', MibName, InternalReason}, InternalReason :: already_loaded | term()`.
  """.
  -spec load_mibs(Mibs) -> ok | {error, Reason}.

  -doc """
  Explicitly instructs the manager to handle this agent. Corresponds to making an entry in agents.conf.
  Types: `MgrAgentConfName :: atom(), ManagedAgents :: [{AgentName, [Uid | AgentIp | AgentUdpPort | AgentConf]}], AgentName :: agent_name(), Uid :: snmpm:user_id(), AgentIp :: agent_ip(), AgentUdpPort :: inet:port_number(), AgentConf :: [agent_config()], Reason :: term()`.
  """.
  -spec register_agents(MgrAgentConfName, ManagedAgents) -> ok | {error, Reason}.

  -doc """
  Registers the manager entity (=user) responsible for specific agent(s). Corresponds to making an entry in users.conf.
  Types: `MgrAgentConfName :: atom(), Users :: [{Id, [Module | Data]}], Id :: snmpm:user_id(), Module :: user_name(), Data :: user_data(), Reason :: term()`.
  """.
  -spec register_users(MgrAgentConfName, Users) -> ok | {error, Reason}.

  -doc """
  Explicitly instructs the manager to handle this USM user. Corresponds to making an entry in usm.conf.
  Types: `MgrAgentConfName :: atom(), UsmUsers :: [{UsmUserName, UsmConfig}], UsmUserName :: usm_user_name(), UsmConfig :: [usm_config()], Reason :: term()`.
  """.
  -spec register_usm_users(MgrAgentConfName, UsmUsers) -> ok | {error, Reason}.

  -doc """
  Returns a list of all successful set requests performed in the test case in reverse order. The list contains the involved user and agent, the value before set, and the new value. This is intended to simplify the cleanup in function end_per_testcase, that is, the undoing of the set requests and their possible side-effects.
  Types: `Config :: proplists:proplist(), Agent :: agent_name(), OldVarsAndVals :: varsandvals(), NewVarsAndVals :: varsandvals()`.
  """.
  -spec set_info(Config) -> [{Agent, OldVarsAndVals, NewVarsAndVals}].

  -doc """
  Issues a synchronous SNMP set request.
  Types: `Agent :: agent_name(), VarsAndVals :: varsandvals(), MgrAgentConfName :: atom(), Config :: proplists:proplist(), SnmpReply :: snmpreply()`.
  """.
  -spec set_values(Agent, VarsAndVals, MgrAgentConfName, Config) -> SnmpReply.

  -doc """
  Equivalent to start(Config, MgrAgentConfName, undefined).
  Types: `Config :: proplists:proplist(), MgrAgentConfName :: atom(), Reason :: term()`.
  """.
  -spec start(Config, MgrAgentConfName) -> ok | {error, Reason}.

  -doc """
  Starts an SNMP manager and/or agent. In the manager case, registrations of users and agents, as specified by the configuration MgrAgentConfName, are performed. When using SNMPv3, called USM users are also registered. Users, usm_users, and managed agents can also be registered later using ct_snmp:register_users/2, ct_snmp:register_agents/2, and ct_snmp:register_usm_users/2.
  Types: `Config :: proplists:proplist(), MgrAgentConfName :: atom(), SnmpAppConfName :: atom(), Reason :: term()`.
  """.
  -spec start(Config, MgrAgentConfName, SnmpAppConfName) -> ok | {error, Reason}.

  -doc """
  Stops the SNMP manager and/or agent, and removes all files created.
  Types: `Config :: proplists:proplist()`.
  """.
  -spec stop(Config) -> ok.

  -doc """
  Unloads the MIBs from agent snmp_master_agent.
  Types: `Mibs :: [MibName], MibName :: string(), Reason :: {'unload aborted at', MibName, InternalReason}, InternalReason :: not_loaded | term()`.
  """.
  -spec unload_mibs(Mibs) -> ok | {error, Reason}.

  -doc """
  Unregisters all managed agents.
  Types: `MgrAgentConfName :: atom()`.
  """.
  -spec unregister_agents(MgrAgentConfName) -> ok.

  -doc """
  Unregisters the specified managed agents.
  Types: `MgrAgentConfName :: atom(), ManagedAgents :: [agent_name()]`.
  """.
  -spec unregister_agents(MgrAgentConfName, ManagedAgents) -> ok.

  -doc """
  Unregisters all users.
  Types: `MgrAgentConfName :: atom()`.
  """.
  -spec unregister_users(MgrAgentConfName) -> ok.

  -doc """
  Unregisters the specified users.
  Types: `MgrAgentConfName :: atom(), Users :: [snmpm:user_id()]`.
  """.
  -spec unregister_users(MgrAgentConfName, Users) -> ok.

  -doc """
  Unregisters all USM users.
  Types: `MgrAgentConfName :: atom()`.
  """.
  -spec unregister_usm_users(MgrAgentConfName) -> ok.

  -doc """
  Unregisters the specified USM users.
  Types: `MgrAgentConfName :: atom(), UsmUsers :: [usm_user_name()]`.
  """.
  -spec unregister_usm_users(MgrAgentConfName, UsmUsers) -> ok.
