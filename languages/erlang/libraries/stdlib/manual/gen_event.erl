-doc """
Erlang/OTP stdlib module. Call its exports as `gen_event:Function(Args)`.
""".
-module(gen_event).

  -doc """
  Add a new event handler to an event manager.
  """.
  -spec add_handler(EventMgrRef :: emgr_ref(), Handler :: handler(), Args :: term()) -> term().

  -doc """
  Add a new event handler to an event manager, supervised.
  """.
  -spec add_sup_handler(EventMgrRef :: emgr_ref(), Handler :: handler(), Args :: term()) -> term().

  -doc """
  Equivalent to call(EventMgrRef, Handler, Request, 5000).
  """.
  -spec call(EventMgrRef :: emgr_ref(), Handler :: handler(), Request :: term()) -> term().

  -doc """
  Make a synchronous call to an event handler.
  """.
  -spec call(EventMgrRef :: emgr_ref(), Handler :: handler(), Request :: term(), Timeout :: timeout()) -> term().

  -doc """
  Check if a received message is a request response.
  Types: `Msg :: term(), ReqId :: request_id(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), emgr_ref()}}, Result :: Response | no_reply`.
  """.
  -spec check_response(Msg, ReqId) -> Result.

  -doc """
  Check if a received message is a request response in a collection.
  Types: `Msg :: term(), ReqIdCollection :: request_id_collection(), Delete :: boolean(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), emgr_ref()}}, Result :: {Response, Label :: term(), NewReqIdCollection :: request_id_collection()} | no_request | no_reply`.
  """.
  -spec check_response(Msg, ReqIdCollection, Delete) -> Result.

  -doc """
  Deletes an event handler from an event manager.
  """.
  -spec delete_handler(EventMgrRef :: emgr_ref(), Handler :: handler(), Args :: term()) -> term().

  -doc """
  Send an asynchronous event notification to an event manager.
  """.
  -spec notify(EventMgrRef :: emgr_ref(), Event :: term()) -> ok.

  -doc """
  Receive a request response.
  Types: `ReqId :: request_id(), Timeout :: response_timeout(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), emgr_ref()}}, Result :: Response | timeout`.
  """.
  -spec receive_response(ReqId, Timeout) -> Result.

  -doc """
  Receive a request response in a collection.
  Types: `ReqIdCollection :: request_id_collection(), Timeout :: response_timeout(), Delete :: boolean(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), emgr_ref()}}, Result :: {Response, Label :: term(), NewReqIdCollection :: request_id_collection()} | no_request | timeout`.
  """.
  -spec receive_response(ReqIdCollection, Timeout, Delete) -> Result.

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
  Send an asynchronous call request to an event handler.
  """.
  -spec send_request(EventMgrRef :: emgr_ref(), Handler :: handler(), Request :: term()) -> ReqId :: request_id().

  -doc """
  Send an asynchronous call request to an event handler, storing it in a request identifier collection.
  """.
  -spec send_request(EventMgrRef :: emgr_ref(), Handler :: handler(), Request :: term(), Label :: term(), ReqIdCollection :: request_id_collection()) -> NewReqIdCollection :: request_id_collection().

  -doc """
  Equivalent to start([]).
  """.
  -spec start() -> start_ret().

  -doc """
  Create a stand-alone event manager process, possibly nameless.
  """.
  -spec start(EventMgrName :: emgr_name()) -> start_ret(); (Options :: options()) -> start_ret().

  -doc """
  Create a stand-alone event manager process.
  """.
  -spec start(EventMgrName :: emgr_name(), Options :: options()) -> start_ret().

  -doc """
  Equivalent to start_link([]).
  """.
  -spec start_link() -> start_ret().

  -doc """
  Create an event manager process as part of a supervision tree, possibly nameless.
  """.
  -spec start_link(EventMgrName :: emgr_name()) -> start_ret(); (Options :: options()) -> start_ret().

  -doc """
  Create an event manager process as part of a supervision tree.
  """.
  -spec start_link(EventMgrName :: emgr_name(), Options :: options()) -> start_ret().

  -doc """
  Equivalent to start_monitor([]).
  """.
  -spec start_monitor() -> start_mon_ret().

  -doc """
  Creates a stand-alone event manager process, monitored, possibly nameless.
  """.
  -spec start_monitor(EventMgrNameOrOptions :: emgr_name() | options()) -> start_mon_ret().

  -doc """
  Creates a stand-alone event manager process, monitored.
  """.
  -spec start_monitor(EventMgtName :: emgr_name(), Options :: options()) -> start_mon_ret().

  -doc """
  Equivalent to stop(EventMgrRef, normal, infinity).
  """.
  -spec stop(EventMgrRef :: emgr_ref()) -> ok.

  -doc """
  Stop an event manager.
  """.
  -spec stop(EventMgrRef :: emgr_ref(), Reason :: term(), Timeout :: timeout()) -> ok.

  -doc """
  Replace an event handler.
  """.
  -spec swap_handler(EventMgrRef :: emgr_ref(), OldHandler :: {handler(), term()}, NewHandler :: {handler(), term()}) -> ok | {error, term()}.

  -doc """
  Replace an event handler, and supervise it.
  """.
  -spec swap_sup_handler(EventMgrRef :: emgr_ref(), OldHandler :: {handler(), term()}, NewHandler :: {handler(), term()}) -> ok | {error, term()}.

  -doc """
  Send a synchronous event notification to an event manager.
  """.
  -spec sync_notify(EventMgrRef :: emgr_ref(), Event :: term()) -> ok.

  -doc """
  Wait for a request resonse.
  Types: `ReqId :: request_id(), WaitTime :: response_timeout(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), emgr_ref()}}, Result :: Response | timeout`.
  """.
  -spec wait_response(ReqId, WaitTime) -> Result.

  -doc """
  Wait for any request response in a collection.
  Types: `ReqIdCollection :: request_id_collection(), WaitTime :: response_timeout(), Delete :: boolean(), Response :: {reply, Reply :: term()} | {error, {Reason :: term(), emgr_ref()}}, Result :: {Response, Label :: term(), NewReqIdCollection :: request_id_collection()} | no_request | timeout`.
  """.
  -spec wait_response(ReqIdCollection, WaitTime, Delete) -> Result.

  -doc """
  Return all event handlers in an event manager.
  """.
  -spec which_handlers(EventMgrRef :: emgr_ref()) -> [handler()].
