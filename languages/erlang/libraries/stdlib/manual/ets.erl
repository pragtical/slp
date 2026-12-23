-doc """
Erlang/OTP stdlib module. Call its exports as `ets:Function(Args)`.
""".
-module(ets).

  -doc """
  Returns a list of all tables at the node. Named tables are specified by their names, unnamed tables are specified by their table identifiers.
  Types: `Table :: table()`.
  """.
  -spec all() -> [Table].

  -doc """
  Deletes the entire table Table.
  Types: `Table :: table()`.
  """.
  -spec delete(Table) -> true.

  -doc """
  Deletes all objects with key Key from table Table. This function succeeds even if no objects with key Key exist.
  Types: `Table :: table(), Key :: term()`.
  """.
  -spec delete(Table, Key) -> true.

  -doc """
  Delete all objects in the ETS table Table. The operation is guaranteed to be atomic and isolated.
  Types: `Table :: table()`.
  """.
  -spec delete_all_objects(Table) -> true.

  -doc """
  Delete the exact object Object from the ETS table, leaving objects with the same key but other differences (useful for type bag). In a duplicate_bag table, all instances of the object are deleted.
  Types: `Table :: table(), Object :: tuple()`.
  """.
  -spec delete_object(Table, Object) -> true.

  -doc """
  Reads a file produced by tab2file/2 or tab2file/3 and creates the corresponding table Table.
  Types: `Filename :: file:name(), Table :: table(), Reason :: term()`.
  """.
  -spec file2tab(Filename) -> {ok, Table} | {error, Reason}.

  -doc """
  Reads a file produced by tab2file/2 or tab2file/3 and creates the corresponding table Table.
  Types: `Filename :: file:name(), Table :: table(), Options :: [Option], Option :: {verify, boolean()}, Reason :: term()`.
  """.
  -spec file2tab(Filename, Options) -> {ok, Table} | {error, Reason}.

  -doc """
  Returns the first key Key in table Table. For an ordered_set table, the first key in Erlang term order is returned. For other table types, the first key according to the internal order of the table is returned. If the table is empty, '$end_of_table' is returned.
  Types: `Table :: table(), Key :: term()`.
  """.
  -spec first(Table) -> Key | '$end_of_table'.

  -doc """
  Similar to first/1 except that it returns the object(s) along with the key stored in the table. This is equivalent to doing first/1 followed by a lookup/2. If the table is empty, '$end_of_table' is returned.
  Types: `Table :: table(), Key :: term(), Object :: tuple()`.
  """.
  -spec first_lookup(Table) -> {Key, [Object]} | '$end_of_table'.

  -doc """
  Acc0 is returned if the table is empty. This function is similar to lists:foldl/3. The table elements are traversed in an unspecified order, except for ordered_set tables, where they are traversed first to last.
  Types: `Function :: fun((Element :: term(), AccIn) -> AccOut), Table :: table(), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term()`.
  """.
  -spec foldl(Function, Acc0, Table) -> Acc1.

  -doc """
  Acc0 is returned if the table is empty. This function is similar to lists:foldr/3. The table elements are traversed in an unspecified order, except for ordered_set tables, where they are traversed last to first.
  Types: `Function :: fun((Element :: term(), AccIn) -> AccOut), Table :: table(), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term()`.
  """.
  -spec foldr(Function, Acc0, Table) -> Acc1.

  -doc """
  Fills an already created ETS table with the objects in the already opened Dets table DetsTab. Existing objects in the ETS table are kept unless overwritten.
  Types: `Table :: table(), DetsTab :: dets:tab_name()`.
  """.
  -spec from_dets(Table, DetsTab) -> true.

  -doc """
  Pseudo function that by a parse_transform translates LiteralFun typed as parameter in the function call to a match specification. With "literal" is meant that the fun must textually be written as the parameter of the function, it cannot be held in a variable that in turn is passed to the function.
  Types: `LiteralFun :: function(), MatchSpec :: match_spec()`.
  """.
  -spec fun2ms(LiteralFun) -> MatchSpec.

  -doc """
  Make process Pid the new owner of table Table. If successful, message {'ETS-TRANSFER',Table,FromPid,GiftData} is sent to the new owner.
  Types: `Table :: table(), Pid :: pid(), GiftData :: term()`.
  """.
  -spec give_away(Table, Pid, GiftData) -> true.

  -doc """
  Displays information about all ETS tables on a terminal.
  """.
  -spec i() -> ok.

  -doc """
  Browses table Table on a terminal.
  Types: `Table :: table()`.
  """.
  -spec i(Table) -> ok.

  -doc """
  Returns information about table Table as a list of tuples.
  Types: `Table :: table(), InfoList :: [InfoTuple], InfoTuple :: {compressed, boolean()} | {decentralized_counters, boolean()} | {heir, pid() | none} | {id, tid()} | {keypos, pos_integer()} | {memory, non_neg_integer()} | {name, atom()} | {named_table, boolean()} | {node, node()} | {owner, pid()} | {protection, table_access()} | {size, non_neg_integer()} | {type, table_type()} | {write_concurrency, boolean() | auto} | {read_concurrency, boolean()}`.
  """.
  -spec info(Table) -> InfoList | undefined.

  -doc """
  Returns the information associated with Item for table Table, or returns undefined if Table does not refer an existing ETS table. If Table is not of the correct type, or if Item is not one of the allowed values, a badarg exception is raised.
  Types: `Table :: table(), Item :: binary | compressed | decentralized_counters | fixed | heir | id | keypos | memory | name | named_table | node | owner | protection | safe_fixed | safe_fixed_monotonic_time | size | stats | type | write_concurrency | read_concurrency, Value :: term()`.
  """.
  -spec info(Table, Item) -> Value | undefined.

  -doc """
  Replaces the existing objects of table Table with objects created by calling the input function InitFun, see below. This function is provided for compatibility with the dets module, it is not more efficient than filling a table by using insert/2.
  Types: `Table :: table(), InitFun :: fun((Arg) -> Res), Arg :: read | close, Res :: end_of_input | {Objects :: [term()], InitFun} | term()`.
  """.
  -spec init_table(Table, InitFun) -> true.

  -doc """
  Inserts the object or all of the objects in list ObjectOrObjects into table Table.
  Types: `Table :: table(), ObjectOrObjects :: tuple() | [tuple()]`.
  """.
  -spec insert(Table, ObjectOrObjects) -> true.

  -doc """
  Same as insert/2 except that instead of overwriting objects with the same key (for set or ordered_set) or adding more objects with keys already existing in the table (for bag and duplicate_bag), false is returned.
  Types: `Table :: table(), ObjectOrObjects :: tuple() | [tuple()]`.
  """.
  -spec insert_new(Table, ObjectOrObjects) -> boolean().

  -doc """
  Checks if a term represent a valid compiled match specification. A compiled match specification is only valid on the Erlang node where it was compiled by calling match_spec_compile/1.
  Types: `Term :: term()`.
  """.
  -spec is_compiled_ms(Term) -> boolean().

  -doc """
  Returns the last key Key according to Erlang term order in table Table of type ordered_set. For other table types, the function is synonymous to first/1. If the table is empty, '$end_of_table' is returned.
  Types: `Table :: table(), Key :: term()`.
  """.
  -spec last(Table) -> Key | '$end_of_table'.

  -doc """
  Similar to last/1 except that it returns the object(s) along with the key stored in the table. This is equivalent to doing last/1 followed by a lookup/2. If the table is empty, '$end_of_table' is returned.
  Types: `Table :: table(), Key :: term(), Object :: tuple()`.
  """.
  -spec last_lookup(Table) -> {Key, [Object]} | '$end_of_table'.

  -doc """
  Returns a list of all objects with key Key in table Table.
  Types: `Table :: table(), Key :: term(), Object :: tuple()`.
  """.
  -spec lookup(Table, Key) -> [Object].

  -doc """
  For a table Table of type set or ordered_set, the function returns the Pos:th element of the object with key Key.
  Types: `Table :: table(), Key :: term(), Pos :: pos_integer(), Elem :: term() | [term()]`.
  """.
  -spec lookup_element(Table, Key, Pos) -> Elem.

  -doc """
  For a table Table of type set or ordered_set, the function returns the Pos:th element of the object with key Key.
  Types: `Table :: table(), Key :: term(), Pos :: pos_integer(), Default :: term(), Elem :: term() | [term()]`.
  """.
  -spec lookup_element(Table, Key, Pos, Default) -> Elem | Default.

  -doc """
  Continues a match started with match/3. The next chunk of the size specified in the initial match/3 call is returned together with a new Continuation, which can be used in subsequent calls to this function.
  Types: `Match :: [term()], Continuation :: continuation()`.
  """.
  -spec match(Continuation) -> {[Match], Continuation} | '$end_of_table'.

  -doc """
  Matches the objects in table Table against pattern Pattern.
  Types: `Table :: table(), Pattern :: match_pattern(), Match :: [term()]`.
  """.
  -spec match(Table, Pattern) -> [Match].

  -doc """
  Works like match/2, but returns only a limited (Limit) number of matching objects. Term Continuation can then be used in subsequent calls to match/1 to get the next chunk of matching objects. This is a space-efficient way to work on objects in a table, which is faster than traversing the table object by object using first/1 and next/2.
  Types: `Table :: table(), Pattern :: match_pattern(), Limit :: pos_integer(), Match :: [term()], Continuation :: continuation()`.
  """.
  -spec match(Table, Pattern, Limit) -> {[Match], Continuation} | '$end_of_table'.

  -doc """
  Deletes all objects that match pattern Pattern from table Table. For a description of patterns, see match/2.
  Types: `Table :: table(), Pattern :: match_pattern()`.
  """.
  -spec match_delete(Table, Pattern) -> true.

  -doc """
  Continues a match started with match_object/3. The next chunk of the size specified in the initial match_object/3 call is returned together with a new Continuation, which can be used in subsequent calls to this function.
  Types: `Object :: tuple(), Continuation :: continuation()`.
  """.
  -spec match_object(Continuation) -> {[Object], Continuation} | '$end_of_table'.

  -doc """
  Matches the objects in table Table against pattern Pattern. For a description of patterns, see match/2. The function returns a list of all objects that match the pattern.
  Types: `Table :: table(), Pattern :: match_pattern(), Object :: tuple()`.
  """.
  -spec match_object(Table, Pattern) -> [Object].

  -doc """
  Works like match_object/2, but only returns a limited (Limit) number of matching objects. Term Continuation can then be used in subsequent calls to match_object/1 to get the next chunk of matching objects. This is a space-efficient way to work on objects in a table, which is faster than traversing the table object by object using first/1 and next/2.
  Types: `Table :: table(), Pattern :: match_pattern(), Limit :: pos_integer(), Object :: tuple(), Continuation :: continuation()`.
  """.
  -spec match_object(Table, Pattern, Limit) -> {[Object], Continuation} | '$end_of_table'.

  -doc """
  Transforms a match specification into an internal representation that can be used in subsequent calls to match_spec_run/2. The internal representation is opaque. To check the validity of a compiled match specification, use is_compiled_ms/1.
  Types: `MatchSpec :: match_spec(), CompiledMatchSpec :: compiled_match_spec()`.
  """.
  -spec match_spec_compile(MatchSpec) -> CompiledMatchSpec.

  -doc """
  Executes the matching specified in a compiled match specification on a list of terms. Term CompiledMatchSpec is to be the result of a call to match_spec_compile/1 and is hence the internal representation of the match specification one wants to use.
  Types: `List :: [term()], CompiledMatchSpec :: compiled_match_spec()`.
  """.
  -spec match_spec_run(List, CompiledMatchSpec) -> list().

  -doc """
  Works like lookup/2, but does not return the objects. Returns true if one or more elements in the table has key Key, otherwise false.
  Types: `Table :: table(), Key :: term()`.
  """.
  -spec member(Table, Key) -> boolean().

  -doc """
  Creates a new table and returns a table identifier that can be used in subsequent operations. The table identifier can be sent to other processes so that a table can be shared between different processes within a node.
  Types: `Name :: atom(), Options :: [Option], Option :: Type | Access | named_table | {keypos, Pos} | {heir, Pid} | {heir, Pid, HeirData} | {heir, none} | Tweaks, Type :: table_type(), Access :: table_access(), WriteConcurrencyAlternative :: boolean() | auto, Tweaks :: {write_concurrency, WriteConcurrencyAlternative} | {read_concurrency, boolean()} | {decentralized_counters, boolean()} | compressed, Pos :: pos_integer(), Pid :: pid(), HeirData :: term()`.
  """.
  -spec new(Name, Options) -> table().

  -doc """
  Returns the next key Key2, following key Key1 in table Table. For table type ordered_set, the next key in Erlang term order is returned. For other table types, the next key according to the internal order of the table is returned. If no next key exists, '$end_of_table' is returned.
  Types: `Table :: table(), Key1 :: term(), Key2 :: term()`.
  """.
  -spec next(Table, Key1) -> Key2 | '$end_of_table'.

  -doc """
  Similar to next/2 except that it returns the object(s) along with the key stored in the table. This is equivalent to doing next/2 followed by a lookup/2. If no next key exists, '$end_of_table' is returned.
  Types: `Table :: table(), Key1 :: term(), Key2 :: term(), Object :: tuple()`.
  """.
  -spec next_lookup(Table, Key1) -> {Key2, [Object]} | '$end_of_table'.

  -doc """
  Returns the previous key Key2, preceding key Key1 according to Erlang term order in table Table of type ordered_set. For other table types, the function is synonymous to next/2. If no previous key exists, '$end_of_table' is returned.
  Types: `Table :: table(), Key1 :: term(), Key2 :: term()`.
  """.
  -spec prev(Table, Key1) -> Key2 | '$end_of_table'.

  -doc """
  Similar to prev/2 except that it returns the object(s) along with the key stored in the table. This is equivalent to doing prev/2 followed by a lookup/2. If no previous key exists, '$end_of_table' is returned.
  Types: `Table :: table(), Key1 :: term(), Key2 :: term(), Object :: tuple()`.
  """.
  -spec prev_lookup(Table, Key1) -> {Key2, [Object]} | '$end_of_table'.

  -doc """
  Renames the named table Table to the new name Name. Afterwards, the old name cannot be used to access the table. Renaming an unnamed table has no effect.
  Types: `Table :: table(), Name :: atom()`.
  """.
  -spec rename(Table, Name) -> Name.

  -doc """
  Restores an opaque continuation returned by select/3 or select/1 if the continuation has passed through external term format (been sent between nodes or stored on disk).
  Types: `Continuation :: continuation(), MatchSpec :: match_spec()`.
  """.
  -spec repair_continuation(Continuation, MatchSpec) -> Continuation.

  -doc """
  Fixes a table of type set, bag, or duplicate_bag for safe traversal using first/1 & next/2, match/3 & match/1, match_object/3 & match_object/1, or select/3 & select/1.
  Types: `Table :: table(), Fix :: boolean()`.
  """.
  -spec safe_fixtable(Table, Fix) -> true.

  -doc """
  Continues a match started with select/3. The next chunk of the size specified in the initial select/3 call is returned together with a new Continuation, which can be used in subsequent calls to this function.
  Types: `Match :: term(), Continuation :: continuation()`.
  """.
  -spec select(Continuation) -> {[Match], Continuation} | '$end_of_table'.

  -doc """
  Matches the objects in table Table using a match specification. This is a more general call than match/2 and match_object/2 calls. In its simplest form, the match specification is as follows:
  Types: `Table :: table(), MatchSpec :: match_spec(), Match :: term()`.
  """.
  -spec select(Table, MatchSpec) -> [Match].

  -doc """
  Works like select/2, but only returns a limited (Limit) number of matching objects. Term Continuation can then be used in subsequent calls to select/1 to get the next chunk of matching objects. This is a space-efficient way to work on objects in a table, which is still faster than traversing the table object by object using first/1 and next/2.
  Types: `Table :: table(), MatchSpec :: match_spec(), Limit :: pos_integer(), Match :: term(), Continuation :: continuation()`.
  """.
  -spec select(Table, MatchSpec, Limit) -> {[Match], Continuation} | '$end_of_table'.

  -doc """
  Matches the objects in table Table using a match specification. If and only if the match specification returns true for an object, that object is considered a match and is counted. For any other result from the match specification the object is not considered a match and is therefore not counted.
  Types: `Table :: table(), MatchSpec :: match_spec(), NumMatched :: non_neg_integer()`.
  """.
  -spec select_count(Table, MatchSpec) -> NumMatched.

  -doc """
  Matches the objects in table Table using a match specification. If and only if the match specification returns true for an object, that object is removed from the table. For any other result from the match specification the object is retained. This is a more general function than match_delete/2.
  Types: `Table :: table(), MatchSpec :: match_spec(), NumDeleted :: non_neg_integer()`.
  """.
  -spec select_delete(Table, MatchSpec) -> NumDeleted.

  -doc """
  Matches the objects in the table Table using a match specification. For each matched object, the existing object is replaced with the match specification result.
  Types: `Table :: table(), MatchSpec :: match_spec(), NumReplaced :: non_neg_integer()`.
  """.
  -spec select_replace(Table, MatchSpec) -> NumReplaced.

  -doc """
  Continues a match started with select_reverse/3. For tables of type ordered_set, the traversal of the table continues to objects with keys earlier in the Erlang term order. The returned list also contains objects with keys in reverse order. For all other table types, the behavior is exactly that of select/1.
  Types: `Continuation :: continuation(), Match :: term()`.
  """.
  -spec select_reverse(Continuation) -> {[Match], Continuation} | '$end_of_table'.

  -doc """
  Works like select/2, but returns the list in reverse order for table type ordered_set. For all other table types, the return value is identical to that of select/2.
  Types: `Table :: table(), MatchSpec :: match_spec(), Match :: term()`.
  """.
  -spec select_reverse(Table, MatchSpec) -> [Match].

  -doc """
  Works like select/3, but for table type ordered_set traversing is done starting at the last object in Erlang term order and moves to the first. For all other table types, the return value is identical to that of select/3.
  Types: `Table :: table(), MatchSpec :: match_spec(), Limit :: pos_integer(), Match :: term(), Continuation :: continuation()`.
  """.
  -spec select_reverse(Table, MatchSpec, Limit) -> {[Match], Continuation} | '$end_of_table'.

  -doc """
  Sets table options. The only allowed option to be set after the table has been created is heir. The calling process must be the table owner.
  Types: `Table :: table(), Opts :: Opt | [Opt], Opt :: {heir, Pid} | {heir, Pid, HeirData} | {heir, none}, Pid :: pid(), HeirData :: term()`.
  """.
  -spec setopts(Table, Opts) -> true.

  -doc """
  This function is mostly for debugging purposes, normally first/next or last/prev are to be used instead.
  Types: `Table :: table(), I :: non_neg_integer(), Object :: tuple()`.
  """.
  -spec slot(Table, I) -> [Object] | '$end_of_table'.

  -doc """
  Dumps table Table to file Filename.
  Types: `Table :: table(), Filename :: file:name(), Reason :: term()`.
  """.
  -spec tab2file(Table, Filename) -> ok | {error, Reason}.

  -doc """
  Dumps table Table to file Filename.
  Types: `Table :: table(), Filename :: file:name(), Options :: [Option], Option :: {extended_info, [ExtInfo]} | {sync, boolean()}, ExtInfo :: md5sum | object_count, Reason :: term()`.
  """.
  -spec tab2file(Table, Filename, Options) -> ok | {error, Reason}.

  -doc """
  Returns a list of all objects in table Table.
  Types: `Table :: table(), Object :: tuple()`.
  """.
  -spec tab2list(Table) -> [Object].

  -doc """
  Returns information about the table dumped to file by tab2file/2 or tab2file/3.
  Types: `Filename :: file:name(), TableInfo :: [InfoItem], InfoItem :: {name, atom()} | {type, Type} | {protection, Protection} | {named_table, boolean()} | {keypos, non_neg_integer()} | {size, non_neg_integer()} | {extended_info, [ExtInfo]} | {version, {Major :: non_neg_integer(), Minor :: non_neg_integer()}}, ExtInfo :: md5sum | object_count, Type :: bag | duplicate_bag | ordered_set | set, Protection :: private | protected | public, Reason :: term()`.
  """.
  -spec tabfile_info(Filename) -> {ok, TableInfo} | {error, Reason}.

  -doc """
  Equivalent to table/2.
  Types: `Table :: table(), QueryHandle :: qlc:query_handle()`.
  """.
  -spec table(Table) -> QueryHandle.

  -doc """
  Returns a Query List Comprehension (QLC) query handle. The qlc module provides a query language aimed mainly at Mnesia, but ETS tables, Dets tables, and lists are also recognized by QLC as sources of data. Calling table/1,2 is the means to make the ETS table Table usable to QLC.
  Types: `Table :: table(), QueryHandle :: qlc:query_handle(), Options :: [Option] | Option, Option :: {n_objects, NObjects} | {traverse, TraverseMethod}, NObjects :: default | pos_integer(), TraverseMethod :: first_next | last_prev | select | {select, MatchSpec :: match_spec()}`.
  """.
  -spec table(Table, Options) -> QueryHandle.

  -doc """
  Returns and removes a list of all objects with key Key in table Table.
  Types: `Table :: table(), Key :: term(), Object :: tuple()`.
  """.
  -spec take(Table, Key) -> [Object].

  -doc """
  This function is a utility to test a match specification used in calls to select/2. The function both tests MatchSpec for "syntactic" correctness and runs the match specification against object Tuple.
  Types: `Tuple :: tuple(), MatchSpec :: match_spec(), Result :: term(), Errors :: [{warning | error, string()}]`.
  """.
  -spec test_ms(Tuple, MatchSpec) -> {ok, Result} | {error, Errors}.

  -doc """
  Fills an already created/opened Dets table with the objects in the already opened ETS table named Table. The Dets table is emptied before the objects are inserted.
  Types: `Table :: table(), DetsTab :: dets:tab_name()`.
  """.
  -spec to_dets(Table, DetsTab) -> DetsTab.

  -doc """
  Equivalent to update_counter/4.
  Types: `Table :: table(), Key :: term(), UpdateOp :: {Pos, Incr} | {Pos, Incr, Threshold, SetValue}, Pos :: integer(), Incr :: integer(), Threshold :: integer(), SetValue :: integer(), Result :: integer()`.
  """.
  -spec update_counter(Table, Key, UpdateOp | [UpdateOp] | Incr) -> Result | [Result].

  -doc """
  This function provides an efficient way to update one or more counters, without the trouble of having to look up an object, update the object by incrementing an element, and insert the resulting object into the table again. The operation is guaranteed to be atomic and isolated.
  Types: `Table :: table(), Key :: term(), UpdateOp :: {Pos, Incr} | {Pos, Incr, Threshold, SetValue}, Pos :: integer(), Incr :: integer(), Threshold :: integer(), SetValue :: integer(), Result :: integer(), Default :: tuple()`.
  """.
  -spec update_counter(Table, Key, UpdateOp | Incr | [UpdateOp], Default) -> Result | [Result].

  -doc """
  Equivalent to update_element/4.
  Types: `Table :: table(), Key :: term(), ElementSpec :: {Pos, Value} | [{Pos, Value}], Pos :: pos_integer(), Value :: term()`.
  """.
  -spec update_element(Table, Key, ElementSpec) -> boolean().

  -doc """
  This function provides an efficient way to update one or more elements within an object, without the trouble of having to look up, update, and write back the entire object.
  Types: `Table :: table(), Key :: term(), ElementSpec :: {Pos, Value} | [{Pos, Value}], Pos :: pos_integer(), Value :: term(), Default :: tuple()`.
  """.
  -spec update_element(Table, Key, ElementSpec, Default) -> boolean().

  -doc """
  This function returns the tid/0 of the named table identified by TableName, or undefined if no such table exists. The tid/0 can be used in place of the table name in all operations, which is slightly faster since the name does not have to be resolved on each call.
  Types: `TableName :: atom()`.
  """.
  -spec whereis(TableName) -> tid() | undefined.
