-doc """
Erlang/OTP snmp module. Call its exports as `snmpa_supervisor:Function(Args)`.
""".
-module(snmpa_supervisor).

  -doc """
  Starts a supervisor for the SNMP agent system. The supervisor starts all involved SNMP processes, including the master agent. Sub-agents should be started by calling start_subagent/3.
  Types: `Opts :: [Opt], Opt :: {db_dir, string()} | {config, ConfOpts} | {atom(), term()}, ConfOpts :: [ConfOpt], ConfOpt :: {dir, string()} | {atom(), term()}, Pid :: pid(), Reason :: {already_started, Pid} | term()`.
  """.
  -spec start_master_sup(Opts) -> {ok, Pid} | {error, Reason}.

  -doc """
  Starts a sub-agent on the node where the function is called. The snmpa_supervisor must be running.
  Types: `ParentAgent :: pid(), Subtree :: snmp:oid(), Mibs :: [MibName], MibName :: string(), Pid :: pid(), Reason :: term()`.
  """.
  -spec start_sub_agent(ParentAgent, Subtree, Mibs) -> {ok, Pid} | {error, Reason}.

  -doc """
  Starts a supervisor for the SNMP agent system without a master agent. The supervisor starts all involved SNMP agent processes, but no agent processes. Sub-agents should be started by calling start_sub_agent/3.
  Types: `Opts :: [Opt], Opt :: {db_dir, snmp:dir()} | {atom(), term()}, Pid :: pid(), Reason :: {already_started, Pid} | term()`.
  """.
  -spec start_sub_sup(Opts) -> {ok, Pid} | {error, Reason}.

  -doc """
  Stops the sub-agent on the node where the function is called. The snmpa_supervisor must be running.
  Types: `SubAgentPid :: pid()`.
  """.
  -spec stop_sub_agent(SubAgentPid) -> ok | no_such_child.
