-doc """
Erlang/OTP snmp module. Call its exports as `snmp_view_based_acm_mib:Function(Args)`.
""".
-module(snmp_view_based_acm_mib).

  -doc """
  Adds a access definition to the agent config. Equivalent to one vacmAccess-line in the vacm.conf file.
  Types: `GroupName :: group_name(), Prefix :: context_prefix(), SecModel :: snmp_framework_mib:security_model(), SecLevel :: snmp_framework_mib:security_level(), Match :: context_match(), RV :: access_read_view_name(), WV :: access_write_view_name(), NV :: access_notify_view_name(), Key :: term(), Reason :: term()`.
  """.
  -spec add_access(GroupName, Prefix, SecModel, SecLevel, Match, RV, WV, NV) -> {ok, Key} | {error, Reason}.

  -doc """
  Adds a security to group definition to the agent config. Equivalent to one vacmSecurityToGroup-line in the vacm.conf file.
  Types: `SecModel :: snmp_framework_mib:security_model(), SecName :: security_name(), GroupName :: group_name(), Key :: term(), Reason :: term()`.
  """.
  -spec add_sec2group(SecModel, SecName, GroupName) -> {ok, Key} | {error, Reason}.

  -doc """
  Adds a view tree family definition to the agent config. Equivalent to one vacmViewTreeFamily-line in the vacm.conf file.
  Types: `ViewName :: view_name(), SubTree :: snmp:oid(), Status :: view_type(), Mask :: null | view_mask(), Key :: term(), Reason :: term()`.
  """.
  -spec add_view_tree_fam(ViewName, SubTree, Status, Mask) -> {ok, Key} | {error, Reason}.

  -doc """
  This function is called from the supervisor at system start-up.
  Types: `ConfDir :: string()`.
  """.
  -spec configure(ConfDir) -> snmp:void().

  -doc """
  Delete a access definition from the agent config.
  Types: `Key :: term(), Reason :: term()`.
  """.
  -spec delete_access(Key) -> ok | {error, Reason}.

  -doc """
  Delete a security to group definition from the agent config.
  Types: `Key :: term(), Reason :: term()`.
  """.
  -spec delete_sec2group(Key) -> ok | {error, Reason}.

  -doc """
  Delete a view tree family definition from the agent config.
  Types: `Key :: term(), Reason :: term()`.
  """.
  -spec delete_view_tree_fam(Key) -> ok | {error, Reason}.

  -doc """
  Inserts all data in the configuration files into the database and destroys all old data, including the rows with StorageType nonVolatile. The rows created from the configuration file will have StorageType nonVolatile.
  Types: `ConfDir :: string()`.
  """.
  -spec reconfigure(ConfDir) -> snmp:void().
