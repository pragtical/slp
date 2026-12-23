-doc """
Erlang/OTP stdlib module. Call its exports as `gen_statem:Function(Args)`.
""".
-module(gen_statem).

  -doc """
  Equivalent to call(ServerRef, Request, infinity).
  """.
  -spec call(ServerRef :: server_ref(), Request :: term()) -> Reply :: term().

  -doc """
  Call a server: send request and wait for response.
  """.
  -spec call(ServerRef :: server_ref(), Request :: term(), Timeout :: timeout() | {clean_timeout, T :: timeout()} | {dirty_timeout, T :: timeout()}) -> Reply :: term().

  -doc """
  Cast an event to a server.
  """.
  -spec cast(ServerRef :: server_ref(), Msg :: term()) -> ok.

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
  Equivalent to enter_loop(Module, Opts, State, Data, self(), []).
  """.
  -spec enter_loop(Module :: term(), Opts :: term(), State :: term(), Data :: term()) -> no_return().

  -doc """
  Make the calling process become a gen_statem server.
  Types: `Actions :: list(); (Module :: term(), Opts :: term(), State :: term(), Data :: term(), Server) -> no_return() when Server :: server_name() | pid()`.
  """.
  -spec enter_loop(Module :: term(), Opts :: term(), State :: term(), Data :: term(), Actions) -> no_return().

  -doc """
  Make the calling process become a gen_statem server.
  """.
  -spec enter_loop(Module :: module(), Opts :: [enter_loop_opt()], State :: state(), Data :: data(), Server :: server_name() | pid(), Actions :: [action()] | action()) -> no_return().

  -doc """
  Equivalent to receive_response(ReqId, infinity).
  Types: `ReqId :: request_id(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), server_ref()}}, Result :: Response | timeout`.
  """.
  -spec receive_response(ReqId) -> Result.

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
  Send one or multiple call replies.
  """.
  -spec reply(Replies :: [reply_action()] | reply_action()) -> ok.

  -doc """
  Send a call Reply to From.
  """.
  -spec reply(From :: from(), Reply :: term()) -> ok.

  -doc """
  Store a request identifier in a colletion.
  """.
  -spec reqids_add(ReqId :: request_id(), Label :: term(), ReqIdCollection :: request_id_collection()) -> NewReqIdCollection :: request_id_collection().

  -doc """
  Create an empty request identifier collection.
  """.
  -spec reqids_new() -> NewReqIdCollection :: request_id_collection().

  -doc """
  Return the number of request identifiers in ReqIdCollection.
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
  -spec start(Module :: module(), Args :: term(), Opts :: [start_opt()]) -> start_ret().

  -doc """
  Start a server, registered but not linked.
  """.
  -spec start(ServerName :: server_name(), Module :: module(), Args :: term(), Opts :: [start_opt()]) -> start_ret().

  -doc """
  Start a server, linked but not registered.
  """.
  -spec start_link(Module :: module(), Args :: term(), Opts :: [start_opt()]) -> start_ret().

  -doc """
  Start a server, linked and registered.
  """.
  -spec start_link(ServerName :: server_name(), Module :: module(), Args :: term(), Opts :: [start_opt()]) -> start_ret().

  -doc """
  Start a server, monitored but neither linked nor registered.
  """.
  -spec start_monitor(Module :: module(), Args :: term(), Opts :: [start_opt()]) -> start_mon_ret().

  -doc """
  Start a server, monitored and registered, but not linked.
  """.
  -spec start_monitor(ServerName :: server_name(), Module :: module(), Args :: term(), Opts :: [start_opt()]) -> start_mon_ret().

  -doc """
  Equivalent to stop(ServerRef, normal, infinity).
  """.
  -spec stop(ServerRef :: server_ref()) -> ok.

  -doc """
  Stop a server.
  """.
  -spec stop(ServerRef :: server_ref(), Reason :: term(), Timeout :: timeout()) -> ok.

  -doc """
  Equivalent to wait_response(ReqId, infinity).
  Types: `ReqId :: request_id(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), server_ref()}}, Result :: Response | timeout`.
  """.
  -spec wait_response(ReqId) -> Result.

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
