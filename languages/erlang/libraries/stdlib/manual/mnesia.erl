-doc """
Erlang/OTP mnesia module. Call its exports as `mnesia:Function(Args)`.
""".
-module(mnesia).

  -doc """
  Terminate the current transaction.
  """.
  -spec abort(Reason :: term()) -> no_return().

  -doc """
  Activate a checkpoint.
  Types: `Arg :: {name, Name} | {max, [table()]} | {min, [table()]} | {allow_remote, boolean()} | {ram_overrides_dump, boolean()}`.
  """.
  -spec activate_checkpoint([Arg]) -> {ok, Name, [node()]} | {error, Reason :: term()}.

  -doc """
  Execute Fun in AccessContext.
  Types: `AccessContext :: activity(), Fun :: fun(() -> Res)`.
  """.
  -spec activity(AccessContext, Fun) -> t_result(Res) | Res.

  -doc """
  Execute Fun in AccessContext.
  Types: `AccessContext :: activity(), Args :: [Arg :: _], Fun :: fun((...) -> Res), AccessMod :: atom()`.
  """.
  -spec activity(AccessContext, Fun, Args, AccessMod) -> t_result(Res) | Res.

  -doc """
  Copy a table to a remote node.
  Types: `Tab :: table(), Node :: node(), Type :: storage_type()`.
  """.
  -spec add_table_copy(Tab, Node, Type) -> t_result(ok).

  -doc """
  Add table index.
  Types: `Tab :: table(), I :: index_attr()`.
  """.
  -spec add_table_index(Tab, I) -> t_result(ok).

  -doc """
  Return all keys in a table.
  """.
  -spec all_keys(Tab :: table()) -> [Key :: term()].

  -doc """
  Equivalent to async_dirty(Fun, []).
  Types: `Fun :: fun(() -> Res)`.
  """.
  -spec async_dirty(Fun) -> Res | no_return().

  -doc """
  Call the Fun in a context that is not protected by a transaction.
  Types: `Fun :: fun((...) -> Res)`.
  """.
  -spec async_dirty(Fun, [Arg :: _]) -> Res | no_return().

  -doc """
  Equivalent to backup/2.
  """.
  -spec backup(Dest :: term()) -> result().

  -doc """
  Back up all tables in the database.
  """.
  -spec backup(Dest :: term(), BackupMod :: module()) -> result().

  -doc """
  Equivalent to backup_checkpoint/3.
  Types: `Name :: term(), Dest :: term()`.
  """.
  -spec backup_checkpoint(Name, Dest) -> result().

  -doc """
  Back up all tables in a checkpoint.
  Types: `Name :: term(), Dest :: term(), BackupMod :: module()`.
  """.
  -spec backup_checkpoint(Name, Dest, BackupMod) -> result().

  -doc """
  Change a configuration setting.
  Types: `Config :: config_key(), Value :: config_value(), ReturnValue :: config_result()`.
  """.
  -spec change_config(Config, Value) -> ReturnValue.

  -doc """
  Change table access mode.
  Types: `AccessMode :: read_only | read_write`.
  """.
  -spec change_table_access_mode(Tab :: table(), AccessMode) -> t_result(ok).

  -doc """
  Change the storage type of a table.
  """.
  -spec change_table_copy_type(Tab :: table(), Node :: node(), To :: storage_type()) -> t_result(ok).

  -doc """
  Reconfigure table fragment properties.
  """.
  -spec change_table_frag(Tab :: table(), FragProp :: change_frag_prop()) -> t_result(ok).

  -doc """
  Change table load order.
  Types: `Order :: non_neg_integer()`.
  """.
  -spec change_table_load_order(Tab :: table(), Order) -> t_result(ok).

  -doc """
  Change table majority.
  """.
  -spec change_table_majority(Tab :: table(), Majority :: boolean()) -> t_result(ok).

  -doc """
  Delete all entries in the table Tab.
  """.
  -spec clear_table(Tab :: table()) -> t_result(ok).

  -doc """
  Create a new schema on the specified nodes.
  """.
  -spec create_schema(DiscNodes :: [node()]) -> result().

  -doc """
  Create a table.
  """.
  -spec create_table(Name :: table(), Opts :: [create_option()]) -> t_result(ok).

  -doc """
  Deactivate a checkpoint.
  """.
  -spec deactivate_checkpoint(Name :: _) -> result().

  -doc """
  Delete the replica of table.
  """.
  -spec del_table_copy(Tab :: table(), Node :: node()) -> t_result(ok).

  -doc """
  Delete table index.
  Types: `Tab :: table(), I :: index_attr()`.
  """.
  -spec del_table_index(Tab, I) -> t_result(ok).

  -doc """
  Equivalent to delete(Tab, Key, write).
  """.
  -spec delete(TabKey :: {Tab :: table(), Key :: term()}) -> ok.

  -doc """
  Delete all records in table Tab with the key Key.
  """.
  -spec delete(Tab :: table(), Key :: _, LockKind :: write_locks()) -> ok.

  -doc """
  Equivalent to delete_object(Tab, Key, write).
  """.
  -spec delete_object(Rec :: tuple()) -> ok.

  -doc """
  Delete a record.
  """.
  -spec delete_object(Tab :: table(), Rec :: tuple(), LockKind :: write_locks()) -> ok.

  -doc """
  Delete the schema on the given nodes.
  """.
  -spec delete_schema(DiscNodes :: [node()]) -> result().

  -doc """
  Permanently delete all replicas of table Tab.
  """.
  -spec delete_table(Tab :: table()) -> t_result(ok).

  -doc """
  Delete a user-defined table property.
  """.
  -spec delete_table_property(Tab :: table(), PropKey :: term()) -> t_result(ok).

  -doc """
  Dirty equivalent to mnesia:all_keys/1.
  """.
  -spec dirty_all_keys(Tab :: table()) -> [Key :: term()].

  -doc """
  Equivalent to dirty_delete/2.
  """.
  -spec dirty_delete({Tab :: table(), Key :: _}) -> ok.

  -doc """
  Dirty equivalent to mnesia:delete/3.
  """.
  -spec dirty_delete(Tab :: table(), Key :: _) -> ok.

  -doc """
  Equivalent to dirty_delete_object/2.
  """.
  -spec dirty_delete_object(Record :: tuple()) -> ok.

  -doc """
  Dirty equivalent to mnesia:delete_object/3.
  """.
  -spec dirty_delete_object(Tab :: table(), Record :: tuple()) -> ok.

  -doc """
  Return the key for the first record in a table.
  """.
  -spec dirty_first(Tab :: table()) -> Key :: term().

  -doc """
  Equivalent to dirty_index_match_object/3.
  Types: `Pattern :: tuple(), Attr :: index_attr(), Record :: tuple()`.
  """.
  -spec dirty_index_match_object(Pattern, Attr) -> [Record].

  -doc """
  Dirty equivalent to mnesia:index_match_object/4.
  Types: `Tab :: table(), Pattern :: tuple(), Attr :: index_attr(), Record :: tuple()`.
  """.
  -spec dirty_index_match_object(Tab, Pattern, Attr) -> [Record].

  -doc """
  Dirty equivalent to mnesia:index_read/3.
  Types: `Tab :: table(), Key :: term(), Attr :: index_attr(), Record :: tuple()`.
  """.
  -spec dirty_index_read(Tab, Key, Attr) -> [Record].

  -doc """
  Return the key for the last record in a table.
  """.
  -spec dirty_last(Tab :: table()) -> Key :: term().

  -doc """
  Equivalent to dirty_match_object/2.
  """.
  -spec dirty_match_object(Pattern :: tuple()) -> [Record :: tuple()].

  -doc """
  Dirty equivalent to mnesia:match_object/3.
  Types: `Tab :: table(), Pattern :: tuple(), Record :: tuple()`.
  """.
  -spec dirty_match_object(Tab, Pattern) -> [Record].

  -doc """
  Return the next key in a table.
  """.
  -spec dirty_next(Tab :: table(), Key :: _) -> NextKey :: term().

  -doc """
  Return the previous key in a table.
  """.
  -spec dirty_prev(Tab :: table(), Key :: _) -> PrevKey :: term().

  -doc """
  Equivalent to dirty_read(Tab, Key).
  """.
  -spec dirty_read(TabKey :: {Tab :: table(), Key :: _}) -> [tuple()].

  -doc """
  Dirty equivalent to mnesia:read/3.
  """.
  -spec dirty_read(Tab :: table(), Key :: _) -> [tuple()].

  -doc """
  Dirty equivalent to mnesia:select/2.
  Types: `Tab :: table(), MatchSpec :: ets:match_spec(), Match :: term()`.
  """.
  -spec dirty_select(Tab, MatchSpec) -> [Match].

  -doc """
  Dirty equivalent to mnesia:select_reverse/2.
  Types: `Tab :: table(), MatchSpec :: ets:match_spec(), Match :: term()`.
  """.
  -spec dirty_select_reverse(Tab, MatchSpec) -> [Match].

  -doc """
  Equivalent to dirty_update_counter/3.
  """.
  -spec dirty_update_counter({Tab :: table(), Key :: _}, Incr :: integer()) -> NewVal :: integer().

  -doc """
  Dirty update of a counter record.
  """.
  -spec dirty_update_counter(Tab :: table(), Key :: _, Incr :: integer()) -> NewVal :: integer().

  -doc """
  Equivalent to dirty_write(Tab, Record).
  """.
  -spec dirty_write(Record :: tuple()) -> ok.

  -doc """
  Dirty equivalent to mnesia:write/3.
  """.
  -spec dirty_write(Tab :: table(), Record :: tuple()) -> ok.

  -doc """
  Perform a user-initiated dump of the local log file.
  """.
  -spec dump_log() -> dumped.

  -doc """
  Dump ram_copies tables to disc.
  """.
  -spec dump_tables([Tab :: table()]) -> t_result(ok).

  -doc """
  Dump local tables into a text file.
  """.
  -spec dump_to_textfile(File :: file:filename()) -> result() | error.

  -doc """
  Return a string describing a particular Mnesia error.
  Types: `Error :: {error, Reason} | {aborted, Reason} | Reason, Reason :: term()`.
  """.
  -spec error_description(Error) -> string().

  -doc """
  Equivalent to ets(Fun, []).
  Types: `Fun :: fun(() -> Res)`.
  """.
  -spec ets(Fun) -> Res | no_return().

  -doc """
  Call Fun in a raw context that is not protected by a transaction.
  Types: `Fun :: fun((...) -> Res)`.
  """.
  -spec ets(Fun, [Arg :: _]) -> Res | no_return().

  -doc """
  Return the key for the first record in a table.
  """.
  -spec first(Tab :: table()) -> Key :: term().

  -doc """
  Equivalent to foldl(Fun, Acc0, Table, read).
  Types: `Fun :: fun((Record :: tuple(), Acc0) -> Acc)`.
  """.
  -spec foldl(Fun, Acc0, Table :: table()) -> Acc.

  -doc """
  Call Fun for each record in Table.
  Types: `Fun :: fun((Record :: tuple(), Acc0) -> Acc)`.
  """.
  -spec foldl(Fun, Acc0, Table :: table(), LockKind :: lock_kind()) -> Acc.

  -doc """
  Equivalent to foldr(Fun, Acc0, Table, read).
  Types: `Fun :: fun((Record :: tuple(), Acc0) -> Acc)`.
  """.
  -spec foldr(Fun, Acc0, Table :: table()) -> Acc.

  -doc """
  Call Fun for each record in Table.
  Types: `Fun :: fun((Record :: tuple(), Acc0) -> Acc)`.
  """.
  -spec foldr(Fun, Acc0, Table :: table(), LockKind :: lock_kind()) -> Acc.

  -doc """
  Force a table to be loaded into the system.
  """.
  -spec force_load_table(Tab :: table()) -> yes | {error, Reason :: term()}.

  -doc """
  Match records and uses index information.
  Types: `Pattern :: tuple(), Attr :: index_attr(), Record :: tuple()`.
  """.
  -spec index_match_object(Pattern, Attr) -> [Record].

  -doc """
  Match records and uses index information.
  Types: `Tab :: table(), Pattern :: tuple(), Attr :: index_attr(), LockKind :: lock_kind(), Record :: tuple()`.
  """.
  -spec index_match_object(Tab, Pattern, Attr, LockKind) -> [Record].

  -doc """
  Read records through the index table.
  Types: `Tab :: table(), Key :: term(), Attr :: index_attr(), Record :: tuple()`.
  """.
  -spec index_read(Tab, Key, Attr) -> [Record].

  -doc """
  Print system information on the terminal.
  """.
  -spec info() -> ok.

  -doc """
  Equivalent to install_fallback(Source, [{scope, global}]).
  """.
  -spec install_fallback(Source :: term()) -> result().

  -doc """
  Install a backup as fallback.
  Types: `Args :: [Arg], Arg :: Module | Scope | Dir, Module :: {module, BackupMod}, Scope :: {scope, global | local}, Dir :: {mnesia_dir, Dir :: string()}, BackupMod :: module()`.
  """.
  -spec install_fallback(Source :: term(), BackupMod | Args) -> result().

  -doc """
  Return true if inside a transaction context.
  """.
  -spec is_transaction() -> boolean().

  -doc """
  Return the key for the last record in a table.
  """.
  -spec last(Tab :: table()) -> Key :: term().

  -doc """
  Load tables from a text file.
  """.
  -spec load_textfile(File :: file:filename()) -> t_result(ok) | {error, term()}.

  -doc """
  Explicitly grab lock.
  Types: `LockItem :: {record, table(), Key :: term()} | {table, table()} | {global, Key :: term(), MnesiaNodes :: [node()]}, LockKind :: lock_kind() | load`.
  """.
  -spec lock(LockItem, LockKind) -> list() | tuple() | no_return().

  -doc """
  Equivalent to match_object(Tab, Pattern, read).
  """.
  -spec match_object(Pattern :: tuple()) -> [Record :: tuple()].

  -doc """
  Match Pattern for records.
  Types: `Tab :: table(), Pattern :: tuple(), LockKind :: lock_kind(), Record :: tuple()`.
  """.
  -spec match_object(Tab, Pattern, LockKind) -> [Record].

  -doc """
  Move a table copy.
  """.
  -spec move_table_copy(Tab :: table(), From :: node(), To :: node()) -> t_result(ok).

  -doc """
  Return the next key in a table.
  """.
  -spec next(Tab :: table(), Key :: term()) -> NextKey :: term().

  -doc """
  Return the previous key in a table.
  """.
  -spec prev(Tab :: table(), Key :: term()) -> PrevKey :: term().

  -doc """
  Equivalent to read(Tab, Key, read).
  """.
  -spec read(TabKey :: {Tab :: table(), Key :: _}) -> [tuple()].

  -doc """
  Equivalent to read(Tab, Key, read).
  """.
  -spec read(Tab :: table(), Key :: _) -> [tuple()].

  -doc """
  Read records(s) with a given key.
  """.
  -spec read(Tab :: table(), Key :: _, LockKind :: lock_kind()) -> [tuple()].

  -doc """
  Equivalent to lock({table, Tab}, read).
  """.
  -spec read_lock_table(Tab :: table()) -> ok.

  -doc """
  Read a user-defined table property.
  """.
  -spec read_table_property(Tab :: table(), PropKey :: term()) -> Res :: tuple().

  -doc """
  Report a user event to the Mnesia event handler.
  """.
  -spec report_event(Event :: _) -> ok.

  -doc """
  Restore a backup.
  Types: `Op :: skip_tables | clear_tables | keep_tables | recreate_tables, Arg :: {module, module()} | {Op, [table()]} | {default_op, Op}`.
  """.
  -spec restore(Source :: _, [Arg]) -> t_result([table()]).

  -doc """
  Call the function mnesia:delete(Tab, Key, sticky_write)
  """.
  -spec s_delete(TabKey :: {Tab :: table(), Key :: _}) -> ok.

  -doc """
  Equivalent to delete_object(element(1, Rec), Rec, sticky_write).
  """.
  -spec s_delete_object(Rec :: tuple()) -> ok.

  -doc """
  Equivalent to write(Tab, Val, sticky_write).
  """.
  -spec s_write(Record :: tuple()) -> ok.

  -doc """
  Print information about all table definitions on the terminal.
  """.
  -spec schema() -> ok.

  -doc """
  Print information about one table definition on the terminal.
  """.
  -spec schema(Tab :: table()) -> ok.

  -doc """
  Continue selecting objects.
  Types: `Match :: term(), Cont :: select_continuation()`.
  """.
  -spec select(Cont) -> {[Match], Cont} | '$end_of_table'.

  -doc """
  Equivalent to select(Tab, MatchSpec, read).
  Types: `Tab :: table(), MatchSpec :: ets:match_spec(), Match :: term()`.
  """.
  -spec select(Tab, MatchSpec) -> [Match].

  -doc """
  Select the objects in Tab against MatchSpec.
  Types: `Tab :: table(), MatchSpec :: ets:match_spec(), Match :: term(), LockKind :: lock_kind()`.
  """.
  -spec select(Tab, MatchSpec, LockKind) -> [Match].

  -doc """
  Select the objects in Tab against MatchSpec.
  Types: `Tab :: table(), MatchSpec :: ets:match_spec(), Match :: term(), NObjects :: non_neg_integer(), LockKind :: lock_kind(), Cont :: select_continuation()`.
  """.
  -spec select(Tab, MatchSpec, NObjects, LockKind) -> {[Match], Cont} | '$end_of_table'.

  -doc """
  Continue selecting objects.
  Types: `Match :: term(), Cont :: select_continuation()`.
  """.
  -spec select_reverse(Cont) -> {[Match], Cont} | '$end_of_table'.

  -doc """
  Equivalent to select_reverse(Tab, MatchSpec, read).
  Types: `Tab :: table(), MatchSpec :: ets:match_spec(), Match :: term()`.
  """.
  -spec select_reverse(Tab, MatchSpec) -> [Match].

  -doc """
  Works like select/3, but for table type ordered_set, traversing is done starting at the last object in Erlang term order, and moves to the first. For all other table types, the return value is identical to that of select/3.
  Types: `Tab :: table(), MatchSpec :: ets:match_spec(), Match :: term(), LockKind :: lock_kind()`.
  """.
  -spec select_reverse(Tab, MatchSpec, LockKind) -> [Match].

  -doc """
  Select the objects in Tab against MatchSpec in reverse order.
  Types: `Tab :: table(), MatchSpec :: ets:match_spec(), Match :: term(), NObjects :: non_neg_integer(), LockKind :: lock_kind(), Cont :: select_continuation()`.
  """.
  -spec select_reverse(Tab, MatchSpec, NObjects, LockKind) -> {[Match], Cont} | '$end_of_table'.

  -doc """
  Change the internal debug level of Mnesia.
  """.
  -spec set_debug_level(Level :: debug_level()) -> OldLevel :: debug_level().

  -doc """
  Set the master nodes for all tables.
  """.
  -spec set_master_nodes(MasterNodes :: [node()]) -> result().

  -doc """
  Set the master nodes for a table.
  """.
  -spec set_master_nodes(Tab :: table(), MasterNodes :: [node()]) -> result().

  -doc """
  Remove the possibility for SNMP to manipulate the table.
  """.
  -spec snmp_close_table(Tab :: table()) -> ok.

  -doc """
  Get the corresponding Mnesia key from an SNMP index.
  """.
  -spec snmp_get_mnesia_key(Tab :: table(), RowIndex :: [integer()]) -> {ok, Key :: term()} | undefined.

  -doc """
  Get the index of the next lexicographical row.
  """.
  -spec snmp_get_next_index(Tab :: table(), RowIndex :: [integer()]) -> {ok, [integer()]} | endOfTable.

  -doc """
  Retrieve a row indexed by an SNMP index.
  """.
  -spec snmp_get_row(Tab :: table(), RowIndex :: [integer()]) -> {ok, Row :: tuple()} | undefined.

  -doc """
  Organize a Mnesia table as an SNMP table.
  """.
  -spec snmp_open_table(Tab :: table(), SnmpStruct :: snmp_struct()) -> ok.

  -doc """
  Start a local Mnesia system.
  """.
  -spec start() -> result().

  -doc """
  Stop Mnesia locally on the current node.
  """.
  -spec stop() -> stopped | {error, term()}.

  -doc """
  Subscribe to events of type EventCategory.
  Types: `EventCategory :: system | activity | {table, table(), simple | detailed}`.
  """.
  -spec subscribe(EventCategory) -> {ok, node()} | {error, Reason :: term()}.

  -doc """
  Equivalent to sync_dirty/2.
  Types: `Fun :: fun(() -> Res)`.
  """.
  -spec sync_dirty(Fun) -> Res | no_return().

  -doc """
  Call the Fun in a context that is not protected by a transaction.
  Types: `Fun :: fun((...) -> Res)`.
  """.
  -spec sync_dirty(Fun, [Arg :: _]) -> Res | no_return().

  -doc """
  Perform a file sync of the local log file.
  """.
  -spec sync_log() -> result().

  -doc """
  Equivalent to sync_transaction(Fun, [], infinity).
  Types: `Fun :: fun(() -> Res)`.
  """.
  -spec sync_transaction(Fun) -> t_result(Res).

  -doc """
  Equivalent to sync_transaction/3.
  Types: `Fun :: fun(() -> Res) | fun((...) -> Res), Retries :: non_neg_integer() | infinity; (Fun, Args :: [Arg :: _]) -> t_result(Res) when Fun :: fun((...) -> Res)`.
  """.
  -spec sync_transaction(Fun, Retries) -> t_result(Res).

  -doc """
  Synchronously execute a transaction.
  Types: `Fun :: fun((...) -> Res), Retries :: non_neg_integer() | infinity`.
  """.
  -spec sync_transaction(Fun, [Arg :: _], Retries) -> t_result(Res).

  -doc """
  Return information about the Mnesia system.
  """.
  -spec system_info(Item :: term()) -> ItemVal :: term().

  -doc """
  Equivalent to table/2.
  """.
  -spec table(Tab :: table()) -> qlc:query_handle().

  -doc """
  Return a QLC query handle.
  Types: `Options :: Option | [Option], Option :: MnesiaOpt | QlcOption, MnesiaOpt :: {traverse, SelectOp} | {lock, lock_kind()} | {n_objects, non_neg_integer()}, SelectOp :: select | {select, ets:match_spec()}, QlcOption :: {key_equality, '==' | '=:='}`.
  """.
  -spec table(Tab :: table(), Options) -> qlc:query_handle().

  -doc """
  Return local information about table.
  """.
  -spec table_info(Tab :: table(), InfoItem :: term()) -> ItemVal :: term().

  -doc """
  Equivalent to transaction(Fun, [], infinity).
  Types: `Fun :: fun(() -> Res)`.
  """.
  -spec transaction(Fun) -> t_result(Res).

  -doc """
  Equivalent to transaction/3.
  Types: `Fun :: fun(() -> Res), Retries :: non_neg_integer() | infinity; (Fun, Args :: [Arg :: _]) -> t_result(Res) when Fun :: fun((...) -> Res)`.
  """.
  -spec transaction(Fun, Retries) -> t_result(Res).

  -doc """
  Execute Fun with arguments Args as a transaction.
  Types: `Fun :: fun((...) -> Res), Args :: [Arg :: _], Retries :: non_neg_integer() | infinity`.
  """.
  -spec transaction(Fun, Args, Retries) -> t_result(Res).

  -doc """
  Equivalent to transform_table(Tab, Fun, NewAttributeList, mnesia:table_info(Tab, record_name)).
  Types: `NewAttributeList :: [atom()], Fun :: fun((Record :: tuple()) -> Transformed :: tuple()) | ignore`.
  """.
  -spec transform_table(Tab :: table(), Fun, NewAttributeList) -> t_result(ok).

  -doc """
  Change format on all records in table.
  Types: `NewRecordName :: atom(), NewAttributeList :: [atom()], Fun :: fun((Record :: tuple()) -> Transformed :: tuple()) | ignore`.
  """.
  -spec transform_table(Tab :: table(), Fun, NewAttributeList, NewRecordName) -> t_result(ok).

  -doc """
  Equivalent to traverse_backup/6.
  Types: `Fun :: fun((Items, Acc) -> {Items, Acc})`.
  """.
  -spec traverse_backup(Source :: term(), Target :: term(), Fun, Acc) -> {ok, Acc} | {error, Reason :: term()}.

  -doc """
  Traverse a backup.
  Types: `Fun :: fun((BackupItems, Acc) -> {BackupItems, NewAcc}), LastAcc :: NewAcc`.
  """.
  -spec traverse_backup(Source :: term(), SourceMod :: module(), Target :: term(), TargetMod :: module(), Fun, Acc) -> {ok, LastAcc} | {error, Reason :: term()}.

  -doc """
  Equivalent to uninstall_fallback([{scope, global}]).
  """.
  -spec uninstall_fallback() -> result().

  -doc """
  Uninstall a fallback.
  Types: `Args :: [{mnesia_dir, Dir :: string()}]`.
  """.
  -spec uninstall_fallback(Args) -> result().

  -doc """
  Stop sending events of type EventCategory to the caller.
  Types: `EventCategory :: system | activity | {table, table(), simple | detailed}`.
  """.
  -spec unsubscribe(EventCategory) -> {ok, node()} | {error, Reason :: term()}.

  -doc """
  Wait for tables to be accessible.
  """.
  -spec wait_for_tables([Tab :: table()], TMO :: timeout()) -> result() | {timeout, [table()]}.

  -doc """
  Equivalent to read(Tab, Key, write).
  """.
  -spec wread(TabKey :: {Tab :: table(), Key :: _}) -> [tuple()].

  -doc """
  Write a record into the database.
  """.
  -spec write(Record :: tuple()) -> ok.

  -doc """
  Write Record to table Tab.
  """.
  -spec write(Tab :: table(), Record :: tuple(), LockKind :: write_locks()) -> ok.

  -doc """
  Equivalent to lock({table, Tab}, write).
  """.
  -spec write_lock_table(Tab :: table()) -> ok.

  -doc """
  Write a user-defined table property.
  """.
  -spec write_table_property(Tab :: table(), Prop :: tuple()) -> t_result(ok).
