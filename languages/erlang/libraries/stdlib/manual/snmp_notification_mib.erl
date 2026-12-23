-doc """
Erlang/OTP snmp module. Call its exports as `snmp_notification_mib:Function(Args)`.
""".
-module(snmp_notification_mib).

  -doc """
  Adds a notify definition to the agent config. Equivalent to one line in the notify.conf file.
  Types: `Name :: notify_name(), Tag :: notify_tag(), Type :: notify_type(), Key :: term(), Reason :: term()`.
  """.
  -spec add_notify(Name, Tag, Type) -> {ok, Key} | {error, Reason}.

  -doc """
  This function is called from the supervisor at system start-up.
  Types: `ConfDir :: string()`.
  """.
  -spec configure(ConfDir) -> snmp:void().

  -doc """
  Delete a notify definition from the agent config.
  Types: `Key :: term(), Reason :: term()`.
  """.
  -spec delete_notify(Key) -> ok | {error, Reason}.

  -doc """
  Inserts all data in the configuration files into the database and destroys all old data, including the rows with StorageType nonVolatile. The rows created from the configuration file will have StorageType nonVolatile.
  Types: `ConfDir :: string()`.
  """.
  -spec reconfigure(ConfDir) -> snmp:void().
