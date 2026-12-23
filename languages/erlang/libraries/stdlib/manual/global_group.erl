-doc """
Erlang/OTP kernel module. Call its exports as `global_group:Function(Args)`.
""".
-module(global_group).

  -doc """
  Returns a tuple containing the name of the global group that the local node belongs to, and the list of all other known group names.
  Types: `GroupName :: group_name(), GroupNames :: [GroupName]`.
  """.
  -spec global_groups() -> {GroupName, GroupNames} | undefined.

  -doc """
  Returns a list containing information about the global groups. Each list element is a tuple. The order of the tuples is undefined.
  """.
  -spec info() -> [info_item()].

  -doc """
  Alter the calling process' subscription of node status change messages.
  Types: `Flag :: boolean()`.
  """.
  -spec monitor_nodes(Flag) -> ok.

  -doc """
  Returns the names of all group nodes, regardless of their current status.
  Types: `Nodes :: [Node :: node()]`.
  """.
  -spec own_nodes() -> Nodes.

  -doc """
  Returns a list of all names that are globally registered on the specified node or in the specified global group.
  Types: `Where :: where(), Names :: [Name :: name()]`.
  """.
  -spec registered_names(Where) -> Names.

  -doc """
  Sends Msg to the pid represented by the globally registered name Name.
  Types: `Name :: name(), Msg :: term()`.
  """.
  -spec send(Name, Msg) -> pid() | {badarg, {Name, Msg}}.

  -doc """
  Equivalent to send(Name, Msg) except that he search is limited to the node or global group specified by Where.
  Types: `Where :: where(), Name :: name(), Msg :: term()`.
  """.
  -spec send(Where, Name, Msg) -> pid() | {badarg, {Name, Msg}}.

  -doc """
  Synchronizes the group nodes, that is, the global name servers on the group nodes. Also checks the names globally registered in the current global group and unregisters them on any known node not part of the group.
  """.
  -spec sync() -> ok.

  -doc """
  Searched for Name in any global group.
  Types: `Name :: name()`.
  """.
  -spec whereis_name(Name) -> pid() | undefined.

  -doc """
  Equivalent to whereis_name(Name) except that he search is limited to the node or global group specified by Where.
  Types: `Where :: where(), Name :: name()`.
  """.
  -spec whereis_name(Where, Name) -> pid() | undefined.
