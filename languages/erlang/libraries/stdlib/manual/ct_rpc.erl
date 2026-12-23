-doc """
Erlang/OTP common_test module. Call its exports as `ct_rpc:Function(Args)`.
""".
-module(ct_rpc).

  -doc """
  From a set of candidate nodes determines which of them is running the application App. If none of the candidate nodes is running App, the function makes the test case calling this function to fail. This function is the same as calling app_node(App, Candidates, true).
  Types: `App :: atom(), Candidates :: [node()], CandidateNode :: node()`.
  """.
  -spec app_node(App, Candidates) -> CandidateNode.

  -doc """
  Same as ct_rpc:app_node/2, except that argument FailOnBadRPC determines if the search for a candidate node is to stop if badrpc is received at some point.
  Types: `App :: atom(), Candidates :: [node()], FailOnBadRPC :: boolean(), CandidateNode :: node()`.
  """.
  -spec app_node(App, Candidates, FailOnBadRPC) -> CandidateNode.

  -doc """
  Same as ct_rpc:app_node/2, except that argument FailOnBadRPC determines if the search for a candidate node is to stop if badrpc is received at some point.
  Types: `App :: atom(), Candidates :: [node()], FailOnBadRPC :: boolean(), Cookie :: atom() | [], CandidateNode :: node()`.
  """.
  -spec app_node(App, Candidates, FailOnBadRPC, Cookie) -> CandidateNode.

  -doc """
  Equivalent to call(Node, Module, Function, Args, infinity, []).
  Types: `Node :: {Function, Args} | node(), Module :: module(), Function :: atom(), Args :: list(), Reason :: term()`.
  """.
  -spec call(Node, Module, Function, Args) -> term() | {badrpc, Reason}.

  -doc """
  Evaluates apply(Module, Function, Args) on the node Node. Returns either whatever Function returns, or {badrpc, Reason} if the remote procedure call fails. If Node is {Fun, FunArgs}, applying Fun to FunArgs is to return a node name.
  Types: `Node :: {Function, Args} | node(), Module :: module(), Function :: atom(), Args :: list(), TimeOut :: timeout(), Reason :: term()`.
  """.
  -spec call(Node, Module, Function, Args, TimeOut) -> term() | {badrpc, Reason}.

  -doc """
  Evaluates apply(Module, Function, Args) on the node Node. Returns either whatever Function returns, or {badrpc, Reason} if the remote procedure call fails. If Node is {Fun, FunArgs}, applying Fun to FunArgs is to return a node name.
  Types: `Node :: {Function, Args} | node(), Module :: module(), Function :: atom(), Args :: list(), TimeOut :: timeout(), Cookie :: atom() | [], Reason :: term()`.
  """.
  -spec call(Node, Module, Function, Args, TimeOut, Cookie) -> term() | {badrpc, Reason}.

  -doc """
  Evaluates apply(Module, Function, Args) on the node Node. No response is delivered and the process that makes the call is not suspended until the evaluation is completed as in the case of call/3,4. If Node is {Fun, FunArgs}, applying Fun to FunArgs is to return a node name.
  Types: `Node :: {Function, Args} | node(), Module :: module(), Function :: atom(), Args :: list()`.
  """.
  -spec cast(Node, Module, Function, Args) -> ok.

  -doc """
  Evaluates apply(Module, Function, Args) on the node Node. No response is delivered and the process that makes the call is not suspended until the evaluation is completed as in the case of call/3,4. If Node is {Fun, FunArgs}, applying Fun to FunArgs is to return a node name.
  Types: `Node :: {Function, Args} | node(), Module :: module(), Function :: atom(), Args :: list(), Cookie :: atom() | []`.
  """.
  -spec cast(Node, Module, Function, Args, Cookie) -> ok.
