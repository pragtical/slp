-doc """
Erlang/OTP stdlib module. Call its exports as `dets:Function(Args)`.
""".
-module(dets).

  -doc """
  Returns a list of the names of all open tables on this node.
  """.
  -spec all() -> [tab_name()].

  -doc """
  Returns a list of objects stored in a table. The exact representation of the returned objects is not public.
  Types: `Name :: tab_name(), Continuation :: start | cont(), Continuation2 :: cont(), Data :: binary() | tuple(), Reason :: term()`.
  """.
  -spec bchunk(Name, Continuation) -> {Continuation2, Data} | '$end_of_table' | {error, Reason}.

  -doc """
  Closes a table. Only processes that have opened a table are allowed to close it.
  Types: `Name :: tab_name(), Reason :: term()`.
  """.
  -spec close(Name) -> ok | {error, Reason}.

  -doc """
  Deletes all objects with key Key from table Name.
  Types: `Name :: tab_name(), Key :: term(), Reason :: term()`.
  """.
  -spec delete(Name, Key) -> ok | {error, Reason}.

  -doc """
  Deletes all objects from a table in almost constant time. However, if the table if fixed, delete_all_objects(T) is equivalent to match_delete(T, '_').
  Types: `Name :: tab_name(), Reason :: term()`.
  """.
  -spec delete_all_objects(Name) -> ok | {error, Reason}.

  -doc """
  Deletes all instances of a specified object from a table. If a table is of type bag or duplicate_bag, this function can be used to delete only some of the objects with a specified key.
  Types: `Name :: tab_name(), Object :: object(), Reason :: term()`.
  """.
  -spec delete_object(Name, Object) -> ok | {error, Reason}.

  -doc """
  Returns the first key stored in table Name according to the internal order of the table, or '$end_of_table' if the table is empty.
  Types: `Name :: tab_name(), Key :: term()`.
  """.
  -spec first(Name) -> Key | '$end_of_table'.

  -doc """
  Equivalent to foldr/3.
  Types: `Name :: tab_name(), Function :: fun((Object :: object(), AccIn) -> AccOut), Acc0 :: term(), Acc :: term(), AccIn :: term(), AccOut :: term(), Reason :: term()`.
  """.
  -spec foldl(Function, Acc0, Name) -> Acc | {error, Reason}.

  -doc """
  Calls Function on successive elements of table Name together with an extra argument AccIn. The table elements are traversed in unspecified order. Function must return a new accumulator that is passed to the next call. Acc0 is returned if the table is empty.
  Types: `Name :: tab_name(), Function :: fun((Object :: object(), AccIn) -> AccOut), Acc0 :: term(), Acc :: term(), AccIn :: term(), AccOut :: term(), Reason :: term()`.
  """.
  -spec foldr(Function, Acc0, Name) -> Acc | {error, Reason}.

  -doc """
  Deletes all objects of table Name and then inserts all the objects of the ETS table EtsTab. The objects are inserted in unspecified order. As ets:safe_fixtable/2 is called, the ETS table must be public or owned by the calling process.
  Types: `Name :: tab_name(), EtsTab :: ets:table(), Reason :: term()`.
  """.
  -spec from_ets(Name, EtsTab) -> ok | {error, Reason}.

  -doc """
  Returns information about table Name as a list of tuples:
  Types: `Name :: tab_name(), InfoList :: [InfoTuple], InfoTuple :: {file_size, non_neg_integer()} | {filename, file:name()} | {keypos, keypos()} | {size, non_neg_integer()} | {type, type()}`.
  """.
  -spec info(Name) -> InfoList | undefined.

  -doc """
  Returns the information associated with Item for table Name. In addition to the {Item, Value} pairs defined for info/1, the following items are allowed:
  Types: `Name :: tab_name(), Item :: access | auto_save | bchunk_format | hash | file_size | filename | keypos | memory | no_keys | no_objects | no_slots | owner | ram_file | safe_fixed | safe_fixed_monotonic_time | size | type, Value :: term()`.
  """.
  -spec info(Name, Item) -> Value | undefined.

  -doc """
  Equivalent to init_table(Name, InitFun, []).
  Types: `Name :: tab_name(), InitFun :: fun((Arg) -> Res), Arg :: read | close, Res :: end_of_input | {[object()], InitFun} | {Data, InitFun} | term(), Reason :: term(), Data :: binary() | tuple()`.
  """.
  -spec init_table(Name, InitFun) -> ok | {error, Reason}.

  -doc """
  Replaces the existing objects of table Name with objects created by calling the input function InitFun.
  Types: `Name :: tab_name(), InitFun :: fun((Arg) -> Res), Arg :: read | close, Res :: end_of_input | {[object()], InitFun} | {Data, InitFun} | term(), Options :: Option | [Option], Option :: {min_no_slots, no_slots()} | {format, term | bchunk}, Reason :: term(), Data :: binary() | tuple()`.
  """.
  -spec init_table(Name, InitFun, Options) -> ok | {error, Reason}.

  -doc """
  Inserts one or more objects into the table Name. If there already exists an object with a key matching the key of some of the given objects and the table type is set, the old object will be replaced.
  Types: `Name :: tab_name(), Objects :: object() | [object()], Reason :: term()`.
  """.
  -spec insert(Name, Objects) -> ok | {error, Reason}.

  -doc """
  Inserts one or more objects into table Name. If there already exists some object with a key matching the key of any of the specified objects, the table is not updated and false is returned. Otherwise the objects are inserted and true returned.
  Types: `Name :: tab_name(), Objects :: object() | [object()], Reason :: term()`.
  """.
  -spec insert_new(Name, Objects) -> boolean() | {error, Reason}.

  -doc """
  Returns true if it would be possible to initialize table Name, using init_table/3 with option {format, bchunk}, with objects read with bchunk/2 from some table T, such that calling info(T, bchunk_format) returns BchunkFormat.
  Types: `Name :: tab_name(), BchunkFormat :: binary()`.
  """.
  -spec is_compatible_bchunk_format(Name, BchunkFormat) -> boolean().

  -doc """
  Returns true if file Filename is a Dets table, otherwise false.
  Types: `Filename :: file:name(), Reason :: term()`.
  """.
  -spec is_dets_file(Filename) -> boolean() | {error, Reason}.

  -doc """
  Returns a list of all objects with key Key stored in table Name, for example:
  Types: `Name :: tab_name(), Key :: term(), Objects :: [object()], Reason :: term()`.
  """.
  -spec lookup(Name, Key) -> Objects | {error, Reason}.

  -doc """
  Matches some objects stored in a table and returns a non-empty list of the bindings matching a specified pattern in some unspecified order. The table, the pattern, and the number of objects that are matched are all defined by Continuation, which has been returned by a previous call to match/1 or match/3.
  Types: `Continuation :: bindings_cont(), Continuation2 :: bindings_cont(), Match :: [term()], Reason :: term()`.
  """.
  -spec match(Continuation) -> {[Match], Continuation2} | '$end_of_table' | {error, Reason}.

  -doc """
  Returns for each object of table Name that matches Pattern a list of bindings in some unspecified order. For a description of patterns, see ets:match/2. If the keypos'th element of Pattern is unbound, all table objects are matched. If the keypos'th element is bound, only the objects with the correct key are matched.
  Types: `Name :: tab_name(), Pattern :: pattern(), Match :: [term()], Reason :: term()`.
  """.
  -spec match(Name, Pattern) -> [Match] | {error, Reason}.

  -doc """
  Matches some or all objects of table Name and returns a non-empty list of the bindings that match Pattern in some unspecified order. For a description of patterns, see ets:match/2.
  Types: `Name :: tab_name(), Pattern :: pattern(), N :: default | non_neg_integer(), Continuation :: bindings_cont(), Match :: [term()], Reason :: term()`.
  """.
  -spec match(Name, Pattern, N) -> {[Match], Continuation} | '$end_of_table' | {error, Reason}.

  -doc """
  Deletes all objects that match Pattern from table Name. For a description of patterns, see ets:match/2.
  Types: `Name :: tab_name(), Pattern :: pattern(), Reason :: term()`.
  """.
  -spec match_delete(Name, Pattern) -> ok | {error, Reason}.

  -doc """
  Returns a non-empty list of some objects stored in a table that match a given pattern in some unspecified order. The table, the pattern, and the number of objects that are matched are all defined by Continuation, which has been returned by a previous call to match_object/1 or match_object/3.
  Types: `Continuation :: object_cont(), Continuation2 :: object_cont(), Objects :: [object()], Reason :: term()`.
  """.
  -spec match_object(Continuation) -> {Objects, Continuation2} | '$end_of_table' | {error, Reason}.

  -doc """
  Returns a list of all objects of table Name that match Pattern in some unspecified order. For a description of patterns, see ets:match/2.
  Types: `Name :: tab_name(), Pattern :: pattern(), Objects :: [object()], Reason :: term()`.
  """.
  -spec match_object(Name, Pattern) -> Objects | {error, Reason}.

  -doc """
  Matches some or all objects stored in table Name and returns a non-empty list of the objects that match Pattern in some unspecified order. For a description of patterns, see ets:match/2.
  Types: `Name :: tab_name(), Pattern :: pattern(), N :: default | non_neg_integer(), Continuation :: object_cont(), Objects :: [object()], Reason :: term()`.
  """.
  -spec match_object(Name, Pattern, N) -> {Objects, Continuation} | '$end_of_table' | {error, Reason}.

  -doc """
  Works like lookup/2, but does not return the objects. Returns true if one or more table elements has key Key, otherwise false.
  Types: `Name :: tab_name(), Key :: term(), Reason :: term()`.
  """.
  -spec member(Name, Key) -> boolean() | {error, Reason}.

  -doc """
  Returns either the key following Key1 in table Name according to the internal order of the table, or '$end_of_table' if there is no next key.
  Types: `Name :: tab_name(), Key1 :: term(), Key2 :: term()`.
  """.
  -spec next(Name, Key1) -> Key2 | '$end_of_table'.

  -doc """
  Opens an existing table. If the table is not properly closed, it is repaired. The returned reference is to be used as the table name. This function is most useful for debugging purposes.
  Types: `Filename :: file:name(), Reference :: reference(), Reason :: term()`.
  """.
  -spec open_file(Filename) -> {ok, Reference} | {error, Reason}.

  -doc """
  Opens a table. An empty Dets table is created if no file exists.
  Types: `Name :: tab_name(), Args :: [OpenArg], OpenArg :: {access, access()} | {auto_save, auto_save()} | {estimated_no_objects, non_neg_integer()} | {file, file:name()} | {max_no_slots, no_slots()} | {min_no_slots, no_slots()} | {keypos, keypos()} | {ram_file, boolean()} | {repair, boolean() | force} | {type, type()}, Reason :: term()`.
  """.
  -spec open_file(Name, Args) -> {ok, Name} | {error, Reason}.

  -doc """
  Returns the table name given the pid of a process that handles requests to a table, or undefined if there is no such table.
  Types: `Pid :: pid(), Name :: tab_name()`.
  """.
  -spec pid2name(Pid) -> {ok, Name} | undefined.

  -doc """
  This function can be used to restore an opaque continuation returned by select/3 or select/1 if the continuation has passed through external term format (been sent between nodes or stored on disk).
  Types: `Continuation :: select_cont(), Continuation2 :: select_cont(), MatchSpec :: match_spec()`.
  """.
  -spec repair_continuation(Continuation, MatchSpec) -> Continuation2.

  -doc """
  If Fix is true, table Name is fixed (once more) by the calling process, otherwise the table is released. The table is also released when a fixing process terminates.
  Types: `Name :: tab_name(), Fix :: boolean()`.
  """.
  -spec safe_fixtable(Name, Fix) -> ok.

  -doc """
  Applies a match specification to some objects stored in a table and returns a non-empty list of the results. The table, the match specification, and the number of objects that are matched are all defined by Continuation, which is returned by a previous call to select/1 or select/3.
  Types: `Continuation :: select_cont(), Continuation2 :: select_cont(), Selection :: [term()], Reason :: term()`.
  """.
  -spec select(Continuation) -> {Selection, Continuation2} | '$end_of_table' | {error, Reason}.

  -doc """
  Returns the results of applying match specification MatchSpec to all or some objects stored in table Name. The order of the objects is not specified. For a description of match specifications, see the ERTS User's Guide.
  Types: `Name :: tab_name(), MatchSpec :: match_spec(), Selection :: [term()], Reason :: term()`.
  """.
  -spec select(Name, MatchSpec) -> Selection | {error, Reason}.

  -doc """
  Returns the results of applying match specification MatchSpec to some or all objects stored in table Name. The order of the objects is not specified. For a description of match specifications, see the ERTS User's Guide.
  Types: `Name :: tab_name(), MatchSpec :: match_spec(), N :: default | non_neg_integer(), Continuation :: select_cont(), Selection :: [term()], Reason :: term()`.
  """.
  -spec select(Name, MatchSpec, N) -> {Selection, Continuation} | '$end_of_table' | {error, Reason}.

  -doc """
  Deletes each object from table Name such that applying match specification MatchSpec to the object returns value true. For a description of match specifications, see the ERTS User's Guide. Returns the number of deleted objects.
  Types: `Name :: tab_name(), MatchSpec :: match_spec(), N :: non_neg_integer(), Reason :: term()`.
  """.
  -spec select_delete(Name, MatchSpec) -> N | {error, Reason}.

  -doc """
  The objects of a table are distributed among slots, starting with slot 0 and ending with slot n. Returns the list of objects associated with slot I. If I > n, '$end_of_table' is returned.
  Types: `Name :: tab_name(), I :: non_neg_integer(), Objects :: [object()], Reason :: term()`.
  """.
  -spec slot(Name, I) -> '$end_of_table' | Objects | {error, Reason}.

  -doc """
  Ensures that all updates made to table Name are written to disk. This also applies to tables that have been opened with flag ram_file set to true. In this case, the contents of the RAM file are flushed to disk.
  Types: `Name :: tab_name(), Reason :: term()`.
  """.
  -spec sync(Name) -> ok | {error, Reason}.

  -doc """
  Equivalent to table(Name, []).
  Types: `Name :: tab_name(), QueryHandle :: qlc:query_handle()`.
  """.
  -spec table(Name) -> QueryHandle.

  -doc """
  Returns a Query List Comprehension (QLC) query handle. The qlc module provides a query language aimed mainly for Mnesia, but ETS tables, Dets tables, and lists are also recognized by qlc as sources of data. Calling dets:table/1,2 is the means to make Dets table Name usable to qlc.
  Types: `Name :: tab_name(), Options :: Option | [Option], Option :: {n_objects, Limit} | {traverse, TraverseMethod}, Limit :: default | pos_integer(), TraverseMethod :: first_next | select | {select, match_spec()}, QueryHandle :: qlc:query_handle()`.
  """.
  -spec table(Name, Options) -> QueryHandle.

  -doc """
  Inserts the objects of the Dets table Name into the ETS table EtsTab. The order in which the objects are inserted is not specified. The existing objects of the ETS table are kept unless overwritten.
  Types: `Name :: tab_name(), EtsTab :: ets:table(), Reason :: term()`.
  """.
  -spec to_ets(Name, EtsTab) -> EtsTab | {error, Reason}.

  -doc """
  Applies Fun to each object stored in table Name in some unspecified order. Different actions are taken depending on the return value of Fun. The following Fun return values are allowed:
  Types: `Name :: tab_name(), Fun :: fun((Object) -> FunReturn), Object :: object(), FunReturn :: continue | {continue, Val} | {done, Value} | OtherValue, Return :: [term()] | OtherValue, Val :: term(), Value :: term(), OtherValue :: term(), Reason :: term()`.
  """.
  -spec traverse(Name, Fun) -> Return | {error, Reason}.

  -doc """
  Updates the object with key Key stored in table Name of type set by adding Incr to the element at the Pos:th position. The new counter value is returned. If no position is specified, the element directly following the key is updated.
  Types: `Name :: tab_name(), Key :: term(), Increment :: {Pos, Incr} | Incr, Pos :: integer(), Incr :: integer(), Result :: integer()`.
  """.
  -spec update_counter(Name, Key, Increment) -> Result.
