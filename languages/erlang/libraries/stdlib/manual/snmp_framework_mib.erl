-doc """
Erlang/OTP snmp module. Call its exports as `snmp_framework_mib:Function(Args)`.
""".
-module(snmp_framework_mib).

  -doc """
  Adds a context to the agent config. Equivalent to one line in the context.conf file.
  Types: `Ctx :: string(), Key :: term(), Reason :: term()`.
  """.
  -spec add_context(Ctx) -> {ok, Key} | {error, Reason}.

  -doc """
  This function is called from the supervisor at system start-up.
  Types: `ConfDir :: string()`.
  """.
  -spec configure(ConfDir) -> snmp:void().

  -doc """
  Delete a context from the agent config.
  Types: `Key :: term(), Reason :: term()`.
  """.
  -spec delete_context(Key) -> ok | {error, Reason}.

  -doc """
  This function is called from the supervisor at system start-up.
  """.
  -spec init() -> snmp:void().
