-doc """
Erlang/OTP kernel module. Call its exports as `erpc:Function(Args)`.
""".
-module(erpc).

  -doc """
  Equivalent to call(Node, Fun, #{timeout => infinity}).
  Types: `Node :: node(), Fun :: function(), Result :: term()`.
  """.
  -spec call(Node, Fun) -> Result.

  -doc """
  Equivalent to erpc:call(Node, erlang, apply, [Fun,[]], #{timeout => Timeout}).
  Types: `Node :: node(), Fun :: function(), TimeoutOrOptions :: timeout_time() | call_options(), Result :: term()`.
  """.
  -spec call(Node, Fun, TimeoutOrOptions) -> Result.

  -doc """
  Equivalent to call(Node, Module, Function, Args, #{timeout => infinity}).
  Types: `Node :: node(), Module :: atom(), Function :: atom(), Args :: [term()], Result :: term()`.
  """.
  -spec call(Node, Module, Function, Args) -> Result.

  -doc """
  Evaluates apply(Module, Function, Args) on node Node and returns the corresponding value Result.
  Types: `Node :: node(), Module :: atom(), Function :: atom(), Args :: [term()], TimeoutOrOptions :: timeout_time() | call_options(), Result :: term()`.
  """.
  -spec call(Node, Module, Function, Args, TimeoutOrOptions) -> Result.

  -doc """
  Equivalent to erpc:cast(Node,erlang,apply,[Fun,[]]).
  Types: `Node :: node(), Fun :: function()`.
  """.
  -spec cast(Node, Fun) -> ok.

  -doc """
  Evaluates apply(Module, Function, Args) on node Node. No response is delivered to the calling process. cast() returns immediately after the cast request has been sent. Any failures beside bad arguments are silently ignored.
  Types: `Node :: node(), Module :: atom(), Function :: atom(), Args :: [term()]`.
  """.
  -spec cast(Node, Module, Function, Args) -> ok.

  -doc """
  Check if a message is a response to a call request previously made by the calling process using send_request/4.
  Types: `Message :: term(), RequestId :: request_id(), Result :: term()`.
  """.
  -spec check_response(Message, RequestId) -> {response, Result} | no_response.

  -doc """
  Check if a message is a response to a call request corresponding to a request identifier saved in RequestIdCollection. All request identifiers of RequestIdCollection must correspond to requests that have been made using send_request/4 or send_request/6, and all requests must have been made by the process calling this function.
  Types: `Message :: term(), RequestIdCollection :: request_id_collection(), Delete :: boolean(), Result :: term(), Label :: term(), NewRequestIdCollection :: request_id_collection()`.
  """.
  -spec check_response(Message, RequestIdCollection, Delete) -> {{response, Result}, Label, NewRequestIdCollection} | no_response | no_request.

  -doc """
  Equivalent to multicall(Nodes, Fun, #{timeout => infinity}).
  Types: `Nodes :: [atom()], Fun :: function(), Result :: term()`.
  """.
  -spec multicall(Nodes, Fun) -> Result.

  -doc """
  Equivalent to erpc:multicall(Nodes, erlang, apply, [Fun,[]], #{timeout => Timeout}).
  Types: `Nodes :: [atom()], Fun :: function(), TimeoutOrOptions :: timeout_time() | call_options(), Result :: term()`.
  """.
  -spec multicall(Nodes, Fun, TimeoutOrOptions) -> Result.

  -doc """
  Equivalent to multicall(Nodes, Module, Function, Args, #{timeout => infinity}).
  Types: `Nodes :: [atom()], Module :: atom(), Function :: atom(), Args :: [term()], Result :: [{ok, ReturnValue :: term()} | caught_call_exception()]`.
  """.
  -spec multicall(Nodes, Module, Function, Args) -> Result.

  -doc """
  Performs multiple call operations in parallel on multiple nodes.
  Types: `Nodes :: [atom()], Module :: atom(), Function :: atom(), Args :: [term()], TimeoutOrOptions :: timeout_time() | call_options(), Result :: [{ok, ReturnValue :: term()} | caught_call_exception()]`.
  """.
  -spec multicall(Nodes, Module, Function, Args, TimeoutOrOptions) -> Result.

  -doc """
  Equivalent to erpc:multicast(Nodes,erlang,apply,[Fun,[]]).
  Types: `Nodes :: [node()], Fun :: function()`.
  """.
  -spec multicast(Nodes, Fun) -> ok.

  -doc """
  Evaluates apply(Module, Function, Args) on the nodes Nodes. No response is delivered to the calling process. multicast() returns immediately after the cast requests have been sent. Any failures beside bad arguments are silently ignored.
  Types: `Nodes :: [node()], Module :: atom(), Function :: atom(), Args :: [term()]`.
  """.
  -spec multicast(Nodes, Module, Function, Args) -> ok.

  -doc """
  Equivalent to receive_response(RequestId, infinity).
  Types: `RequestId :: request_id(), Result :: term()`.
  """.
  -spec receive_response(RequestId) -> Result.

  -doc """
  Receive a response to a call request previously made by the calling process using send_request/4.
  Types: `RequestId :: request_id(), Timeout :: timeout_time(), Result :: term()`.
  """.
  -spec receive_response(RequestId, Timeout) -> Result.

  -doc """
  Receive a response to a call request corresponding to a request identifier saved in RequestIdCollection. All request identifiers of RequestIdCollection must correspond to requests that have been made using send_request/4 or send_request/6, and all requests must have been made by the process calling this function.
  Types: `RequestIdCollection :: request_id_collection(), Timeout :: timeout_time(), Delete :: boolean(), Result :: term(), Label :: term(), NewRequestIdCollection :: request_id_collection()`.
  """.
  -spec receive_response(RequestIdCollection, Timeout, Delete) -> {Result, Label, NewRequestIdCollection} | no_request.

  -doc """
  Saves RequestId and associates a Label with the request identifier by adding this information to RequestIdCollection and returning the resulting request identifier collection.
  """.
  -spec reqids_add(RequestId :: request_id(), Label :: term(), RequestIdCollection :: request_id_collection()) -> NewRequestIdCollection :: request_id_collection().

  -doc """
  Returns a new empty request identifier collection. A request identifier collection can be utilized in order the handle multiple outstanding requests.
  """.
  -spec reqids_new() -> NewRequestIdCollection :: request_id_collection().

  -doc """
  Returns the amount of request identifiers saved in RequestIdCollection.
  """.
  -spec reqids_size(RequestIdCollection :: request_id_collection()) -> non_neg_integer().

  -doc """
  Returns a list of {RequestId, Label} tuples which corresponds to all request identifiers with their associated labels present in the RequestIdCollection collection.
  """.
  -spec reqids_to_list(RequestIdCollection :: request_id_collection()) -> [{RequestId :: request_id(), Label :: term()}].

  -doc """
  Equivalent to erpc:send_request(Node, erlang, apply, [Fun, []]).
  Types: `Node :: node(), Fun :: function(), RequestId :: request_id()`.
  """.
  -spec send_request(Node, Fun) -> RequestId.

  -doc """
  Send an asynchronous call request to the node Node.
  Types: `Node :: node(), Module :: atom(), Function :: atom(), Args :: [term()], RequestId :: request_id(); (Node, Fun, Label, RequestIdCollection) -> NewRequestIdCollection when Node :: node(), Fun :: function(), Label :: term(), RequestIdCollection :: request_id_collection(), NewRequestIdCollection :: request_id_collection()`.
  """.
  -spec send_request(Node, Module, Function, Args) -> RequestId.

  -doc """
  Send an asynchronous call request to the node Node. The Label will be associated with the request identifier of the operation and added to the returned request identifier collection NewRequestIdCollection. The collection can later be used in order to get one response corresponding to a request in the collection by passing the collection as argument to receive_response/3, wait_response/3, or, check_response/3.
  Types: `Node :: node(), Module :: atom(), Function :: atom(), Args :: [term()], Label :: term(), RequestIdCollection :: request_id_collection(), NewRequestIdCollection :: request_id_collection()`.
  """.
  -spec send_request(Node, Module, Function, Args, Label, RequestIdCollection) -> NewRequestIdCollection.

  -doc """
  Equivalent to erpc:wait_response(RequestId, 0). That is, poll for a response message to a call request previously made by the calling process.
  Types: `RequestId :: request_id(), Result :: term()`.
  """.
  -spec wait_response(RequestId) -> {response, Result} | no_response.

  -doc """
  Wait or poll for a response message to a call request previously made by the calling process using send_request/4.
  Types: `RequestId :: request_id(), WaitTime :: timeout_time(), Result :: term()`.
  """.
  -spec wait_response(RequestId, WaitTime) -> {response, Result} | no_response.

  -doc """
  Wait or poll for a response to a call request corresponding to a request identifier saved in RequestIdCollection. All request identifiers of RequestIdCollection must correspond to requests that have been made using send_request/4 or send_request/6, and all requests must have been made by the process calling this function.
  Types: `RequestIdCollection :: request_id_collection(), WaitTime :: timeout_time(), Delete :: boolean(), Label :: term(), NewRequestIdCollection :: request_id_collection(), Result :: term()`.
  """.
  -spec wait_response(RequestIdCollection, WaitTime, Delete) -> {{response, Result}, Label, NewRequestIdCollection} | no_response | no_request.
