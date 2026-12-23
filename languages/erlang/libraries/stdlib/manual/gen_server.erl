-doc """
Erlang/OTP stdlib module. Call its exports as `gen_server:Function(Args)`.
""".
-module(gen_server).

  -doc """
  Cast a request to multiple nodes.
  """.
  -spec abcast(Name :: atom(), Request :: term()) -> abcast.

  -doc """
  Cast a request to multiple nodes.
  """.
  -spec abcast(Nodes :: [node()], Name :: atom(), Request :: term()) -> abcast.

  -doc """
  Equivalent to call(ServerRef, Request, 5000).
  """.
  -spec call(ServerRef :: server_ref(), Request :: term()) -> Reply :: term().

  -doc """
  Call a server: send request and wait for response.
  """.
  -spec call(ServerRef :: server_ref(), Request :: term(), Timeout :: timeout()) -> Reply :: term().

  -doc """
  Cast a request to a server.
  """.
  -spec cast(ServerRef :: server_ref(), Request :: term()) -> ok.

  -doc """
  Check if a received message is a request response.
  Types: `Msg :: term(), ReqId :: request_id(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), server_ref()}}, Result :: Response | no_reply`.
  """.
  -spec check_response(Msg, ReqId) -> Result.

  -doc """
  Check if a received message is a request response in a collection.
  Types: `Msg :: term(), ReqIdCollection :: request_id_collection(), Delete :: boolean(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), server_ref()}}, Result :: {Response, Label :: term(), NewReqIdCollection :: request_id_collection()} | no_request | no_reply`.
  """.
  -spec check_response(Msg, ReqIdCollection, Delete) -> Result.

  -doc """
  Equivalent to enter_loop(Mod, Options, State, self()).
  """.
  -spec enter_loop(Module :: module(), Options :: [enter_loop_opt()], State :: term()) -> no_return().

  -doc """
  Make the calling process become a gen_server process.
  """.
  -spec enter_loop(Module :: module(), Options :: [enter_loop_opt()], State :: term(), ServerName :: server_name() | pid()) -> no_return(); (Module :: module(), Options :: [enter_loop_opt()], State :: term(), Action :: action()) -> no_return().

  -doc """
  Make the calling process become a gen_server process.
  """.
  -spec enter_loop(Module :: module(), Options :: [enter_loop_opt()], State :: term(), ServerName :: server_name() | pid(), Action :: action()) -> no_return().

  -doc """
  Call servers on multiple nodes in parallel.
  """.
  -spec multi_call(Name :: atom(), Request :: term()) -> {Replies :: [{Node :: node(), Reply :: term()}], BadNodes :: [node()]}.

  -doc """
  Equivalent to multi_call(Nodes, Name, Request, infinity).
  """.
  -spec multi_call(Nodes :: [node()], Name :: atom(), Request :: term()) -> {Replies :: [{Node :: node(), Reply :: term()}], BadNodes :: [node()]}.

  -doc """
  Call servers on multiple nodes in parallel.
  """.
  -spec multi_call(Nodes :: [node()], Name :: atom(), Request :: term(), Timeout :: timeout()) -> {Replies :: [{Node :: node(), Reply :: term()}], BadNodes :: [node()]}.

  -doc """
  Receive a request response.
  Types: `ReqId :: request_id(), Timeout :: response_timeout(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), server_ref()}}, Result :: Response | timeout`.
  """.
  -spec receive_response(ReqId, Timeout) -> Result.

  -doc """
  Receive a request response in a collection.
  Types: `ReqIdCollection :: request_id_collection(), Timeout :: response_timeout(), Delete :: boolean(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), server_ref()}}, Result :: {Response, Label :: term(), NewReqIdCollection :: request_id_collection()} | no_request | timeout`.
  """.
  -spec receive_response(ReqIdCollection, Timeout, Delete) -> Result.

  -doc """
  Send a reply to a client.
  """.
  -spec reply(Client :: from(), Reply :: term()) -> ok.

  -doc """
  Store a request identifier in a colletion.
  """.
  -spec reqids_add(ReqId :: request_id(), Label :: term(), ReqIdCollection :: request_id_collection()) -> NewReqIdCollection :: request_id_collection().

  -doc """
  Create an empty request identifier collection.
  """.
  -spec reqids_new() -> NewReqIdCollection :: request_id_collection().

  -doc """
  Returns the number of request identifiers in ReqIdCollection.
  """.
  -spec reqids_size(ReqIdCollection :: request_id_collection()) -> non_neg_integer().

  -doc """
  Convert a request identifier collection to a list.
  """.
  -spec reqids_to_list(ReqIdCollection :: request_id_collection()) -> [{ReqId :: request_id(), Label :: term()}].

  -doc """
  Send an asynchronous call request.
  """.
  -spec send_request(ServerRef :: server_ref(), Request :: term()) -> ReqId :: request_id().

  -doc """
  Send an asynchronous call request and add it to a request identifier collection.
  """.
  -spec send_request(ServerRef :: server_ref(), Request :: term(), Label :: term(), ReqIdCollection :: request_id_collection()) -> NewReqIdCollection :: request_id_collection().

  -doc """
  Start a server, neither linked nor registered.
  """.
  -spec start(Module :: module(), Args :: term(), Options :: [start_opt()]) -> start_ret().

  -doc """
  Start a server, registered but not linked.
  """.
  -spec start(ServerName :: server_name(), Module :: module(), Args :: term(), Options :: [start_opt()]) -> start_ret().

  -doc """
  Start a server, linked but not registered.
  """.
  -spec start_link(Module :: module(), Args :: term(), Options :: [start_opt()]) -> start_ret().

  -doc """
  Start a server, linked and registered.
  """.
  -spec start_link(ServerName :: server_name(), Module :: module(), Args :: term(), Options :: [start_opt()]) -> start_ret().

  -doc """
  Start a server, monitored but neither linked nor registered.
  """.
  -spec start_monitor(Module :: module(), Args :: term(), Options :: [start_opt()]) -> start_mon_ret().

  -doc """
  Start a server, monitored and registered, but not linked.
  """.
  -spec start_monitor(ServerName :: server_name(), Module :: module(), Args :: term(), Options :: [start_opt()]) -> start_mon_ret().

  -doc """
  Equivalent to stop(ServerRef, normal, infinity).
  """.
  -spec stop(ServerRef :: server_ref()) -> ok.

  -doc """
  Stop a server.
  """.
  -spec stop(ServerRef :: server_ref(), Reason :: term(), Timeout :: timeout()) -> ok.

  -doc """
  Wait for a request response.
  Types: `ReqId :: request_id(), WaitTime :: response_timeout(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), server_ref()}}, Result :: Response | timeout`.
  """.
  -spec wait_response(ReqId, WaitTime) -> Result.

  -doc """
  Wait for any request response in a collection.
  Types: `ReqIdCollection :: request_id_collection(), WaitTime :: response_timeout(), Delete :: boolean(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), server_ref()}}, Result :: {Response, Label :: term(), NewReqIdCollection :: request_id_collection()} | no_request | timeout`.
  """.
  -spec wait_response(ReqIdCollection, WaitTime, Delete) -> Result.
