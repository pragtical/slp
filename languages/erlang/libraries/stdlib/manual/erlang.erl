-doc """
Erlang/OTP erts module. Call its exports as `erlang:Function(Args)`.
""".
-module(erlang).

  -doc """
  Returns an integer or float representing the absolute value of Float or Int.
  Types: `Float :: float(); (Int) -> non_neg_integer() when Int :: integer()`.
  """.
  -spec abs(Float) -> float().

  -doc """
  Computes and returns the adler32 checksum for Data.
  Types: `Data :: iodata()`.
  """.
  -spec adler32(Data) -> non_neg_integer().

  -doc """
  Continues computing the adler32 checksum by combining the previous checksum, OldAdler, with the checksum of Data.
  Types: `OldAdler :: non_neg_integer(), Data :: iodata()`.
  """.
  -spec adler32(OldAdler, Data) -> non_neg_integer().

  -doc """
  Combines two previously computed adler32 checksums.
  Types: `FirstAdler :: non_neg_integer(), SecondAdler :: non_neg_integer(), SecondSize :: non_neg_integer()`.
  """.
  -spec adler32_combine(FirstAdler, SecondAdler, SecondSize) -> non_neg_integer().

  -doc """
  Equivalent to alias([]).
  Types: `Alias :: reference()`.
  """.
  -spec alias() -> Alias.

  -doc """
  Create an alias which can be used when sending messages to the process that created the alias. When the alias has been deactivated, messages sent using the alias will be dropped. An alias can be deactivated using unalias/1.
  Types: `Alias :: reference(), Opts :: [explicit_unalias | reply | priority]`.
  """.
  -spec alias(Opts) -> Alias.

  -doc """
  Returns a new tuple that has one element more than Tuple1, and contains the elements in Tuple1 followed by Term as the last element.
  Types: `Tuple1 :: tuple(), Tuple2 :: tuple(), Term :: term()`.
  """.
  -spec append_element(Tuple1, Term) -> Tuple2.

  -doc """
  Calls a fun, passing the elements in Args as arguments.
  Types: `Fun :: function(), Args :: [term()]`.
  """.
  -spec apply(Fun, Args) -> term().

  -doc """
  Returns the result of applying Function in Module to Args. The applied function must be exported from Module. The arity of the function is the length of Args.
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec apply(Module, Function, Args) -> term().

  -doc """
  Equivalent to atom_to_binary(Atom, utf8).
  Types: `Atom :: atom()`.
  """.
  -spec atom_to_binary(Atom) -> binary().

  -doc """
  Returns a binary corresponding to the text representation of Atom.
  Types: `Atom :: atom(), Encoding :: latin1 | unicode | utf8`.
  """.
  -spec atom_to_binary(Atom, Encoding) -> binary().

  -doc """
  Returns a list of unicode code points corresponding to the text representation of Atom.
  Types: `Atom :: atom()`.
  """.
  -spec atom_to_list(Atom) -> string().

  -doc """
  Equivalent to binary_part(Subject, Start, Length).
  Types: `Subject :: binary(), PosLen :: {Start :: non_neg_integer(), Length :: integer()}`.
  """.
  -spec binary_part(Subject, PosLen) -> binary().

  -doc """
  Extracts the part of the binary described by Start and Length.
  Types: `Subject :: binary(), Start :: non_neg_integer(), Length :: integer()`.
  """.
  -spec binary_part(Subject, Start, Length) -> binary().

  -doc """
  Equivalent to binary_to_atom(Binary, utf8).
  Types: `Binary :: binary()`.
  """.
  -spec binary_to_atom(Binary) -> atom().

  -doc """
  Returns the atom whose text representation is Binary, creating a new atom if necessary.
  Types: `Binary :: binary(), Encoding :: latin1 | unicode | utf8`.
  """.
  -spec binary_to_atom(Binary, Encoding) -> atom().

  -doc """
  Equivalent to binary_to_existing_atom(Binary, utf8).
  Types: `Binary :: binary()`.
  """.
  -spec binary_to_existing_atom(Binary) -> atom().

  -doc """
  Returns the atom whose text representation is Binary provided that such atom already exists.
  Types: `Binary :: binary(), Encoding :: latin1 | unicode | utf8`.
  """.
  -spec binary_to_existing_atom(Binary, Encoding) -> atom().

  -doc """
  Returns the float whose text representation is Binary.
  Types: `Binary :: binary()`.
  """.
  -spec binary_to_float(Binary) -> float().

  -doc """
  Returns an integer whose text representation is Binary.
  Types: `Binary :: binary()`.
  """.
  -spec binary_to_integer(Binary) -> integer().

  -doc """
  Returns an integer whose text representation in base Base is Binary.
  Types: `Binary :: binary(), Base :: 2..36`.
  """.
  -spec binary_to_integer(Binary, Base) -> integer().

  -doc """
  Returns a list of integers corresponding to the bytes of Binary.
  Types: `Binary :: binary()`.
  """.
  -spec binary_to_list(Binary) -> [byte()].

  -doc """
  As binary_to_list/1, but returns a list of integers corresponding to the bytes from position Start to position Stop in Binary.
  Types: `Binary :: binary(), Start :: pos_integer(), Stop :: pos_integer()`.
  """.
  -spec binary_to_list(Binary, Start, Stop) -> [byte()].

  -doc """
  Returns an Erlang term that is the result of decoding binary object Binary, which must be encoded according to the Erlang external term format.
  Types: `Binary :: ext_binary()`.
  """.
  -spec binary_to_term(Binary) -> term().

  -doc """
  Equivalent to binary_to_term(Binary), but can be configured to fit special purposes.
  Types: `Binary :: ext_binary(), Opt :: safe | used, Opts :: [Opt], Used :: pos_integer()`.
  """.
  -spec binary_to_term(Binary, Opts) -> term() | {term(), Used}.

  -doc """
  Returns an integer that is the size in bits of Bitstring.
  Types: `Bitstring :: bitstring()`.
  """.
  -spec bit_size(Bitstring) -> non_neg_integer().

  -doc """
  Returns a list of integers corresponding to the bytes of Bitstring.
  Types: `Bitstring :: bitstring()`.
  """.
  -spec bitstring_to_list(Bitstring) -> [byte() | bitstring()].

  -doc """
  This implementation-dependent function increments the reduction counter for the calling process.
  Types: `Reductions :: pos_integer()`.
  """.
  -spec bump_reductions(Reductions) -> true.

  -doc """
  Returns an integer that is the number of bytes needed to contain Bitstring.
  Types: `Bitstring :: bitstring()`.
  """.
  -spec byte_size(Bitstring) -> non_neg_integer().

  -doc """
  Equivalent to erlang:cancel_timer(TimerRef, []).
  Types: `TimerRef :: reference(), Time :: non_neg_integer(), Result :: Time | false`.
  """.
  -spec cancel_timer(TimerRef) -> Result.

  -doc """
  Cancels a timer that has been created by erlang:start_timer or erlang:send_after. TimerRef identifies the timer, and was returned by the BIF that created the timer.
  Types: `TimerRef :: reference(), Async :: boolean(), Info :: boolean(), Option :: {async, Async} | {info, Info}, Options :: [Option], Time :: non_neg_integer(), Result :: Time | false`.
  """.
  -spec cancel_timer(TimerRef, Options) -> Result | ok.

  -doc """
  Returns the smallest integer not less than Number.
  Types: `Number :: number()`.
  """.
  -spec ceil(Number) -> integer().

  -doc """
  Returns true if Module has old code, otherwise false.
  Types: `Module :: module()`.
  """.
  -spec check_old_code(Module) -> boolean().

  -doc """
  Equivalent to check_process_code(Pid, Module, []).
  Types: `Pid :: pid(), Module :: module(), CheckResult :: boolean()`.
  """.
  -spec check_process_code(Pid, Module) -> CheckResult.

  -doc """
  Checks if the node local process identified by Pid executes old code for Module.
  Types: `Pid :: pid(), Module :: module(), RequestId :: term(), Option :: {async, RequestId} | {allow_gc, boolean()}, OptionList :: [Option], CheckResult :: boolean() | aborted`.
  """.
  -spec check_process_code(Pid, Module, OptionList) -> CheckResult | async.

  -doc """
  Converts the Time value of time unit FromUnit to the corresponding ConvertedTime value of time unit ToUnit. The result is rounded using the floor/1 function.
  Types: `Time :: integer(), ConvertedTime :: integer(), FromUnit :: time_unit(), ToUnit :: time_unit()`.
  """.
  -spec convert_time_unit(Time, FromUnit, ToUnit) -> ConvertedTime.

  -doc """
  Computes and returns the crc32 (IEEE 802.3 style) checksum for Data.
  Types: `Data :: iodata()`.
  """.
  -spec crc32(Data) -> non_neg_integer().

  -doc """
  Continues computing the crc32 checksum by combining the previous checksum, OldCrc, with the checksum of Data.
  Types: `OldCrc :: non_neg_integer(), Data :: iodata()`.
  """.
  -spec crc32(OldCrc, Data) -> non_neg_integer().

  -doc """
  Combines two previously computed crc32 checksums.
  Types: `FirstCrc :: non_neg_integer(), SecondCrc :: non_neg_integer(), SecondSize :: non_neg_integer()`.
  """.
  -spec crc32_combine(FirstCrc, SecondCrc, SecondSize) -> non_neg_integer().

  -doc """
  Returns the current date as {Year, Month, Day}.
  Types: `Date :: calendar:date()`.
  """.
  -spec date() -> Date.

  -doc """
  Decodes the binary Bin according to the packet protocol specified by Type, similar to the packet handling done by sockets with the {packet,Type} option.
  Types: `Type :: raw | 0 | 1 | 2 | 4 | asn1 | cdr | sunrm | fcgi | tpkt | line | http | http_bin | httph | httph_bin, Bin :: binary(), Options :: [Opt], Opt :: {packet_size, non_neg_integer()} | {line_length, non_neg_integer()}, Packet :: binary() | HttpPacket, Rest :: binary(), Length :: non_neg_integer() | undefined, Reason :: term(), HttpPacket :: HttpRequest | HttpResponse | HttpHeader | http_eoh | HttpError, HttpRequest :: {http_request, HttpMethod, HttpUri, HttpVersion}, HttpResponse :: {http_response, HttpVersion, integer(), HttpString}, HttpHeader :: {http_header, integer(), HttpField, UnmodifiedField :: HttpString, Value :: HttpString}, HttpError :: {http_error, HttpString}, HttpMethod :: 'OPTIONS' | 'GET' | 'HEAD' | 'POST' | 'PUT' | 'DELETE' | 'TRACE' | HttpString, HttpUri :: '*' | {absoluteURI, http | https, Host :: HttpString, Port :: inet:port_number() | undefined, Path :: HttpString} | {scheme, Scheme :: HttpString, HttpString} | {abs_path, HttpString} | HttpString, HttpVersion :: {Major :: non_neg_integer(), Minor :: non_neg_integer()}, HttpField :: 'Cache-Control' | 'Connection' | 'Date' | 'Pragma' | 'Transfer-Encoding' | 'Upgrade' | 'Via' | 'Accept' | 'Accept-Charset' | 'Accept-Encoding' | 'Accept-Language' | 'Authorization' | 'From' | 'Host' | 'If-Modified-Since' | 'If-Match' | 'If-None-Match' | 'If-Range' | 'If-Unmodified-Since' | 'Max-Forwards' | 'Proxy-Authorization' | 'Range' | 'Referer' | 'User-Agent' | 'Age' | 'Location' | 'Proxy-Authenticate' | 'Public' | 'Retry-After' | 'Server' | 'Vary' | 'Warning' | 'Www-Authenticate' | 'Allow' | 'Content-Base' | 'Content-Encoding' | 'Content-Language' | 'Content-Length' | 'Content-Location' | 'Content-Md5' | 'Content-Range' | 'Content-Type' | 'Etag' | 'Expires' | 'Last-Modified' | 'Accept-Ranges' | 'Set-Cookie' | 'Set-Cookie2' | 'X-Forwarded-For' | 'Cookie' | 'Keep-Alive' | 'Proxy-Connection' | HttpString, HttpString :: string() | binary()`.
  """.
  -spec decode_packet(Type, Bin, Options) -> {ok, Packet, Rest} | {more, Length} | {error, Reason}.

  -doc """
  Returns a new tuple with element at Index removed from tuple Tuple1.
  Types: `Index :: pos_integer(), Tuple1 :: tuple(), Tuple2 :: tuple()`.
  """.
  -spec delete_element(Index, Tuple1) -> Tuple2.

  -doc """
  Makes the current code for Module become old code and deletes all references for this module from the export table. Returns undefined if the module does not exist, otherwise true.
  Types: `Module :: module()`.
  """.
  -spec delete_module(Module) -> true | undefined.

  -doc """
  If MonitorRef is a reference that the calling process obtained by calling monitor/2, this monitoring is turned off. If the monitoring is already turned off, nothing happens.
  Types: `MonitorRef :: reference()`.
  """.
  -spec demonitor(MonitorRef) -> true.

  -doc """
  The returned value is true unless info is part of OptionList.
  Types: `MonitorRef :: reference(), OptionList :: [Option], Option :: flush | info`.
  """.
  -spec demonitor(MonitorRef, OptionList) -> boolean().

  -doc """
  Forces the disconnection of a node.
  Types: `Node :: node()`.
  """.
  -spec disconnect_node(Node) -> boolean() | ignored.

  -doc """
  Prints a text representation of Term on the standard output.
  Types: `Term :: term()`.
  """.
  -spec display(Term) -> true.

  -doc """
  Get distribution channel data from the local node that is to be passed to the remote node.
  Types: `Size :: non_neg_integer(), DHandle :: dist_handle(), Data :: iovec()`.
  """.
  -spec dist_ctrl_get_data(DHandle) -> {Size, Data} | Data | none.

  -doc """
  Request notification when more data is available to fetch using erlang:dist_ctrl_get_data(DHandle) for the distribution channel identified by DHandle.
  Types: `DHandle :: dist_handle()`.
  """.
  -spec dist_ctrl_get_data_notification(DHandle) -> ok.

  -doc """
  Returns the value of the get_size option on the distribution channel identified by DHandle. For more information see the documentation of the get_size option for the erlang:dist_ctrl_set_opt/3 function.
  Types: `DHandle :: dist_handle(), Value :: boolean()`.
  """.
  -spec dist_ctrl_get_opt(DHandle, get_size) -> Value.

  -doc """
  Register an alternate input handler process for the distribution channel identified by DHandle.
  Types: `DHandle :: dist_handle(), InputHandler :: pid()`.
  """.
  -spec dist_ctrl_input_handler(DHandle, InputHandler) -> ok.

  -doc """
  Deliver distribution channel data from a remote node to the local node.
  Types: `DHandle :: dist_handle(), Data :: iodata()`.
  """.
  -spec dist_ctrl_put_data(DHandle, Data) -> ok.

  -doc """
  Sets the value of the get_size option on the distribution channel identified by DHandle.
  Types: `DHandle :: dist_handle(), Value :: boolean(), OldValue :: boolean()`.
  """.
  -spec dist_ctrl_set_opt(DHandle, get_size, Value) -> OldValue.

  -doc """
  Returns the Nth element (numbering from 1) of Tuple.
  Types: `N :: pos_integer(), Tuple :: tuple()`.
  """.
  -spec element(N, Tuple) -> term().

  -doc """
  Returns the process dictionary and deletes it.
  Types: `Key :: term(), Val :: term()`.
  """.
  -spec erase() -> [{Key, Val}].

  -doc """
  Returns the value Val associated with Key and deletes it from the process dictionary. Returns undefined if no value is associated with Key.
  Types: `Key :: term(), Val :: term()`.
  """.
  -spec erase(Key) -> Val | undefined.

  -doc """
  Raises an exception of class error with the reason Reason.
  Types: `Reason :: term()`.
  """.
  -spec error(Reason) -> no_return().

  -doc """
  Raises an exception of class error with the reason Reason. Args is expected to be the list of arguments for the current function or the atom none.
  Types: `Reason :: term(), Args :: [term()] | none`.
  """.
  -spec error(Reason, Args) -> no_return().

  -doc """
  Raises an exception of class error with the reason Reason. Args is expected to be the list of arguments for the current function or the atom none.
  Types: `Reason :: term(), Args :: [term()] | none, Options :: [Option], Option :: {error_info, ErrorInfoMap}, ErrorInfoMap :: #{cause => term(), module => module(), function => atom()}`.
  """.
  -spec error(Reason, Args, Options) -> no_return().

  -doc """
  Raises an exception of class exit with exit reason Reason.
  Types: `Reason :: term()`.
  """.
  -spec exit(Reason) -> no_return().

  -doc """
  Old form of exit_signal/2, with a quirk when sender and receiver are the same.
  Types: `Dest :: pid() | port() | reference(), Reason :: term()`.
  """.
  -spec exit(Dest, Reason) -> true.

  -doc """
  Deprecated form of exit_signal/3, with a quirk when sender and receiver are the same.
  Types: `Dest :: pid() | port() | reference(), Reason :: term(), OptList :: [priority]`.
  """.
  -spec exit(Dest, Reason, OptList) -> true.

  -doc """
  Sends an exit signal with exit reason Reason to the process or port identified by Dest. If Dest is a reference, the exit signal will only affect the identified process if the reference is an active process alias of a process executing on an OTP 28.0 node or newer.
  Types: `Pid :: pid() | port() | reference(), Reason :: term()`.
  """.
  -spec exit_signal(Pid, Reason) -> true.

  -doc """
  Provides an option list for modification of the functionality provided by the exit_signal/2 BIF. The Dest and Reason arguments has the same meaning as when passed to exit_signal/2.
  Types: `Dest :: pid() | port() | reference(), Reason :: term(), OptList :: [priority]`.
  """.
  -spec exit_signal(Dest, Reason, OptList) -> true.

  -doc """
  Calculates, without doing the encoding, the maximum byte size for a term encoded in the Erlang external term format.
  Types: `Term :: term()`.
  """.
  -spec external_size(Term) -> non_neg_integer().

  -doc """
  Calculates, without doing the encoding, the maximum byte size for a term encoded in the Erlang external term format.
  Types: `Term :: term(), Options :: [compressed | {compressed, Level :: 0..9} | deterministic | {minor_version, Version :: 0..2} | local]`.
  """.
  -spec external_size(Term, Options) -> non_neg_integer().

  -doc """
  Returns a float by converting Number to a float.
  Types: `Number :: number()`.
  """.
  -spec float(Number) -> float().

  -doc """
  Equivalent to float_to_binary(Float, [{scientific, 20}]).
  Types: `Float :: float()`.
  """.
  -spec float_to_binary(Float) -> binary().

  -doc """
  Returns a binary corresponding to the text representation of Float using fixed decimal point formatting.
  Types: `Float :: float(), Options :: [Option], Option :: {decimals, Decimals :: 0..253} | {scientific, Decimals :: 0..249} | compact | short`.
  """.
  -spec float_to_binary(Float, Options) -> binary().

  -doc """
  Equivalent to float_to_list(Float, [{scientific, 20}]).
  Types: `Float :: float()`.
  """.
  -spec float_to_list(Float) -> string().

  -doc """
  Returns a string corresponding to the text representation of Float using fixed decimal point formatting.
  Types: `Float :: float(), Options :: [Option], Option :: {decimals, Decimals :: 0..253} | {scientific, Decimals :: 0..249} | compact | short`.
  """.
  -spec float_to_list(Float, Options) -> string().

  -doc """
  Returns the largest integer not greater than Number.
  Types: `Number :: number()`.
  """.
  -spec floor(Number) -> integer().

  -doc """
  Returns a list with information about the fun Fun.
  Types: `Fun :: function(), Item :: arity | env | index | name | module | new_index | new_uniq | pid | type | uniq, Info :: term()`.
  """.
  -spec fun_info(Fun) -> [{Item, Info}].

  -doc """
  Returns information about Fun as specified by Item, in the form {Item,Info}.
  Types: `Fun :: function(), Item :: fun_info_item(), Info :: term()`.
  """.
  -spec fun_info(Fun, Item) -> {Item, Info}.

  -doc """
  Returns String that represents the code that created Fun.
  Types: `Fun :: function()`.
  """.
  -spec fun_to_list(Fun) -> String :: string().

  -doc """
  Returns true if the module Module is current and contains an exported function Function/Arity, or if there is a BIF (a built-in function implemented in C) with the specified name, otherwise returns false.
  Types: `Module :: module(), Function :: atom(), Arity :: arity()`.
  """.
  -spec function_exported(Module, Function, Arity) -> boolean().

  -doc """
  Forces an immediate garbage collection of the executing process.
  """.
  -spec garbage_collect() -> true.

  -doc """
  Equivalent to garbage_collect(Pid, []).
  Types: `Pid :: pid(), GCResult :: boolean()`.
  """.
  -spec garbage_collect(Pid) -> GCResult.

  -doc """
  Garbage collects the node local process identified by Pid.
  Types: `Pid :: pid(), RequestId :: term(), Option :: {async, RequestId} | {type, major | minor}, OptionList :: [Option], GCResult :: boolean()`.
  """.
  -spec garbage_collect(Pid, OptionList) -> GCResult | async.

  -doc """
  Returns the process dictionary as a list of {Key, Val} tuples. The items in the returned list can be in any order.
  Types: `Key :: term(), Val :: term()`.
  """.
  -spec get() -> [{Key, Val}].

  -doc """
  Returns the value Val associated with Key in the process dictionary, or undefined if Key does not exist.
  Types: `Key :: term(), Val :: term()`.
  """.
  -spec get(Key) -> Val | undefined.

  -doc """
  Returns the magic cookie of the local node if the node is alive, otherwise the atom nocookie. This value is set by set_cookie/1.
  Types: `Cookie :: atom()`.
  """.
  -spec get_cookie() -> Cookie | nocookie.

  -doc """
  Returns the magic cookie for node Node if the local node is alive, otherwise the atom nocookie. This value is set by set_cookie/2.
  Types: `Node :: node(), Cookie :: atom()`.
  """.
  -spec get_cookie(Node) -> Cookie | nocookie.

  -doc """
  Returns a list of all keys present in the process dictionary. The items in the returned list can be in any order.
  Types: `Key :: term()`.
  """.
  -spec get_keys() -> [Key].

  -doc """
  Returns a list of keys that are associated with the value Val in the process dictionary. The items in the returned list can be in any order.
  Types: `Val :: term(), Key :: term()`.
  """.
  -spec get_keys(Val) -> [Key].

  -doc """
  Returns the process identifier of the group leader for the process evaluating the function.
  """.
  -spec group_leader() -> pid().

  -doc """
  Sets the group leader of Pid to GroupLeader. Typically, this is used when a process started from a certain shell is to have another group leader than init.
  Types: `GroupLeader :: pid(), Pid :: pid()`.
  """.
  -spec group_leader(GroupLeader, Pid) -> true.

  -doc """
  Equivalent to calling halt(0, []).
  """.
  -spec halt() -> no_return().

  -doc """
  Equivalent to calling halt(HaltType, []).
  """.
  -spec halt(Status :: non_neg_integer()) -> no_return(); (Abort :: abort) -> no_return(); (CrashDumpSlogan :: string()) -> no_return().

  -doc """
  Halt the runtime system.
  """.
  -spec halt(Status :: non_neg_integer(), Options :: halt_options()) -> no_return(); (Abort :: abort, Options :: halt_options()) -> no_return(); (CrashDumpSlogan :: string(), Options :: halt_options()) -> no_return().

  -doc """
  Returns the first element of List.
  Types: `List :: nonempty_maybe_improper_list(), Head :: term()`.
  """.
  -spec hd(List) -> Head.

  -doc """
  Puts the calling process into a wait state where its memory allocation has been reduced as much as possible. This is useful if the process does not expect to receive any messages soon.
  """.
  -spec hibernate() -> ok.

  -doc """
  Puts the calling process into a wait state where its memory allocation has been reduced as much as possible. This is useful if the process does not expect to receive any messages soon.
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec hibernate(Module, Function, Args) -> no_return().

  -doc """
  Returns a new tuple with element Term inserted at position Index in tuple Tuple1.
  Types: `Index :: pos_integer(), Tuple1 :: tuple(), Tuple2 :: tuple(), Term :: term()`.
  """.
  -spec insert_element(Index, Tuple1, Term) -> Tuple2.

  -doc """
  Returns a binary corresponding to the text representation of Integer.
  Types: `Integer :: integer()`.
  """.
  -spec integer_to_binary(Integer) -> binary().

  -doc """
  Returns a binary corresponding to the text representation of Integer in base Base.
  Types: `Integer :: integer(), Base :: 2..36`.
  """.
  -spec integer_to_binary(Integer, Base) -> binary().

  -doc """
  Returns a string corresponding to the text representation of Integer.
  Types: `Integer :: integer()`.
  """.
  -spec integer_to_list(Integer) -> string().

  -doc """
  Returns a string corresponding to the text representation of Integer in base Base.
  Types: `Integer :: integer(), Base :: 2..36`.
  """.
  -spec integer_to_list(Integer, Base) -> string().

  -doc """
  Returns the size in bytes of the binary that would result from iolist_to_binary(Item).
  Types: `Item :: iolist() | binary()`.
  """.
  -spec iolist_size(Item) -> non_neg_integer().

  -doc """
  Returns a binary constructed from the integers and binaries in IoListOrBinary.
  Types: `IoListOrBinary :: iolist() | binary()`.
  """.
  -spec iolist_to_binary(IoListOrBinary) -> binary().

  -doc """
  Returns an iovec that is made from the integers and binaries in IoListOrBinary.
  Types: `IoListOrBinary :: iolist() | binary()`.
  """.
  -spec iolist_to_iovec(IoListOrBinary) -> iovec().

  -doc """
  Returns true if the local node is alive (that is, if the node can be part of a distributed system), otherwise false. A node is alive if it is started with:
  """.
  -spec is_alive() -> boolean().

  -doc """
  Returns true if Term is an atom; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_atom(Term) -> boolean().

  -doc """
  Returns true if Term is a binary; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_binary(Term) -> boolean().

  -doc """
  Returns true if Term is a bitstring (including a binary); otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_bitstring(Term) -> boolean().

  -doc """
  Returns true if Term is the atom true or false; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_boolean(Term) -> boolean().

  -doc """
  This BIF is useful for builders of cross-reference tools.
  Types: `Module :: module(), Function :: atom(), Arity :: arity()`.
  """.
  -spec is_builtin(Module, Function, Arity) -> boolean().

  -doc """
  Returns true if Term is a floating point number; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_float(Term) -> boolean().

  -doc """
  Returns true if Term is a fun; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_function(Term) -> boolean().

  -doc """
  Returns true if Term is a fun that can be applied with Arity number of arguments; otherwise, returns false.
  Types: `Term :: term(), Arity :: arity()`.
  """.
  -spec is_function(Term, Arity) -> boolean().

  -doc """
  Returns true if Term is an integer; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_integer(Term) -> boolean().

  -doc """
  Returns true if Term, LB, and UB all evaluate to integers, and Term is between LB and UB inclusive; otherwise, returns false.
  Types: `Term :: integer(), LB :: integer(), UB :: integer()`.
  """.
  -spec is_integer(Term, LB, UB) -> boolean().

  -doc """
  Returns true if Term is a list with zero or more elements; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_list(Term) -> boolean().

  -doc """
  Returns true if Term is a map; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_map(Term) -> boolean().

  -doc """
  Returns true if map Map contains Key and returns false if it does not contain the Key.
  Types: `Key :: term(), Map :: map()`.
  """.
  -spec is_map_key(Key, Map) -> boolean().

  -doc """
  Returns true if Term is an integer or a floating point number; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_number(Term) -> boolean().

  -doc """
  Returns true if Term is a process identifier; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_pid(Term) -> boolean().

  -doc """
  Returns true if Term is a port identifier; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_port(Term) -> boolean().

  -doc """
  Pid must refer to a process at the local node.
  Types: `Pid :: pid()`.
  """.
  -spec is_process_alive(Pid) -> boolean().

  -doc """
  Returns true if Term is a native record; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_record(Term) -> boolean().

  -doc """
  Returns true if Term is either a tuple record or a native record named Name; otherwise, returns false.
  Types: `Term :: term(), Name :: atom()`.
  """.
  -spec is_record(Term, Name) -> boolean().

  -doc """
  Returns true either if Term is a native record defined in module Module with name Name, or if Term is a tuple, its first element is Name, and its size is Arity; otherwise, returns false.
  """.
  -spec is_record(Term :: dynamic(), Module :: module(), Name :: atom()) -> boolean(); (Term :: dynamic(), Name :: atom(), Arity :: non_neg_integer()) -> boolean().

  -doc """
  Returns true if Term is a reference; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_reference(Term) -> boolean().

  -doc """
  Returns true if Term is a tuple; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_tuple(Term) -> boolean().

  -doc """
  Returns the length of List.
  Types: `List :: [term()]`.
  """.
  -spec length(List) -> non_neg_integer().

  -doc """
  Sets up and activates a link between the calling process and another process or a port identified by PidOrPort.
  Types: `PidOrPort :: pid() | port()`.
  """.
  -spec link(PidOrPort) -> true.

  -doc """
  Provides an option list for modification of the link functionality provided by link/1. The PidOrPort argument has the same meaning as when passed to link/1.
  Types: `PidOrPort :: pid() | port()`.
  """.
  -spec link(PidOrPort, [link_option()]) -> true.

  -doc """
  Returns the atom whose text representation is String, creating a new atom if necessary.
  Types: `String :: string()`.
  """.
  -spec list_to_atom(String) -> atom().

  -doc """
  Returns a binary made from the integers and binaries in IoList.
  Types: `IoList :: iolist()`.
  """.
  -spec list_to_binary(IoList) -> binary().

  -doc """
  Returns a bitstring made from the integers and bitstrings in BitstringList.
  Types: `BitstringList :: bitstring_list()`.
  """.
  -spec list_to_bitstring(BitstringList) -> bitstring().

  -doc """
  Returns the atom whose text representation is String, but only if there already exists such atom.
  Types: `String :: string()`.
  """.
  -spec list_to_existing_atom(String) -> atom().

  -doc """
  Returns the float whose text representation is String.
  Types: `String :: string()`.
  """.
  -spec list_to_float(String) -> float().

  -doc """
  Returns an integer whose text representation is String.
  Types: `String :: string()`.
  """.
  -spec list_to_integer(String) -> integer().

  -doc """
  Returns an integer whose text representation in base Base is String.
  Types: `String :: string(), Base :: 2..36`.
  """.
  -spec list_to_integer(String, Base) -> integer().

  -doc """
  Returns a process identifier whose text representation is a String.
  Types: `String :: string()`.
  """.
  -spec list_to_pid(String) -> pid().

  -doc """
  Returns a port identifier whose text representation is a String.
  Types: `String :: string()`.
  """.
  -spec list_to_port(String) -> port().

  -doc """
  Returns a reference whose text representation is a String.
  Types: `String :: string()`.
  """.
  -spec list_to_ref(String) -> reference().

  -doc """
  Returns a tuple whose elements are the elements of List.
  Types: `List :: [term()]`.
  """.
  -spec list_to_tuple(List) -> tuple().

  -doc """
  Loads Module described by the object code contained within Binary.
  Types: `Module :: module(), Binary :: binary(), Reason :: badfile | not_purged | on_load | {features_not_allowed, [atom()]}`.
  """.
  -spec load_module(Module, Binary) -> {module, Module} | {error, Reason}.

  -doc """
  Loads and links a dynamic library containing native implemented functions (NIFs) for a module.
  Types: `Path :: string(), LoadInfo :: term(), Error :: {error, {Reason, Text :: string()}}, Reason :: load_failed | bad_lib | load | reload | upgrade | old_code`.
  """.
  -spec load_nif(Path, LoadInfo) -> ok | Error.

  -doc """
  Returns a list of all loaded Erlang modules (current and old code), including preloaded modules.
  Types: `Module :: module()`.
  """.
  -spec loaded() -> [Module].

  -doc """
  Returns the current local date and time, {{Year, Month, Day}, {Hour, Minute, Second}}.
  Types: `DateTime :: calendar:datetime()`.
  """.
  -spec localtime() -> DateTime.

  -doc """
  Converts local date and time to Universal Time Coordinated (UTC), if supported by the underlying OS. Otherwise no conversion is done and Localtime is returned.
  Types: `Localtime :: calendar:datetime(), Universaltime :: calendar:datetime()`.
  """.
  -spec localtime_to_universaltime(Localtime) -> Universaltime.

  -doc """
  Converts local date and time to Universal Time Coordinated (UTC) as erlang:localtime_to_universaltime/1, but the caller decides if Daylight Saving Time is active.
  Types: `Localtime :: calendar:datetime(), Universaltime :: calendar:datetime(), IsDst :: true | false | undefined`.
  """.
  -spec localtime_to_universaltime(Localtime, IsDst) -> Universaltime.

  -doc """
  Returns a unique reference.
  """.
  -spec make_ref() -> reference().

  -doc """
  Creates a new tuple of the specified Arity, where all elements are InitialValue.
  Types: `Arity :: arity(), InitialValue :: term()`.
  """.
  -spec make_tuple(Arity, InitialValue) -> tuple().

  -doc """
  Creates a tuple of size Arity, where each element has value DefaultValue, and then fills in values from InitList.
  Types: `Arity :: arity(), DefaultValue :: term(), InitList :: [{Position :: pos_integer(), term()}]`.
  """.
  -spec make_tuple(Arity, DefaultValue, InitList) -> tuple().

  -doc """
  Returns value Value associated with Key if Map contains Key.
  Types: `Map :: map(), Key :: any(), Value :: any()`.
  """.
  -spec map_get(Key, Map) -> Value.

  -doc """
  Returns the number of key-value pairs in Map.
  Types: `Map :: map()`.
  """.
  -spec map_size(Map) -> non_neg_integer().

  -doc """
  Tests a match specification used in calls to ets:select/2 and trace:function/4.
  Types: `MatchAgainst :: [term()] | tuple(), MatchSpec :: term(), Type :: table | trace, TestResult :: {ok, term(), [return_trace], [{error | warning, string()}]} | {error, [{error | warning, string()}]}`.
  """.
  -spec match_spec_test(MatchAgainst, MatchSpec, Type) -> TestResult.

  -doc """
  Returns the largest of Term1 and Term2.
  Types: `Term1 :: term(), Term2 :: term(), Maximum :: term()`.
  """.
  -spec max(Term1, Term2) -> Maximum.

  -doc """
  Computes an MD5 message digest from Data, where the length of the digest is 128 bits (16 bytes). Data is a binary or a list of small integers and binaries.
  Types: `Data :: iodata(), Digest :: binary()`.
  """.
  -spec md5(Data) -> Digest.

  -doc """
  Finishes the update of an MD5 Context and returns the computed MD5 message digest.
  Types: `Context :: binary(), Digest :: binary()`.
  """.
  -spec md5_final(Context) -> Digest.

  -doc """
  Creates an MD5 context, to be used in the following calls to md5_update/2.
  Types: `Context :: binary()`.
  """.
  -spec md5_init() -> Context.

  -doc """
  Update an MD5 Context with Data and returns a NewContext.
  Types: `Context :: binary(), Data :: iodata(), NewContext :: binary()`.
  """.
  -spec md5_update(Context, Data) -> NewContext.

  -doc """
  Returns a list with information about memory dynamically allocated by the Erlang emulator.
  Types: `Type :: memory_type(), Size :: non_neg_integer()`.
  """.
  -spec memory() -> [{Type, Size}].

  -doc """
  Returns the memory size in bytes allocated for memory of type Type. The argument can also be specified as a list of memory_type/0 atoms, in which case a corresponding list of {memory_type(), Size :: integer >= 0} tuples is returned.
  """.
  -spec memory(Type :: memory_type()) -> non_neg_integer(); (TypeList :: [memory_type()]) -> [{memory_type(), non_neg_integer()}].

  -doc """
  Returns the smallest of Term1 and Term2.
  Types: `Term1 :: term(), Term2 :: term(), Minimum :: term()`.
  """.
  -spec min(Term1, Term2) -> Minimum.

  -doc """
  Returns true if the module Module is loaded as current code; otherwise, false. It does not attempt to load the module.
  Types: `Module :: module()`.
  """.
  -spec module_loaded(Module) -> boolean().

  -doc """
  Sends a monitor request of type Type to the entity identified by Item.
  Types: `MonitorRef :: reference(); (port, monitor_port_identifier()) -> MonitorRef when MonitorRef :: reference(); (time_offset, clock_service) -> MonitorRef when MonitorRef :: reference()`.
  """.
  -spec monitor(process, monitor_process_identifier()) -> MonitorRef.

  -doc """
  Provides an option list for modification of monitoring functionality provided by monitor/2. The Type and Item arguments have the same meaning as when passed to monitor/2.
  Types: `MonitorRef :: reference(); (port, monitor_port_identifier(), [monitor_option()]) -> MonitorRef when MonitorRef :: reference(); (time_offset, clock_service, [monitor_option()]) -> MonitorRef when MonitorRef :: reference()`.
  """.
  -spec monitor(process, monitor_process_identifier(), [monitor_option()]) -> MonitorRef.

  -doc """
  Monitor the status of the node Node. If Flag is true, monitoring is turned on. If Flag is false, monitoring is turned off.
  Types: `Node :: node(), Flag :: boolean()`.
  """.
  -spec monitor_node(Node, Flag) -> true.

  -doc """
  Behaves as monitor_node/2 except that it allows an extra option to be specified, namely allow_passive_connect.
  Types: `Node :: node(), Flag :: boolean(), Options :: [Option], Option :: allow_passive_connect`.
  """.
  -spec monitor_node(Node, Flag, Options) -> true.

  -doc """
  Returns the current Erlang monotonic time in native time unit. This is a monotonically increasing time since some unspecified point in time.
  """.
  -spec monotonic_time() -> integer().

  -doc """
  Returns the current Erlang monotonic time converted into the Unit passed as argument.
  Types: `Unit :: time_unit()`.
  """.
  -spec monotonic_time(Unit) -> integer().

  -doc """
  Works exactly like error/1, but Dialyzer thinks that this BIF will return an arbitrary term. When used in a stub function for a NIF to generate an exception when the NIF library is not loaded, Dialyzer does not generate false warnings.
  Types: `Reason :: term()`.
  """.
  -spec nif_error(Reason) -> no_return().

  -doc """
  Works exactly like error/2, but Dialyzer thinks that this BIF will return an arbitrary term. When used in a stub function for a NIF to generate an exception when the NIF library is not loaded, Dialyzer does not generate false warnings.
  Types: `Reason :: term(), Args :: [term()]`.
  """.
  -spec nif_error(Reason, Args) -> no_return().

  -doc """
  Returns the name of the local node.
  Types: `Node :: node()`.
  """.
  -spec node() -> Node.

  -doc """
  Returns the node where Arg originates.
  Types: `Arg :: pid() | port() | reference(), Node :: node()`.
  """.
  -spec node(Arg) -> Node.

  -doc """
  Returns a list of all nodes connected to this node through normal connections (that is, hidden nodes are not listed). Same as nodes(visible).
  Types: `Nodes :: [node()]`.
  """.
  -spec nodes() -> Nodes.

  -doc """
  Returns a list of nodes according to the argument specified. The returned result, when the argument is a list, is the list of nodes satisfying the disjunction(s) of the list elements.
  Types: `Arg :: NodeType | [NodeType], NodeType :: visible | hidden | connected | this | known, Nodes :: [node()]`.
  """.
  -spec nodes(Arg) -> Nodes.

  -doc """
  Returns a list of NodeInfo tuples.
  Types: `NodeType :: visible | hidden | connected | this | known, Arg :: NodeType | [NodeType], InfoOpts :: #{connection_id => boolean(), node_type => boolean()}, NodeTypeInfo :: visible | hidden | this | known, ConnectionId :: undefined | integer(), Info :: #{connection_id => ConnectionId, node_type => NodeTypeInfo}, NodeInfo :: {node(), Info}`.
  """.
  -spec nodes(Arg, InfoOpts) -> [NodeInfo].

  -doc """
  Call `erlang:now()` in the erlang module.
  Types: `Timestamp :: timestamp()`.
  """.
  -spec now() -> Timestamp.

  -doc """
  Returns a port identifier as the result of opening a new Erlang port. A port can be seen as an external Erlang process.
  Types: `PortName :: {spawn, Command :: string() | binary()} | {spawn_driver, Command :: string() | binary()} | {spawn_executable, FileName :: file:name_all()} | {fd, In :: non_neg_integer(), Out :: non_neg_integer()}, PortSettings :: [Opt], Opt :: {packet, N :: 1 | 2 | 4} | stream | {line, L :: non_neg_integer()} | {cd, Dir :: string() | binary()} | {env, Env :: [{Name :: os:env_var_name(), Val :: os:env_var_value() | [] | false}]} | {args, [string() | binary()]} | {arg0, string() | binary()} | exit_status | use_stdio | nouse_stdio | stderr_to_stdout | in | out | binary | eof | {parallelism, Boolean :: boolean()} | hide | {busy_limits_port, {non_neg_integer(), non_neg_integer()} | disabled} | {busy_limits_msgq, {non_neg_integer(), non_neg_integer()} | disabled}`.
  """.
  -spec open_port(PortName, PortSettings) -> port().

  -doc """
  Call `erlang:phash(Term, Range)` in the erlang module.
  Types: `Term :: term(), Range :: pos_integer(), Hash :: pos_integer()`.
  """.
  -spec phash(Term, Range) -> Hash.

  -doc """
  Equivalent to phash2(Term, Range).
  Types: `Term :: term(), Hash :: non_neg_integer()`.
  """.
  -spec phash2(Term) -> Hash.

  -doc """
  Returns a hash value for Term.
  Types: `Term :: term(), Range :: pos_integer(), Hash :: non_neg_integer()`.
  """.
  -spec phash2(Term, Range) -> Hash.

  -doc """
  Returns a string corresponding to the text representation of Pid.
  Types: `Pid :: pid()`.
  """.
  -spec pid_to_list(Pid) -> string().

  -doc """
  Performs a synchronous call to a port. The meaning of Operation and Data depends on the port, that is, on the port driver. Not all port drivers support this feature.
  Types: `Port :: port() | atom(), Operation :: integer(), Data :: term()`.
  """.
  -spec port_call(Port, Operation, Data) -> term().

  -doc """
  Closes an open port. Roughly the same as Port ! {self(), close} except for the error behavior (see below), being synchronous, and that the port does not reply with {Port, closed}.
  Types: `Port :: port() | atom()`.
  """.
  -spec port_close(Port) -> true.

  -doc """
  Sends data to a port. Same as Port ! {PortOwner, {command, Data}} except for the error behavior and being synchronous (see below).
  Types: `Port :: port() | atom(), Data :: iodata()`.
  """.
  -spec port_command(Port, Data) -> true.

  -doc """
  Sends data to a port. port_command(Port, Data, []) equals port_command(Port, Data).
  Types: `Port :: port() | atom(), Data :: iodata(), Option :: force | nosuspend, OptionList :: [Option]`.
  """.
  -spec port_command(Port, Data, OptionList) -> boolean().

  -doc """
  Sets the port owner (the connected port) to Pid. Roughly the same as Port ! {Owner, {connect, Pid}} except for the following:
  Types: `Port :: port() | atom(), Pid :: pid()`.
  """.
  -spec port_connect(Port, Pid) -> true.

  -doc """
  Performs a synchronous control operation on a port. The meaning of Operation and Data depends on the port, that is, on the port driver. Not all port drivers support this control feature.
  Types: `Port :: port() | atom(), Operation :: integer(), Data :: iodata()`.
  """.
  -spec port_control(Port, Operation, Data) -> iodata() | binary().

  -doc """
  Returns a list containing tuples with information about Port, or undefined if the port is not open.
  Types: `Port :: port() | atom(), ResultItem :: {registered_name, RegisteredName :: atom()} | {id, Index :: non_neg_integer()} | {connected, Pid :: pid()} | {links, Pids :: [pid()]} | {name, String :: string()} | {input, Bytes :: non_neg_integer()} | {output, Bytes :: non_neg_integer()} | {os_pid, OsPid :: non_neg_integer() | undefined}, Result :: [ResultItem] | undefined`.
  """.
  -spec port_info(Port) -> Result.

  -doc """
  Returns information about Port.
  Types: `Port :: port() | atom(), Pid :: pid(); (Port, Item :: id) -> {id, Index} | undefined when Port :: port() | atom(), Index :: non_neg_integer(); (Port, Item :: input) -> {input, Bytes} | undefined when Port :: port() | atom(), Bytes :: non_neg_integer(); (Port, Item :: links) -> {links, Pids} | undefined when Port :: port() | atom(), Pids :: [pid()]; (Port, Item :: locking) -> {locking, Locking} | undefined when Port :: port() | atom(), Locking :: false | port_level | driver_level; (Port, Item :: memory) -> {memory, Bytes} | undefined when Port :: port() | atom(), Bytes :: non_neg_integer(); (Port, Item :: monitors) -> {monitors, Monitors} | undefined when Port :: port() | atom(), Monitors :: [{process, pid()}]; (Port, Item :: monitored_by) -> {monitored_by, MonitoredBy} | undefined when Port :: port() | atom(), MonitoredBy :: [pid()]; (Port, Item :: name) -> {name, Name} | undefined when Port :: port() | atom(), Name :: string(); (Port, Item :: os_pid) -> {os_pid, OsPid} | undefined when Port :: port() | atom(), OsPid :: non_neg_integer() | undefined; (Port, Item :: output) -> {output, Bytes} | undefined when Port :: port() | atom(), Bytes :: non_neg_integer(); (Port, Item :: parallelism) -> {parallelism, Boolean} | undefined when Port :: port() | atom(), Boolean :: boolean(); (Port, Item :: queue_size) -> {queue_size, Bytes} | undefined when Port :: port() | atom(), Bytes :: non_neg_integer(); (Port, Item :: registered_name) -> {registered_name, RegisteredName} | [] | undefined when Port :: port() | atom(), RegisteredName :: atom()`.
  """.
  -spec port_info(Port, Item :: connected) -> {connected, Pid} | undefined.

  -doc """
  Returns a string corresponding to the text representation of the port identifier Port.
  Types: `Port :: port()`.
  """.
  -spec port_to_list(Port) -> string().

  -doc """
  Returns a list of port identifiers corresponding to all the ports existing on the local node.
  """.
  -spec ports() -> [port()].

  -doc """
  Returns a list of Erlang modules that are preloaded in the run-time system.
  """.
  -spec pre_loaded() -> [module()].

  -doc """
  Writes information about the local process Pid on standard error.
  Types: `Pid :: pid(), Type :: backtrace`.
  """.
  -spec process_display(Pid, Type) -> true.

  -doc """
  Sets the process flag indicated to the specified value. Returns the previous value of the flag.
  Types: `Boolean :: boolean(), OldBoolean :: boolean(); (trap_exit, Boolean) -> OldBoolean when Boolean :: boolean(), OldBoolean :: boolean(); (error_handler, Module) -> OldModule when Module :: atom(), OldModule :: atom(); (fullsweep_after, FullsweepAfter) -> OldFullsweepAfter when FullsweepAfter :: non_neg_integer(), OldFullsweepAfter :: non_neg_integer(); (min_heap_size, MinHeapSize) -> OldMinHeapSize when MinHeapSize :: non_neg_integer(), OldMinHeapSize :: non_neg_integer(); (min_bin_vheap_size, MinBinVHeapSize) -> OldMinBinVHeapSize when MinBinVHeapSize :: non_neg_integer(), OldMinBinVHeapSize :: non_neg_integer(); (max_heap_size, MaxHeapSize) -> OldMaxHeapSize when MaxHeapSize :: max_heap_size(), OldMaxHeapSize :: max_heap_size(); (message_queue_data, MQD) -> OldMQD when MQD :: message_queue_data(), OldMQD :: message_queue_data(); (priority, Level) -> OldLevel when Level :: priority_level(), OldLevel :: priority_level(); (save_calls, N) -> OldN when N :: 0..10000, OldN :: 0..10000; (sensitive, Boolean) -> OldBoolean when Boolean :: boolean(), OldBoolean :: boolean(); ({monitor_nodes, term()}, term()) -> term(); (monitor_nodes, term()) -> term()`.
  """.
  -spec process_flag(async_dist, Boolean) -> OldBoolean.

  -doc """
  Sets certain flags for the process Pid, in the same manner as process_flag/2. Returns the old value of the flag. The valid values for Flag are only a subset of those allowed in process_flag/2, namely save_calls.
  Types: `Pid :: pid(), Flag :: save_calls, Value :: non_neg_integer(), OldValue :: non_neg_integer()`.
  """.
  -spec process_flag(Pid, Flag, Value) -> OldValue.

  -doc """
  Returns a list containing InfoTuples with miscellaneous information about the process identified by Pid, or undefined if the process is not alive.
  Types: `Pid :: pid(), Info :: [InfoTuple] | undefined, InfoTuple :: process_info_result_item()`.
  """.
  -spec process_info(Pid) -> Info.

  -doc """
  Returns information about the process identified by Pid, as specified by Item or ItemList. Returns undefined if the process is not alive.
  Types: `Pid :: pid(), Item :: process_info_item(), InfoTuple :: process_info_result_item(); (Pid, ItemList) -> InfoTupleList | [] | undefined when Pid :: pid(), ItemList :: [Item], Item :: process_info_item(), InfoTupleList :: [InfoTuple], InfoTuple :: process_info_result_item()`.
  """.
  -spec process_info(Pid, Item) -> InfoTuple | [] | undefined.

  -doc """
  Returns a list of process identifiers corresponding to all the processes currently existing on the local node.
  """.
  -spec processes() -> [pid()].

  -doc """
  Returns a processes iterator that can be used in processes_next/1.
  """.
  -spec processes_iterator() -> processes_iter_ref().

  -doc """
  Returns a 2-tuple, consisting of one process identifier and a new processes iterator. If the process iterator has run out of processes in the process table, none will be returned.
  Types: `Iter :: processes_iter_ref(), NewIter :: processes_iter_ref(), Pid :: pid()`.
  """.
  -spec processes_next(Iter) -> {Pid, NewIter} | none.

  -doc """
  Removes old code for Module. Before this BIF is used, check_process_code/2 is to be called to check that no processes execute old code in the module.
  Types: `Module :: atom()`.
  """.
  -spec purge_module(Module) -> true.

  -doc """
  Adds a new Key to the process dictionary, associated with the value Val, and returns undefined. If Key exists, the old value is deleted and replaced by Val, and the function returns the old value.
  Types: `Key :: term(), Val :: term()`.
  """.
  -spec put(Key, Val) -> term().

  -doc """
  Raises an exception of the specified class, reason, and call stack backtrace (stacktrace).
  Types: `Class :: error | exit | throw, Reason :: term(), Stacktrace :: raise_stacktrace()`.
  """.
  -spec raise(Class, Reason, Stacktrace) -> badarg.

  -doc """
  Equivalent to erlang:read_timer(TimerRef, []).
  Types: `TimerRef :: reference(), Time :: non_neg_integer(), Result :: Time | false`.
  """.
  -spec read_timer(TimerRef) -> Result.

  -doc """
  Reads the state of a timer that has been created by either erlang:start_timer or erlang:send_after. TimerRef identifies the timer, and was returned by the BIF that created the timer.
  Types: `TimerRef :: reference(), Async :: boolean(), Option :: {async, Async}, Options :: [Option], Time :: non_neg_integer(), Result :: Time | false`.
  """.
  -spec read_timer(TimerRef, Options) -> Result | ok.

  -doc """
  Returns a string corresponding to the text representation of Ref.
  Types: `Ref :: reference()`.
  """.
  -spec ref_to_list(Ref) -> string().

  -doc """
  Registers the name RegName with a process identifier (pid) or a port identifier in the name registry. RegName, which must be an atom, can be used instead of the pid or port identifier in send operator (RegName ! Message) and most other BIFs that take a pid or port identifies as an argument.
  Types: `RegName :: atom(), PidOrPort :: port() | pid()`.
  """.
  -spec register(RegName, PidOrPort) -> true.

  -doc """
  Returns a list of names that have been registered using register/2.
  Types: `RegName :: atom()`.
  """.
  -spec registered() -> [RegName].

  -doc """
  Decreases the suspend count on the process identified by Suspendee.
  Types: `Suspendee :: pid()`.
  """.
  -spec resume_process(Suspendee) -> true.

  -doc """
  Returns an integer by rounding Number to the nearest integer.
  Types: `Number :: number()`.
  """.
  -spec round(Number) -> integer().

  -doc """
  Returns the process identifier of the calling process.
  """.
  -spec self() -> pid().

  -doc """
  Sends a message and returns Msg. This is the same as using the send operator: Dest ! Msg.
  Types: `Dest :: send_destination(), Msg :: term()`.
  """.
  -spec send(Dest, Msg) -> Msg.

  -doc """
  Either sends a message and returns ok, or does not send the message but returns something else (see below). Otherwise the same as erlang:send/2.
  Types: `Dest :: send_destination(), Msg :: term(), Options :: [nosuspend | noconnect | priority], Res :: ok | nosuspend | noconnect`.
  """.
  -spec send(Dest, Msg, Options) -> Res.

  -doc """
  Equivalent to erlang:send_after(Time, Dest, Msg, []).
  Types: `Time :: non_neg_integer(), Dest :: pid() | atom(), Msg :: term(), TimerRef :: reference()`.
  """.
  -spec send_after(Time, Dest, Msg) -> TimerRef.

  -doc """
  Starts a timer. When the timer expires, the message Msg is sent to the process identified by Dest. Apart from the format of the time-out message, this function works exactly as erlang:start_timer/4.
  Types: `Time :: integer(), Dest :: pid() | atom(), Msg :: term(), Options :: [Option], Abs :: boolean(), Option :: {abs, Abs}, TimerRef :: reference()`.
  """.
  -spec send_after(Time, Dest, Msg, Options) -> TimerRef.

  -doc """
  Send a message without suspending the caller.
  Types: `Dest :: send_destination(), Msg :: term()`.
  """.
  -spec send_nosuspend(Dest, Msg) -> boolean().

  -doc """
  Equivalent to erlang:send(Dest, Msg, [nosuspend | Options]), but with a Boolean return value.
  Types: `Dest :: send_destination(), Msg :: term(), Options :: [noconnect]`.
  """.
  -spec send_nosuspend(Dest, Msg, Options) -> boolean().

  -doc """
  Sets the magic cookie of the local node to the atom Cookie, which is also the cookie for all nodes that have no explicit cookie set with set_cookie/2 Cookie.
  Types: `Cookie :: atom()`.
  """.
  -spec set_cookie(Cookie) -> true.

  -doc """
  Sets the magic cookie for Node to the atom Cookie. If Node is the local node, the function sets the cookie of all other nodes (that have no explicit cookie set with this function) to Cookie.
  Types: `Node :: node(), Cookie :: atom()`.
  """.
  -spec set_cookie(Node, Cookie) -> true.

  -doc """
  Returns a tuple that is a copy of argument Tuple1 with the element specified by integer argument Index (the first element is the element with index 1) replaced by argument Value.
  Types: `Index :: pos_integer(), Tuple1 :: tuple(), Tuple2 :: tuple(), Value :: term()`.
  """.
  -spec setelement(Index, Tuple1, Value) -> Tuple2.

  -doc """
  Returns the number of elements in a tuple or the number of bytes in a binary or bitstring.
  Types: `Item :: tuple() | binary()`.
  """.
  -spec size(Item) -> non_neg_integer().

  -doc """
  Returns the process identifier of a new process started by the application of Fun to the empty list []. Otherwise works like spawn/3.
  Types: `Fun :: function()`.
  """.
  -spec spawn(Fun) -> pid().

  -doc """
  Returns the process identifier of a new process started by the application of Fun to the empty list [] on Node. If Node does not exist, a useless pid is returned. Otherwise works like spawn/3.
  Types: `Node :: node(), Fun :: function()`.
  """.
  -spec spawn(Node, Fun) -> pid().

  -doc """
  Returns the process identifier of a new process started by the application of Module:Function to Args.
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn(Module, Function, Args) -> pid().

  -doc """
  Returns the process identifier (pid) of a new process started by the application of Module:Function to Args on Node. If Node does not exist, a useless pid is returned. Otherwise works like spawn/3.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn(Node, Module, Function, Args) -> pid().

  -doc """
  Returns the process identifier of a new process started by the application of Fun to the empty list []. A link is created between the calling process and the new process, atomically. Otherwise works like spawn/3.
  Types: `Fun :: fun(() -> term())`.
  """.
  -spec spawn_link(Fun) -> pid().

  -doc """
  Returns the process identifier (pid) of a new process started by the application of Fun to the empty list [] on Node. A link is created between the calling process and the new process, atomically. If Node does not exist, a useless pid is returned and an exit signal with reason noconnection is sent to the calling process. Otherwise works like spawn/3.
  Types: `Node :: node(), Fun :: fun(() -> term())`.
  """.
  -spec spawn_link(Node, Fun) -> pid().

  -doc """
  Returns the process identifier of a new process started by the application of Module:Function to Args. A link is created between the calling process and the new process, atomically. Otherwise works like spawn/3.
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn_link(Module, Function, Args) -> pid().

  -doc """
  Returns the process identifier (pid) of a new process started by the application of Module:Function to Args on Node. A link is created between the calling process and the new process, atomically. If Node does not exist, a useless pid is returned and an exit signal with reason noconnection is sent to the calling process. Otherwise works like spawn/3.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn_link(Node, Module, Function, Args) -> pid().

  -doc """
  Returns the process identifier of a new process, started by the application of Fun to the empty list [], and a reference for a monitor created to the new process. Otherwise works like spawn/3.
  Types: `Fun :: function()`.
  """.
  -spec spawn_monitor(Fun) -> {pid(), reference()}.

  -doc """
  Returns the process identifier of a new process, started by the application of Fun to the empty list [] on the node Node, and a reference for a monitor created to the new process. Otherwise works like spawn/3.
  Types: `Node :: node(), Fun :: function()`.
  """.
  -spec spawn_monitor(Node, Fun) -> {pid(), reference()}.

  -doc """
  A new process is started by the application of Module:Function to Args. The process is monitored at the same time. Returns the process identifier and a reference for the monitor. Otherwise works like spawn/3.
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn_monitor(Module, Function, Args) -> {pid(), reference()}.

  -doc """
  A new process is started by the application of Module:Function to Args on the node Node. The process is monitored at the same time. Returns the process identifier and a reference for the monitor. Otherwise works like spawn/3.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn_monitor(Node, Module, Function, Args) -> {pid(), reference()}.

  -doc """
  Returns the process identifier (pid) of a new process started by the application of Fun to the empty list []. Otherwise works like spawn_opt/4.
  Types: `Fun :: function(), Options :: [spawn_opt_option()]`.
  """.
  -spec spawn_opt(Fun, Options) -> pid() | {pid(), reference()}.

  -doc """
  Returns the process identifier (pid) of a new process started by the application of Fun to the empty list [] on Node. If Node does not exist, a useless pid is returned. Otherwise works like spawn_opt/4.
  Types: `Node :: node(), Fun :: function(), Options :: [monitor | {monitor, [monitor_option()]} | link | OtherOption], OtherOption :: term()`.
  """.
  -spec spawn_opt(Node, Fun, Options) -> pid() | {pid(), reference()}.

  -doc """
  Works as spawn/3, except that an extra option list is specified when creating the process.
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Options :: [spawn_opt_option()], Pid :: pid(), MonitorRef :: reference()`.
  """.
  -spec spawn_opt(Module, Function, Args, Options) -> Pid | {Pid, MonitorRef}.

  -doc """
  Returns the process identifier (pid) of a new process started by the application of Module:Function to Args on Node. If Node does not exist, a useless pid is returned. Otherwise works like spawn_opt/4.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()], Options :: [monitor | {monitor, [monitor_option()]} | link | OtherOption], OtherOption :: term()`.
  """.
  -spec spawn_opt(Node, Module, Function, Args, Options) -> pid() | {pid(), reference()}.

  -doc """
  Equivalent to the call spawn_request(node(),Fun,[]). That is, a spawn request on the local node with no options.
  Types: `Fun :: function(), ReqId :: reference()`.
  """.
  -spec spawn_request(Fun) -> ReqId.

  -doc """
  Equivalent to spawn_request(node(),Fun,Options) or spawn_request(Node,Fun,[]) depending on the arguments.
  Types: `Fun :: function(), Option :: {reply_tag, ReplyTag} | {reply, Reply} | spawn_opt_option(), ReplyTag :: term(), Reply :: yes | no | error_only | success_only, Options :: [Option], ReqId :: reference(); (Node, Fun) -> ReqId when Node :: node(), Fun :: function(), ReqId :: reference()`.
  """.
  -spec spawn_request(Fun, Options) -> ReqId.

  -doc """
  Equivalent to spawn_request(Node,erlang,apply,[Fun,[]],Options) or spawn_request(node(),Module,Function,Args,[]) depending on the arguments.
  Types: `Node :: node(), Fun :: function(), Options :: [Option], Option :: monitor | {monitor, [monitor_option()]} | link | {reply_tag, ReplyTag} | {reply, Reply} | OtherOption, ReplyTag :: term(), Reply :: yes | no | error_only | success_only, OtherOption :: term(), ReqId :: reference(); (Module, Function, Args) -> ReqId when Module :: module(), Function :: atom(), Args :: [term()], ReqId :: reference()`.
  """.
  -spec spawn_request(Node, Fun, Options) -> ReqId.

  -doc """
  Equivalent to spawn_request(Node,Module,Function,Args,[]) or spawn_request(node(),Module,Function,Args,Options) depending on the arguments.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()], ReqId :: reference(); (Module, Function, Args, Options) -> ReqId when Module :: module(), Function :: atom(), Args :: [term()], Option :: {reply_tag, ReplyTag} | {reply, Reply} | spawn_opt_option(), ReplyTag :: term(), Reply :: yes | no | error_only | success_only, Options :: [Option], ReqId :: reference()`.
  """.
  -spec spawn_request(Node, Module, Function, Args) -> ReqId.

  -doc """
  Asynchronously send a spawn request. Returns a request identifier ReqId.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()], Options :: [Option], Option :: monitor | {monitor, [monitor_option()]} | link | {reply_tag, ReplyTag} | {reply, Reply} | OtherOption, ReplyTag :: term(), Reply :: yes | no | error_only | success_only, OtherOption :: term(), ReqId :: reference()`.
  """.
  -spec spawn_request(Node, Module, Function, Args, Options) -> ReqId.

  -doc """
  Abandon a previously issued spawn request. ReqId corresponds to a request identifier previously returned by spawn_request() in a call from current process. That is, only the process that has made the request can abandon the request.
  """.
  -spec spawn_request_abandon(ReqId :: reference()) -> boolean().

  -doc """
  Returns a tuple containing the binaries that are the result of splitting Bin into two parts at position Pos.
  Types: `Bin :: binary(), Pos :: non_neg_integer()`.
  """.
  -spec split_binary(Bin, Pos) -> {binary(), binary()}.

  -doc """
  Equivalent to erlang:start_timer(Time, Dest, Msg, []).
  Types: `Time :: non_neg_integer(), Dest :: pid() | atom(), Msg :: term(), TimerRef :: reference()`.
  """.
  -spec start_timer(Time, Dest, Msg) -> TimerRef.

  -doc """
  Starts a timer. When the timer expires, the message {timeout, TimerRef, Msg} is sent to the process identified by Dest.
  Types: `Time :: integer(), Dest :: pid() | atom(), Msg :: term(), Options :: [Option], Abs :: boolean(), Option :: {abs, Abs}, TimerRef :: reference()`.
  """.
  -spec start_timer(Time, Dest, Msg, Options) -> TimerRef.

  -doc """
  Returns statistics about the current system.
  Types: `ActiveTasks :: non_neg_integer(); (active_tasks_all) -> [ActiveTasks] when ActiveTasks :: non_neg_integer(); (context_switches) -> {ContextSwitches, 0} when ContextSwitches :: non_neg_integer(); (exact_reductions) -> {Total_Exact_Reductions, Exact_Reductions_Since_Last_Call} when Total_Exact_Reductions :: non_neg_integer(), Exact_Reductions_Since_Last_Call :: non_neg_integer(); (garbage_collection) -> {Number_of_GCs, Words_Reclaimed, 0} when Number_of_GCs :: non_neg_integer(), Words_Reclaimed :: non_neg_integer(); (io) -> {{input, Input}, {output, Output}} when Input :: non_neg_integer(), Output :: non_neg_integer(); (microstate_accounting) -> [MSAcc_Thread] | undefined when MSAcc_Thread :: #{type := MSAcc_Thread_Type, id := MSAcc_Thread_Id, counters := MSAcc_Counters}, MSAcc_Thread_Type :: async | aux | dirty_io_scheduler | dirty_cpu_scheduler | poll | scheduler, MSAcc_Thread_Id :: non_neg_integer(), MSAcc_Counters :: #{MSAcc_Thread_State => non_neg_integer()}, MSAcc_Thread_State :: alloc | aux | bif | busy_wait | check_io | emulator | ets | gc | gc_fullsweep | nif | other | port | send | sleep | timers; (reductions) -> {Total_Reductions, Reductions_Since_Last_Call} when Total_Reductions :: non_neg_integer(), Reductions_Since_Last_Call :: non_neg_integer(); (run_queue) -> non_neg_integer(); (run_queue_lengths) -> [RunQueueLength] when RunQueueLength :: non_neg_integer(); (run_queue_lengths_all) -> [RunQueueLength] when RunQueueLength :: non_neg_integer(); (runtime) -> {Total_Run_Time, Time_Since_Last_Call} when Total_Run_Time :: non_neg_integer(), Time_Since_Last_Call :: non_neg_integer(); (scheduler_wall_time) -> [{SchedulerId, ActiveTime, TotalTime}] | undefined when SchedulerId :: pos_integer(), ActiveTime :: non_neg_integer(), TotalTime :: non_neg_integer(); (scheduler_wall_time_all) -> [{SchedulerId, ActiveTime, TotalTime}] | undefined when SchedulerId :: pos_integer(), ActiveTime :: non_neg_integer(), TotalTime :: non_neg_integer(); (total_active_tasks) -> ActiveTasks when ActiveTasks :: non_neg_integer(); (total_active_tasks_all) -> ActiveTasks when ActiveTasks :: non_neg_integer(); (total_run_queue_lengths) -> TotalRunQueueLengths when TotalRunQueueLengths :: non_neg_integer(); (total_run_queue_lengths_all) -> TotalRunQueueLengths when TotalRunQueueLengths :: non_neg_integer(); (wall_clock) -> {Total_Wallclock_Time, Wallclock_Time_Since_Last_Call} when Total_Wallclock_Time :: non_neg_integer(), Wallclock_Time_Since_Last_Call :: non_neg_integer()`.
  """.
  -spec statistics(active_tasks) -> [ActiveTasks].

  -doc """
  Suspends the process identified by Suspendee. Equivalent to calling erlang:suspend_process(Suspendee, []).
  Types: `Suspendee :: pid()`.
  """.
  -spec suspend_process(Suspendee) -> true.

  -doc """
  Increases the suspend count on the process identified by Suspendee and puts it in the suspended state if it is not already in that state. 
  Types: `Suspendee :: pid(), OptList :: [Opt], Opt :: unless_suspending | asynchronous | {asynchronous, term()}`.
  """.
  -spec suspend_process(Suspendee, OptList) -> boolean().

  -doc """
  Sets a system flag to the given value.
  Types: `Depth :: non_neg_integer(), OldDepth :: non_neg_integer(); (cpu_topology, CpuTopology) -> OldCpuTopology when CpuTopology :: cpu_topology(), OldCpuTopology :: cpu_topology(); (dirty_cpu_schedulers_online, DirtyCPUSchedulersOnline) -> OldDirtyCPUSchedulersOnline when DirtyCPUSchedulersOnline :: pos_integer(), OldDirtyCPUSchedulersOnline :: pos_integer(); (erts_alloc, {Alloc, F, V}) -> ok | notsup when Alloc :: atom(), F :: atom(), V :: integer(); (fullsweep_after, Number) -> OldNumber when Number :: non_neg_integer(), OldNumber :: non_neg_integer(); (microstate_accounting, Action) -> OldState when Action :: true | false | reset, OldState :: true | false; (min_heap_size, MinHeapSize) -> OldMinHeapSize when MinHeapSize :: non_neg_integer(), OldMinHeapSize :: non_neg_integer(); (min_bin_vheap_size, MinBinVHeapSize) -> OldMinBinVHeapSize when MinBinVHeapSize :: non_neg_integer(), OldMinBinVHeapSize :: non_neg_integer(); (max_heap_size, MaxHeapSize) -> OldMaxHeapSize when MaxHeapSize :: max_heap_size(), OldMaxHeapSize :: max_heap_size(); (multi_scheduling, BlockState) -> OldBlockState when BlockState :: block | unblock | block_normal | unblock_normal, OldBlockState :: blocked | disabled | enabled; (outstanding_system_requests_limit, NewLimit) -> OldLimit when NewLimit :: 1..134217727, OldLimit :: 1..134217727; (scheduler_bind_type, How) -> OldBindType when How :: scheduler_bind_type() | default_bind, OldBindType :: scheduler_bind_type(); (scheduler_wall_time, Boolean) -> OldBoolean when Boolean :: boolean(), OldBoolean :: boolean(); (schedulers_online, SchedulersOnline) -> OldSchedulersOnline when SchedulersOnline :: pos_integer(), OldSchedulersOnline :: pos_integer(); (system_logger, Logger) -> PrevLogger when Logger :: logger | undefined | pid(), PrevLogger :: logger | undefined | pid(); (trace_control_word, TCW) -> OldTCW when TCW :: non_neg_integer(), OldTCW :: non_neg_integer(); (time_offset, finalize) -> OldState when OldState :: preliminary | final | volatile; (internal_cpu_topology, term()) -> term(); (sequential_tracer, Tracer) -> PrevTracer | false when Tracer :: pid() | port() | {module(), term()} | false, PrevTracer :: pid() | port() | {module(), term()} | false; (reset_seq_trace, true) -> true`.
  """.
  -spec system_flag(backtrace_depth, Depth) -> OldDepth.

  -doc """
  Returns information about the current system.
  Types: `Allocator :: undefined | glibc, Version :: [non_neg_integer()], Features :: [atom()], Settings :: [{Subsystem :: atom(), [{Parameter :: atom(), Value :: term()}]}]; ({allocator, Alloc}) -> [_] when Alloc :: atom(); (alloc_util_allocators) -> [Alloc] when Alloc :: atom(); ({allocator_sizes, Alloc}) -> [_] when Alloc :: atom(); (atom_count) -> pos_integer(); (atom_limit) -> pos_integer(); (build_type) -> opt | debug | gcov | valgrind | gprof | lcnt | frmptr; (c_compiler_used) -> {atom(), term()}; (check_io) -> [_]; (cpu_topology) -> CpuTopology when CpuTopology :: cpu_topology(); ({cpu_topology, defined | detected | used}) -> CpuTopology when CpuTopology :: cpu_topology(); (cpu_quota) -> pos_integer() | unknown; (creation) -> integer(); (debug_compiled) -> boolean(); (delayed_node_table_gc) -> infinity | non_neg_integer(); (dirty_cpu_schedulers) -> non_neg_integer(); (dirty_cpu_schedulers_online) -> non_neg_integer(); (dirty_io_schedulers) -> non_neg_integer(); (dist) -> binary(); (dist_buf_busy_limit) -> non_neg_integer(); (dist_ctrl) -> [{Node :: node(), ControllingEntity :: port() | pid()}]; (driver_version) -> string(); (dynamic_trace) -> none | dtrace | systemtap; (dynamic_trace_probes) -> boolean(); (eager_check_io) -> boolean(); (embedded_3pps) -> #{included := [atom()], excluded := [atom()]}; (emu_flavor) -> emu | jit; (emu_type) -> opt | debug | gcov | valgrind | gprof | lcnt | frmptr; (end_time) -> non_neg_integer(); (ets_count) -> pos_integer(); (ets_limit) -> pos_integer(); (fullsweep_after) -> {fullsweep_after, non_neg_integer()}; (garbage_collection) -> garbage_collection_defaults(); (heap_sizes) -> [non_neg_integer()]; (heap_type) -> private; (info) -> binary(); (kernel_poll) -> boolean(); (loaded) -> binary(); (logical_processors | logical_processors_available | logical_processors_online) -> unknown | pos_integer(); (machine) -> string(); (max_heap_size) -> {max_heap_size, MaxHeapSize :: max_heap_size()}; (message_queue_data) -> message_queue_data(); (min_heap_size) -> {min_heap_size, MinHeapSize :: pos_integer()}; (min_bin_vheap_size) -> {min_bin_vheap_size, MinBinVHeapSize :: pos_integer()}; (modified_timing_level) -> integer() | undefined; (multi_scheduling) -> disabled | blocked | blocked_normal | enabled; (multi_scheduling_blockers) -> [Pid :: pid()]; (nif_version) -> string(); (normal_multi_scheduling_blockers) -> [Pid :: pid()]; (otp_release) -> string(); (os_monotonic_time_source) -> [{atom(), term()}]; (os_system_time_source) -> [{atom(), term()}]; (outstanding_system_requests_limit) -> 1..134217727; (port_parallelism) -> boolean(); (port_count) -> non_neg_integer(); (port_limit) -> pos_integer(); (process_count) -> pos_integer(); (process_limit) -> pos_integer(); (procs) -> binary(); (scheduler_bind_type) -> scheduler_bind_type(); (scheduler_bindings) -> tuple(); (scheduler_id) -> SchedulerId :: pos_integer(); (schedulers | schedulers_online) -> pos_integer(); (smp_support) -> boolean(); (start_time) -> integer(); (system_architecture) -> string(); (system_logger) -> logger | undefined | pid(); (system_version) -> string(); (threads) -> boolean(); (thread_pool_size) -> non_neg_integer(); (time_correction) -> true | false; (time_offset) -> preliminary | final | volatile; (time_warp_mode) -> no_time_warp | single_time_warp | multi_time_warp; (tolerant_timeofday) -> enabled | disabled; (trace_control_word) -> non_neg_integer(); (update_cpu_info) -> changed | unchanged; (version) -> string(); (wordsize | {wordsize, internal} | {wordsize, external}) -> 4 | 8; (async_dist) -> boolean(); (halt_flush_timeout) -> non_neg_integer() | infinity`.
  """.
  -spec system_info(allocated_areas) -> [tuple()]; (allocator) -> {Allocator, Version, Features, Settings}.

  -doc """
  Returns the current system monitoring settings set by erlang:system_monitor/2 as {MonitorPid, Options}, or undefined if no settings exist.
  Types: `MonSettings :: undefined | {MonitorPid, Options}, MonitorPid :: pid(), Options :: [system_monitor_option()]`.
  """.
  -spec system_monitor() -> MonSettings.

  -doc """
  When called with argument undefined, all system performance monitoring settings are cleared.
  Types: `Arg :: undefined | {MonitorPid, Options}, MonSettings :: undefined | {MonitorPid, Options}, MonitorPid :: pid(), Options :: [system_monitor_option()]`.
  """.
  -spec system_monitor(Arg) -> MonSettings.

  -doc """
  Sets the system event monitoring options. MonitorPid is a local process identifier (pid) receiving system monitor messages.
  Types: `MonitorPid :: pid(), Options :: [system_monitor_option()], MonSettings :: undefined | {OldMonitorPid, OldOptions}, OldMonitorPid :: pid(), OldOptions :: [system_monitor_option()]`.
  """.
  -spec system_monitor(MonitorPid, Options) -> MonSettings.

  -doc """
  Returns the current system profiling settings set by erlang:system_profile/2 as {ProfilerPid, Options}, or undefined if there are no settings. The order of the options can be different from the one that was set.
  Types: `ProfilerSettings :: undefined | {ProfilerPid, Options}, ProfilerPid :: pid() | port(), Options :: [system_profile_option()]`.
  """.
  -spec system_profile() -> ProfilerSettings.

  -doc """
  Sets system profiler options. ProfilerPid is a local process identifier (pid) or port receiving profiling messages. The receiver is excluded from all profiling. The second argument is a list of profiling options:
  Types: `ProfilerPid :: pid() | port() | undefined, Options :: [system_profile_option()], ProfilerSettings :: undefined | {pid() | port(), [system_profile_option()]}`.
  """.
  -spec system_profile(ProfilerPid, Options) -> ProfilerSettings.

  -doc """
  Returns current Erlang system time in native time unit.
  """.
  -spec system_time() -> integer().

  -doc """
  Returns current Erlang system time converted into the Unit passed as argument.
  Types: `Unit :: time_unit()`.
  """.
  -spec system_time(Unit) -> integer().

  -doc """
  Returns a binary data object that is the result of encoding Term according to the Erlang external term format.
  Types: `Term :: term()`.
  """.
  -spec term_to_binary(Term) -> ext_binary().

  -doc """
  Returns a binary data object that is the result of encoding Term according to the Erlang external term format.
  Types: `Term :: term(), Options :: [compressed | {compressed, Level :: 0..9} | deterministic | {minor_version, Version :: 0..2} | local]`.
  """.
  -spec term_to_binary(Term, Options) -> ext_binary().

  -doc """
  Returns the encoding of Term according to the Erlang external term format as ext_iovec/0.
  Types: `Term :: term()`.
  """.
  -spec term_to_iovec(Term) -> ext_iovec().

  -doc """
  Returns the encoding of Term according to the Erlang external term format as ext_iovec/0.
  Types: `Term :: term(), Options :: [compressed | {compressed, Level :: 0..9} | deterministic | {minor_version, Version :: 0..2} | local]`.
  """.
  -spec term_to_iovec(Term, Options) -> ext_iovec().

  -doc """
  Raises an exception of class throw. Intended to be used to do non-local returns from functions.
  Types: `Any :: term()`.
  """.
  -spec throw(Any) -> no_return().

  -doc """
  Returns the current time as {Hour, Minute, Second}.
  Types: `Time :: calendar:time()`.
  """.
  -spec time() -> Time.

  -doc """
  Returns the current time offset between Erlang monotonic time and Erlang system time in native time unit. Current time offset added to an Erlang monotonic time gives corresponding Erlang system time.
  """.
  -spec time_offset() -> integer().

  -doc """
  Returns the current time offset between Erlang monotonic time and Erlang system time converted into the Unit passed as argument.
  Types: `Unit :: time_unit()`.
  """.
  -spec time_offset(Unit) -> integer().

  -doc """
  Returns current Erlang system time on the format {MegaSecs, Secs, MicroSecs}.
  Types: `Timestamp :: timestamp()`.
  """.
  -spec timestamp() -> Timestamp.

  -doc """
  Returns the tail of List, which is the list without its first element.
  Types: `List :: nonempty_maybe_improper_list(), Tail :: term()`.
  """.
  -spec tl(List) -> Tail.

  -doc """
  Turn on or off trace flags on processes or ports for the static legacy trace session.
  Types: `PidPortSpec :: pid() | port() | all | processes | ports | existing | existing_processes | existing_ports | new | new_processes | new_ports, How :: boolean(), FlagList :: [trace_flag()]`.
  """.
  -spec trace(PidPortSpec, How, FlagList) -> integer().

  -doc """
  Calling this function makes sure all trace messages have been delivered.
  Types: `Tracee :: pid() | all, Ref :: reference()`.
  """.
  -spec trace_delivered(Tracee) -> Ref.

  -doc """
  Returns trace information about a port, process, function, or event for the static legacy trace session.
  Types: `PidPortFuncEvent :: pid() | port() | new | new_processes | new_ports | {Module, Function, Arity} | on_load | send | 'receive', Module :: module(), Function :: atom(), Arity :: arity(), Item :: flags | tracer | traced | match_spec | meta | meta_match_spec | call_count | call_time | call_memory | all, Res :: trace_info_return()`.
  """.
  -spec trace_info(PidPortFuncEvent, Item) -> Res.

  -doc """
  Equivalent to erlang:trace_pattern(Event, MatchSpec, []), retained for backward compatibility.
  Types: `MFA :: trace_pattern_mfa() | send | 'receive', MatchSpec :: (MatchSpecList :: trace_match_spec()) | boolean() | restart | pause`.
  """.
  -spec trace_pattern(MFA, MatchSpec) -> non_neg_integer().

  -doc """
  Set trace pattern for call, send and receive tracing on the static legacy trace session.
  Types: `MatchSpec :: (MatchSpecList :: trace_match_spec()) | boolean(); ('receive', MatchSpec, []) -> non_neg_integer() when MatchSpec :: (MatchSpecList :: trace_match_spec()) | boolean(); (MFA, MatchSpec, FlagList) -> non_neg_integer() when MFA :: trace_pattern_mfa(), MatchSpec :: (MatchSpecList :: trace_match_spec()) | boolean() | restart | pause, FlagList :: [trace_pattern_flag()]`.
  """.
  -spec trace_pattern(send, MatchSpec, []) -> non_neg_integer().

  -doc """
  Truncates the decimals of Number.
  Types: `Number :: number()`.
  """.
  -spec trunc(Number) -> integer().

  -doc """
  Returns the number of elements in Tuple.
  Types: `Tuple :: tuple()`.
  """.
  -spec tuple_size(Tuple) -> non_neg_integer().

  -doc """
  Returns a list corresponding to Tuple.
  Types: `Tuple :: tuple()`.
  """.
  -spec tuple_to_list(Tuple) -> [term()].

  -doc """
  Deactivate the alias Alias previously created by the calling process.
  Types: `Alias :: reference()`.
  """.
  -spec unalias(Alias) -> boolean().

  -doc """
  Generates and returns an integer unique on current runtime system instance.
  """.
  -spec unique_integer() -> integer().

  -doc """
  Generates and returns an integer unique on current runtime system instance.
  Types: `ModifierList :: [Modifier], Modifier :: positive | monotonic`.
  """.
  -spec unique_integer(ModifierList) -> integer().

  -doc """
  Returns the current date and time according to Universal Time Coordinated (UTC) in the form {{Year, Month, Day}, {Hour, Minute, Second}} if supported by the underlying OS. Otherwise erlang:universaltime() is equivalent to erlang:localtime(). The return value is based on the OS System Time.
  Types: `DateTime :: calendar:datetime()`.
  """.
  -spec universaltime() -> DateTime.

  -doc """
  Converts Universal Time Coordinated (UTC) date and time to local date and time in the form {{Year, Month, Day}, {Hour, Minute, Second}} if supported by the underlying OS. Otherwise no conversion is done, and Universaltime is returned.
  Types: `Localtime :: calendar:datetime(), Universaltime :: calendar:datetime()`.
  """.
  -spec universaltime_to_localtime(Universaltime) -> Localtime.

  -doc """
  Removes a link between the calling process and another process or a port identified by Id.
  Types: `Id :: pid() | port()`.
  """.
  -spec unlink(Id) -> true.

  -doc """
  Removes the registered name RegName associated with a process identifier or a port identifier from the name registry.
  Types: `RegName :: atom()`.
  """.
  -spec unregister(RegName) -> true.

  -doc """
  Returns the process identifier or port identifier with the registered name RegName from the name registry. Returns undefined if the name is not registered.
  Types: `RegName :: atom()`.
  """.
  -spec whereis(RegName) -> pid() | port() | undefined.

  -doc """
  Tries to give other processes with the same or higher priority (if any) a chance to execute before returning. There is no guarantee that any other process runs between the invocation and return of erlang:yield/0.
  """.
  -spec yield() -> true.
