-doc """
Erlang/OTP kernel module. Call its exports as `rpc:Function(Args)`.
""".
-module(rpc).

  -doc """
  Equivalent to abcast([node()|nodes()], Name, Msg).
  Types: `Name :: atom(), Msg :: term()`.
  """.
  -spec abcast(Name, Msg) -> abcast.

  -doc """
  Broadcasts the message Msg asynchronously to the registered process Name on the specified nodes.
  Types: `Nodes :: [node()], Name :: atom(), Msg :: term()`.
  """.
  -spec abcast(Nodes, Name, Msg) -> abcast.

  -doc """
  Implements call streams with promises, a type of RPC that does not suspend the caller until the result is finished. Instead, a key is returned, which can be used later to collect the value. The key can be viewed as a promise to deliver the answer.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()], Key :: key()`.
  """.
  -spec async_call(Node, Module, Function, Args) -> Key.

  -doc """
  The same as calling rpc:block_call(Node, Module, Function, Args, infinity).
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()], Res :: term(), Reason :: term()`.
  """.
  -spec block_call(Node, Module, Function, Args) -> Res | {badrpc, Reason}.

  -doc """
  The same as calling rpc:call(Node, Module, Function, Args, Timeout) with the exception that it also blocks other rpc:block_call/5 operations from executing concurrently on the node Node.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()], Res :: term(), Reason :: term(), Timeout :: 0..4294967295 | infinity`.
  """.
  -spec block_call(Node, Module, Function, Args, Timeout) -> Res | {badrpc, Reason}.

  -doc """
  Evaluates apply(Module, Function, Args) on node Node and returns the corresponding value Res, or {badrpc, Reason} if the call fails. The same as calling rpc:call(Node, Module, Function, Args, infinity).
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()], Res :: term(), Reason :: term()`.
  """.
  -spec call(Node, Module, Function, Args) -> Res | {badrpc, Reason}.

  -doc """
  Evaluates apply(Module, Function, Args) on node Node and returns the corresponding value Res, or {badrpc, Reason} if the call fails. Timeout is a time-out value in milliseconds. If the call times out, Reason is timeout.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()], Res :: term(), Reason :: term(), Timeout :: 0..4294967295 | infinity`.
  """.
  -spec call(Node, Module, Function, Args, Timeout) -> Res | {badrpc, Reason}.

  -doc """
  Evaluates apply(Module, Function, Args) on node Node. No response is delivered and the calling process is not suspended until the evaluation is complete, as is the case with call/4,5.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec cast(Node, Module, Function, Args) -> true.

  -doc """
  Equivalent to eval_everywhere([node()|nodes()], Module, Function, Args).
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec eval_everywhere(Module, Function, Args) -> abcast.

  -doc """
  Evaluates apply(Module, Function, Args) on the specified nodes. No answers are collected.
  Types: `Nodes :: [node()], Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec eval_everywhere(Nodes, Module, Function, Args) -> abcast.

  -doc """
  Equivalent to multi_server_call([node()|nodes()], Name, Msg).
  Types: `Name :: atom(), Msg :: term(), Replies :: [Reply :: term()], BadNodes :: [node()]`.
  """.
  -spec multi_server_call(Name, Msg) -> {Replies, BadNodes}.

  -doc """
  Can be used when interacting with servers called Name on the specified nodes. It is assumed that the servers receive messages in the format {From, Msg} and reply using From ! {Name, Node, Reply}, where Node is the name of the node where the server is located. The function returns {Replies, BadNodes}, where Replies is a list of all Reply values, and BadNodes is one of the following:
  Types: `Nodes :: [node()], Name :: atom(), Msg :: term(), Replies :: [Reply :: term()], BadNodes :: [node()]`.
  """.
  -spec multi_server_call(Nodes, Name, Msg) -> {Replies, BadNodes}.

  -doc """
  Equivalent to multicall([node()|nodes()], Module, Function, Args, infinity).
  Types: `Module :: module(), Function :: atom(), Args :: [term()], ResL :: [Res :: term() | {badrpc, Reason :: term()}], BadNodes :: [node()]`.
  """.
  -spec multicall(Module, Function, Args) -> {ResL, BadNodes}.

  -doc """
  Equivalent to multicall(Nodes, Module, Function, Args, infinity).
  Types: `Nodes :: [node()], Module :: module(), Function :: atom(), Args :: [term()], ResL :: [Res :: term() | {badrpc, Reason :: term()}], BadNodes :: [node()]; (Module, Function, Args, Timeout) -> {ResL, BadNodes} when Module :: module(), Function :: atom(), Args :: [term()], Timeout :: 0..4294967295 | infinity, ResL :: [Res :: term() | {badrpc, Reason :: term()}], BadNodes :: [node()]`.
  """.
  -spec multicall(Nodes, Module, Function, Args) -> {ResL, BadNodes}.

  -doc """
  In contrast to an RPC, a multicall is an RPC that is sent concurrently from one client to multiple servers. This is useful for collecting information from a set of nodes, or for calling a function on a set of nodes to achieve some side effects. It is semantically the same as iteratively making a series of RPCs on all the nodes, but the multicall is faster, as all the requests are sent at the same time and are collected one by one as they come back.
  Types: `Nodes :: [node()], Module :: module(), Function :: atom(), Args :: [term()], Timeout :: 0..4294967295 | infinity, ResL :: [Res :: term() | {badrpc, Reason :: term()}], BadNodes :: [node()]`.
  """.
  -spec multicall(Nodes, Module, Function, Args, Timeout) -> {ResL, BadNodes}.

  -doc """
  Equivalent to nb_yield(Key, 0).
  Types: `Key :: key(), Val :: (Res :: term()) | {badrpc, Reason :: term()}`.
  """.
  -spec nb_yield(Key) -> {value, Val} | timeout.

  -doc """
  Non-blocking version of yield/1. It returns the tuple {value, Val} when the computation is finished, or timeout when Timeout milliseconds has elapsed.
  Types: `Key :: key(), Timeout :: 0..4294967295 | infinity, Val :: (Res :: term()) | {badrpc, Reason :: term()}`.
  """.
  -spec nb_yield(Key, Timeout) -> {value, Val} | timeout.

  -doc """
  Evaluates, for every tuple in FuncCalls, apply(Module, Function, Args) on some node in the network. Returns the list of return values, in the same order as in FuncCalls.
  Types: `FuncCalls :: [{Module, Function, Args}], Module :: module(), Function :: atom(), Args :: [term()], ResL :: [term()]`.
  """.
  -spec parallel_eval(FuncCalls) -> ResL.

  -doc """
  Location transparent version of the BIF erlang:process_info/1 in ERTS.
  Types: `Pid :: pid(), Item :: atom(), Info :: term()`.
  """.
  -spec pinfo(Pid) -> [{Item, Info}] | undefined.

  -doc """
  Location transparent version of the BIF erlang:process_info/2 in ERTS.
  Types: `Pid :: pid(), Item :: atom(), Info :: term(); (Pid, ItemList) -> [{Item, Info}] | undefined | [] when Pid :: pid(), Item :: atom(), ItemList :: [Item], Info :: term()`.
  """.
  -spec pinfo(Pid, Item) -> {Item, Info} | undefined | [].

  -doc """
  Evaluates apply(Module, Function, [Elem|ExtraArgs]) for every element Elem in List1, in parallel. Returns the list of return values, in the same order as in List1.
  Types: `FuncSpec :: {Module, Function}, Module :: module(), Function :: atom(), ExtraArgs :: [term()], List1 :: [Elem :: term()], List2 :: [term()]`.
  """.
  -spec pmap(FuncSpec, ExtraArgs, List1) -> List2.

  -doc """
  Equivalent to sbcast([node()|nodes()], Name, Msg).
  Types: `Name :: atom(), Msg :: term(), GoodNodes :: [node()], BadNodes :: [node()]`.
  """.
  -spec sbcast(Name, Msg) -> {GoodNodes, BadNodes}.

  -doc """
  Broadcasts the message Msg synchronously to the registered process Name on the specified nodes.
  Types: `Name :: atom(), Msg :: term(), Nodes :: [node()], GoodNodes :: [node()], BadNodes :: [node()]`.
  """.
  -spec sbcast(Nodes, Name, Msg) -> {GoodNodes, BadNodes}.

  -doc """
  Can be used when interacting with a server called Name on node Node. It is assumed that the server receives messages in the format {From, Msg} and replies using From ! {ReplyWrapper, Node, Reply}. This function makes such a server call and ensures that the entire call is packed into an atomic transaction, which either succeeds or fails. It never hangs, unless the server itself hangs.
  Types: `Node :: node(), Name :: atom(), ReplyWrapper :: term(), Msg :: term(), Reply :: term(), Reason :: nodedown`.
  """.
  -spec server_call(Node, Name, ReplyWrapper, Msg) -> Reply | {error, Reason}.

  -doc """
  Returns the promised answer from a previous async_call/4. If the answer is available, it is returned immediately. Otherwise, the calling process is suspended until the answer arrives from Node.
  Types: `Key :: key(), Res :: term(), Reason :: term()`.
  """.
  -spec yield(Key) -> Res | {badrpc, Reason}.
