-doc """
Erlang/OTP kernel module. Call its exports as `pg:Function(Args)`.
""".
-module(pg).

  -doc """
  Equivalent to demonitor(pg, Ref).
  """.
  -spec data_diff(Old :: local_data(), New :: local_data()) -> update().

  -doc """
  Equivalent to demonitor(pg, Ref).
  """.
  -spec demonitor(Ref :: reference()) -> ok | false.

  -doc """
  Unsubscribes the caller from updates (scope or group). Flushes all outstanding updates that were already in the message queue of the calling process.
  """.
  -spec demonitor(Scope :: atom(), Ref :: reference()) -> ok | false.

  -doc """
  Equivalent to get_local_members(pg, Group).
  """.
  -spec get_local_members(Group :: group()) -> [pid()].

  -doc """
  Returns all processes running on the local node in the group Group. Processes are returned in no specific order. This function is optimised for speed.
  """.
  -spec get_local_members(Scope :: atom(), Group :: group()) -> [pid()].

  -doc """
  Equivalent to get_members(pg, Group).
  """.
  -spec get_members(Group :: group()) -> [pid()].

  -doc """
  Returns all processes in the group Group. Processes are returned in no specific order. This function is optimised for speed.
  """.
  -spec get_members(Scope :: atom(), Group :: group()) -> [pid()].

  -doc """
  Equivalent to join(pg, Group, PidOrPids).
  """.
  -spec init_global_view(scope(), options()) -> global_view().

  -doc """
  Equivalent to join(pg, Group, PidOrPids).
  """.
  -spec init_local_data(options()) -> local_data().

  -doc """
  Equivalent to join(pg, Group, PidOrPids).
  """.
  -spec join(Group :: group(), PidOrPids :: pid() | [pid()]) -> ok.

  -doc """
  Joins single process or multiple processes to the group Group. A process can join a group many times and must then leave the group the same number of times.
  """.
  -spec join(Scope :: atom(), Group :: group(), PidOrPids :: pid() | [pid()]) -> ok.

  -doc """
  Equivalent to leave(pg, Group, PidOrPids).
  """.
  -spec leave(Group :: group(), PidOrPids :: pid() | [pid()]) -> ok | not_joined.

  -doc """
  Makes the process PidOrPids leave the group Group. If the process is not a member of the group, not_joined is returned.
  """.
  -spec leave(Scope :: atom(), Group :: group(), PidOrPids :: pid() | [pid()]) -> ok | not_joined.

  -doc """
  Equivalent to monitor(pg, Group).
  """.
  -spec monitor(Group :: group()) -> {reference(), [pid()]}.

  -doc """
  Subscribes the caller to updates for the specified group.
  """.
  -spec monitor(Scope :: atom(), Group :: group()) -> {reference(), [pid()]}.

  -doc """
  Equivalent to monitor_scope(pg).
  """.
  -spec monitor_scope() -> {reference(), #{group() => [pid()]}}.

  -doc """
  Subscribes the caller to updates from the specified scope.
  """.
  -spec monitor_scope(Scope :: atom()) -> {reference(), #{group() => [pid()]}}.

  -doc """
  Starts additional scope.
  """.
  -spec new_subscription(subscription(), global_view()) -> subscribe_result().

  -doc """
  Starts additional scope.
  """.
  -spec start(Scope :: atom()) -> {ok, pid()} | {error, term()}.

  -doc """
  Starts the default pg scope within supervision tree.
  """.
  -spec start_link() -> {ok, pid()} | {error, term()}.

  -doc """
  Equivalent to start(Scope), except that it also creates a link/1 with the calling process.
  """.
  -spec start_link(Scope :: atom()) -> {ok, pid()} | {error, term()}.

  -doc """
  Equivalent to which_groups(pg).
  """.
  -spec stop_global_view(global_view()) -> term().

  -doc """
  Equivalent to which_groups(pg).
  """.
  -spec translate_local_data(MyVersion :: version(), PeerVersion :: version(), local_data()) -> local_data() | {'$plain_message', dynamic()}.

  -doc """
  Equivalent to which_groups(pg).
  """.
  -spec translate_message({join, pid(), group(), pid() | [pid()]}, global_view()) -> {update, pid(), update(), global_view()}; ({leave, pid(), pid() | [pid()], [group()]}, global_view()) -> {update, pid(), update(), global_view()}; ({{'DOWN', pg}, reference(), process, pid(), dynamic()}, global_view()) -> {update, update(), global_view()} | {drop, global_view()}; ({sync, pid(), [{group(), [pid()]}]}, global_view()) -> {local_data, pid(), version(), local_data(), global_view()}; ({discover, pid()}, global_view()) -> {discover, pid(), version(), global_view()}.

  -doc """
  Equivalent to which_groups(pg).
  """.
  -spec translate_update(MyVersion :: version(), PeerVersion :: version(), update()) -> update() | {'$plain_messages', [dynamic()]}.

  -doc """
  Equivalent to which_groups(pg).
  """.
  -spec update_global_view_and_notify(node(), update(), subscriptions(), global_view()) -> global_view().

  -doc """
  Equivalent to which_groups(pg).
  """.
  -spec update_local_data(update(), local_data()) -> local_data().

  -doc """
  Equivalent to which_groups(pg).
  """.
  -spec version() -> version().

  -doc """
  Equivalent to which_groups(pg).
  """.
  -spec which_groups() -> [Group :: group()].

  -doc """
  Returns a list of all known groups.
  """.
  -spec which_groups(Scope :: atom()) -> [Group :: group()].
