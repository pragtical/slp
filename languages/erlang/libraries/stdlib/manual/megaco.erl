-doc """
Erlang/OTP megaco module. Call its exports as `megaco:Function(Args)`.
""".
-module(megaco).

  -doc """
  Sends one or more transaction request(s) and waits for the reply.
  Types: `ConnHandle :: conn_handle(), ActionRequests :: action_reqs() | [action_reqs()], SendOptions :: [SendOption], SendOption :: {request_timer, megaco_timer()} | {long_request_timer, megaco_timer()} | {send_handle, send_handle()} | {protocol_version, protocol_version()} | {call_proxy_gc_timeout, non_neg_integer()}, ProtocolVersion :: protocol_version(), UserReply :: Success | Failure, Success :: {ok, Result} | {ok, Result, SuccessExtra}, Result :: MessageResult | SegmentResult, MessageResult :: action_reps(), SegmentResult :: SegmentsOk, SegmentsOk :: [{segment_no(), action_reps()}], Failure :: {error, Reason} | {error, Reason, ErrorExtra}, Reason :: MessageReason | SegmentReason | UserCancelReason | SendReason | OtherReason, MessageReason :: error_desc(), SegmentReason :: {segment, SegmentsOk, SegmentsErr} | {segment_timeout, MissingSegments, SegmentsOk, SegmentsErr}, SegmentsErr :: {segment_no(), error_desc()}, MissingSegments :: [segment_no()], UserCancelReason :: {user_cancel, ReasonForUserCancel}, ReasonForUserCancel :: term(), SendReason :: SendCancelledReason | SendFailedReason, SendCancelledReason :: {send_message_cancelled, term()}, SendFailedReason :: {send_message_failed, term()}, OtherReason :: {wrong_mid, WrongMid :: mid(), RightMid :: mid(), transaction_reply()} | term(), SuccessExtra :: term(), ErrorExtra :: term()`.
  """.
  -spec call(ConnHandle, ActionRequests, SendOptions) -> {ProtocolVersion, UserReply | [UserReply]}.

  -doc """
  Cancel all outstanding messages for this connection
  Types: `ConnHandle :: conn_handle(), CancelReason :: term(), Reason :: term()`.
  """.
  -spec cancel(ConnHandle, CancelReason) -> ok | {error, Reason}.

  -doc """
  Sends one or more transaction request(s) but does NOT wait for a reply
  Types: `ConnHandle :: conn_handle(), ActionRequests :: action_reqs() | [action_reqs()], SendOptions :: [SendOption], SendOption :: {request_keep_alive_timeout, RequestKeepAliveTimer} | {request_timer, megaco_timer()} | {long_request_timer, megaco_timer()} | {send_handle, send_handle()} | {reply_data, ReplyData} | {protocol_version, ProtocolVersion}, RequestKeepAliveTimer :: plain | non_neg_integer(), ReplyData :: term(), ProtocolVersion :: protocol_version(), Reason :: term()`.
  """.
  -spec cast(ConnHandle, ActionRequests, SendOptions) -> ok | {error, Reason}.

  -doc """
  Equivalent to conn_info/2.
  Types: `ConnHandle :: conn_handle(), Item :: requests | replies | conn_info_item(), Value :: term()`.
  """.
  -spec conn_info(ConnHandle) -> [{Item, Value}].

  -doc """
  Lookup information about an active connection
  Types: `ConnHandle :: conn_handle(), ConnInfo :: all | requests | replies | conn_info_item(), Value :: term()`.
  """.
  -spec conn_info(ConnHandle, ConnInfo) -> Value.

  -doc """
  Equivalent to connect/5.
  Types: `ReceiveHandle :: receive_handle(), RemoteMid :: preliminary_mid | mid(), SendHandle :: send_handle(), ControlPid :: pid(), ConnHandle :: conn_handle(), Reason :: ConnectReason | HandleConnectReason | term(), ConnectReason :: {no_such_user, LocalMid} | {already_connected, ConnHandle} | term(), LocalMid :: mid(), HandleConnectReason :: {connection_refused, ConnData, ErrorInfo} | term(), ConnData :: term(), ErrorInfo :: term()`.
  """.
  -spec connect(ReceiveHandle, RemoteMid, SendHandle, ControlPid) -> {ok, ConnHandle} | {error, Reason}.

  -doc """
  Establish a "virtual" connection
  Types: `ReceiveHandle :: receive_handle(), RemoteMid :: preliminary_mid | mid(), SendHandle :: send_handle(), ControlPid :: pid(), Extra :: term(), ConnHandle :: conn_handle(), Reason :: ConnectReason | HandleConnectReason | term(), ConnectReason :: {no_such_user, LocalMid} | {already_connected, ConnHandle} | term(), LocalMid :: mid(), HandleConnectReason :: {connection_refused, ConnData, ErrorInfo} | term(), ConnData :: term(), ErrorInfo :: term()`.
  """.
  -spec connect(ReceiveHandle, RemoteMid, SendHandle, ControlPid, Extra) -> {ok, ConnHandle} | {error, Reason}.

  -doc """
  Decode (parse) a property parameter construct.
  Types: `PP :: property_parm() | property_group() | property_groups() | asn1_NOVALUE, SDP :: sdp() | DecodeSdpPropertyGroup | DecodeSdpPropertyGroups | asn1_NOVALUE, DecodeSdpPropertyGroup :: [DecodeSDP], DecodeSdpPropertyGroups :: [DecodeSdpPropertyGroup], DecodeSDP :: sdp() | {property_parm(), DecodeError}, DecodeError :: term(), Reason :: term()`.
  """.
  -spec decode_sdp(PP) -> {ok, SDP} | {error, Reason}.

  -doc """
  This function is used to stop megaco tracing.
  """.
  -spec disable_trace() -> void().

  -doc """
  Tear down a "virtual" connection
  Types: `ConnHandle :: conn_handle(), DiscoReason :: term(), ErrReason :: term()`.
  """.
  -spec disconnect(ConnHandle, DiscoReason) -> ok | {error, ErrReason}.

  -doc """
  This function is used to start megaco tracing at a given Level and direct result to the given Destination.
  Types: `Level :: trace_level(), Destination :: File | Port | HandlerSpec | io, File :: string(), Port :: integer(), HandlerSpec :: {HandlerFun, InitialData}, HandlerFun :: trace_handler(), InitialData :: trace_data()`.
  """.
  -spec enable_trace(Level, Destination) -> void().

  -doc """
  Encodes lists of action requests for one or more transaction request(s).
  Types: `ConnHandle :: conn_handle(), ActionRequests :: action_reqs() | [action_reqs()], Options :: [Option], Option :: {request_timer, megaco_timer()} | {long_request_timer, megaco_timer()} | {send_handle, send_handle()} | {protocol_version, protocol_version()}, Result :: binary() | [binary()], Reason :: term()`.
  """.
  -spec encode_actions(ConnHandle, ActionRequests, Options) -> {ok, Result} | {error, Reason}.

  -doc """
  Encode (generate) an SDP construct.
  Types: `SDP :: sdp_property_parm() | sdp_property_group() | sdp_property_groups() | asn1_NOVALUE, PP :: property_parm() | property_group() | property_groups() | asn1_NOVALUE, Reason :: term()`.
  """.
  -spec encode_sdp(SDP) -> {ok, PP} | {error, Reason}.

  -doc """
  Equivalent to eval_digit_map/2.
  Types: `DigitMap :: digit_map_value() | ParsedDigitMap, ParsedDigitMap :: term(), MatchResult :: {Kind, Letters} | {Kind, Letters, Extra}, Kind :: digit_map_kind(), Letters :: [digit_map_letter()], Extra :: digit_map_letter(), Reason :: term()`.
  """.
  -spec eval_digit_map(DigitMap) -> {ok, MatchResult} | {error, Reason}.

  -doc """
  Collect digit map letters according to the digit map.
  Types: `DigitMap :: digit_map_value() | ParsedDigitMap, ParsedDigitMap :: term(), Timers :: Ignore | Reject, Ignore :: ignore | {ignore, digit_map_value()}, Reject :: reject | {reject, digit_map_value()} | digit_map_value(), MatchResult :: {Kind, Letters} | {Kind, Letters, Extra}, Kind :: digit_map_kind(), Letters :: [digit_map_letter()], Extra :: digit_map_letter(), Reason :: term()`.
  """.
  -spec eval_digit_map(DigitMap, Timers) -> {ok, MatchResult} | {error, Reason}.

  -doc """
  Retreive all (SNMP) statistic counters maintained by the megaco application.
  Types: `TotalStats :: {conn_handle(), [Stats]} | {global_counter(), counter_value()}, Stats :: {counter(), counter_value()}, Reason :: term()`.
  """.
  -spec get_stats() -> {ok, [TotalStats]} | {error, Reason}.

  -doc """
  Retreive a (SNMP) (global) statistic counter maintained by the megaco application.
  Types: `GCounter :: global_counter(), Value :: counter_value(), Reason :: term(); (ConnHandle) -> {ok, [Stats]} | {error, Reason} when ConnHandle :: conn_handle(), Stats :: {counter(), counter_value()}, Reason :: term()`.
  """.
  -spec get_stats(GCounter) -> {ok, Value} | {error, Reason}.

  -doc """
  Retreive a (SNMP) statistic counter maintained by the megaco application.
  Types: `ConnHandle :: conn_handle(), Counter :: counter(), Value :: counter_value(), Reason :: term()`.
  """.
  -spec get_stats(ConnHandle, Counter) -> {ok, Value} | {error, Reason}.

  -doc """
  This function produces a list of information about the megaco application. Such as users and their config, connections and their config, statistics and so on.
  Types: `Info :: [{Key, Value}], Key :: atom(), Value :: term()`.
  """.
  -spec info() -> Info.

  -doc """
  Parses a digit map body
  Types: `DigitMapBody :: string(), ParsedDigitMap :: term(), Reason :: term()`.
  """.
  -spec parse_digit_map(DigitMapBody) -> {ok, ParsedDigitMap} | {error, Reason}.

  -doc """
  Equivalent to print_version_info/1.
  """.
  -spec print_version_info() -> void().

  -doc """
  Utility function to produce a formated printout of the versions info generated by the versions1 and versions2 functions.
  Types: `Versions :: [VersionInfo], VersionInfo :: term()`.
  """.
  -spec print_version_info(Versions) -> void().

  -doc """
  Equivalent to process_received_message/5.
  Types: `ReceiveHandle :: receive_handle(), ControlPid :: pid(), SendHandle :: send_handle(), BinMsg :: binary()`.
  """.
  -spec process_received_message(ReceiveHandle, ControlPid, SendHandle, BinMsg) -> ok.

  -doc """
  Process a received message
  Types: `ReceiveHandle :: receive_handle(), ControlPid :: pid(), SendHandle :: send_handle(), BinMsg :: binary(), Extra :: term()`.
  """.
  -spec process_received_message(ReceiveHandle, ControlPid, SendHandle, BinMsg, Extra) -> ok.

  -doc """
  Equivalent to receive_message/5.
  Types: `ReceiveHandle :: receive_handle(), ControlPid :: pid(), SendHandle :: send_handle(), BinMsg :: binary()`.
  """.
  -spec receive_message(ReceiveHandle, ControlPid, SendHandle, BinMsg) -> ok.

  -doc """
  Process a received message
  Types: `ReceiveHandle :: receive_handle(), ControlPid :: pid(), SendHandle :: send_handle(), BinMsg :: binary(), Extra :: term()`.
  """.
  -spec receive_message(ReceiveHandle, ControlPid, SendHandle, BinMsg, Extra) -> ok.

  -doc """
  Send one or more events to the event collector process.
  Types: `DigitMapEvalPid :: pid(), Events :: digit_map_event() | [digit_map_event()], Reason :: term()`.
  """.
  -spec report_digit_event(DigitMapEvalPid, Events) -> ok | {error, Reason}.

  -doc """
  Reset all (SNMP) statistics counters.
  """.
  -spec reset_stats() -> void().

  -doc """
  Reset the specified (SNMP) statistics counter.
  Types: `GCounter :: global_counter(); (ConnHandle) -> void() when ConnHandle :: conn_handle()`.
  """.
  -spec reset_stats(GCounter) -> void().

  -doc """
  This function is used to change the megaco trace level.
  Types: `Level :: trace_level()`.
  """.
  -spec set_trace(Level) -> void().

  -doc """
  Starts the Megaco application
  Types: `Reason :: term()`.
  """.
  -spec start() -> ok | {error, Reason}.

  -doc """
  Initial configuration of a user
  Types: `UserMid :: mid(), Config :: [{Item, Value}], Item :: user_info_item(), Value :: term(), Reason :: term()`.
  """.
  -spec start_user(UserMid, Config) -> ok | {error, Reason}.

  -doc """
  Stops the Megaco application
  Types: `Reason :: term()`.
  """.
  -spec stop() -> ok | {error, Reason}.

  -doc """
  Delete the configuration of a user
  Types: `UserMid :: mid(), Reason :: term()`.
  """.
  -spec stop_user(UserMid) -> ok | {error, Reason}.

  -doc """
  Equivalent to system_info/1.
  Types: `Item :: system_info_item(), Value :: term()`.
  """.
  -spec system_info() -> [{Item, Value}].

  -doc """
  Lookup system information.
  Types: `Item :: system_info_item(), Value :: term()`.
  """.
  -spec system_info(Item) -> Value.

  -doc """
  Feed digit map collector with events and return the result
  Types: `DigitMap :: digit_map_value() | ParsedDigitMap, ParsedDigitMap :: term(), Events :: digit_map_event() | [digit_map_event()], Kind :: digit_map_kind(), Letters :: [digit_map_letter()], Reason :: term()`.
  """.
  -spec test_digit_event(DigitMap, Events) -> {ok, Kind, Letters} | {error, Reason}.

  -doc """
  Tests if the Reply argument is correctly composed.
  Types: `ConnHandle :: conn_handle(), Version :: protocol_version(), EncodingMod :: module(), EncodingConfig :: list(), Reply :: error_desc() | [action_reply()], MegaMsg :: megaco_message(), EncodeRes :: {ok, Bin} | {error, Reason}, Bin :: binary(), Reason :: term()`.
  """.
  -spec test_reply(ConnHandle, Version, EncodingMod, EncodingConfig, Reply) -> {MegaMsg, EncodeRes}.

  -doc """
  Tests if the Actions argument is correctly composed.
  Types: `ConnHandle :: conn_handle(), Version :: protocol_version(), EncodingMod :: module(), EncodingConfig :: list(), ActionRequests :: action_reqs() | [action_reqs()], MegaMsg :: megaco_message(), EncodeRes :: {ok, Bin} | {error, Reason}, Bin :: binary(), Reason :: term()`.
  """.
  -spec test_request(ConnHandle, Version, EncodingMod, EncodingConfig, ActionRequests) -> {MegaMsg, EncodeRes}.

  -doc """
  Equivalent to token_tag2string/3.
  Types: `Tag :: atom(), Result :: string() | {error, Reason}, Reason :: term()`.
  """.
  -spec token_tag2string(Tag) -> Result.

  -doc """
  Equivalent to token_tag2string/3.
  Types: `Tag :: atom(), EncodingMod :: pretty | compact | module(), Result :: string() | {error, Reason}, Reason :: term()`.
  """.
  -spec token_tag2string(Tag, EncodingMod) -> Result.

  -doc """
  Convert a token tag to a string
  Types: `Tag :: atom(), EncodingMod :: pretty | compact | module(), Version :: protocol_version() | v1 | v2 | v3, Result :: string() | {error, Reason}, Reason :: term()`.
  """.
  -spec token_tag2string(Tag, EncodingMod, Version) -> Result.

  -doc """
  Update information about an active connection
  Types: `ConnHandle :: conn_handle(), Item :: conn_info_item(), Value :: term(), Reason :: term()`.
  """.
  -spec update_conn_info(ConnHandle, Item, Value) -> ok | {error, Reason}.

  -doc """
  Update information about a user
  Types: `UserMid :: mid(), Item :: user_info_item(), Value :: term(), Reason :: term()`.
  """.
  -spec update_user_info(UserMid, Item, Value) -> ok | {error, Reason}.

  -doc """
  Equivalent to user_info/2.
  Types: `UserMid :: mid(), Item :: requests | replies | user_info_item(), Value :: term()`.
  """.
  -spec user_info(UserMid) -> [{Item, Value}].

  -doc """
  Lookup user information
  Types: `Input :: Requests | Replies | Item, Requests :: requests, Replies :: replies, Item :: user_info_item(), UserMid :: mid(), Conn :: conn_handle(), Result :: RequestsResult | RepliesResult | ItemResult, RequestsResult :: [{Conn, [TransId]}], ItemResult :: term(), RepliesResult :: [{Conn, [{TransId, ReplyState, Handler}]}], TransId :: transaction_id(), ReplyState :: prepare | eval_request | waiting_for_ack | aborted, Handler :: undefined | pid()`.
  """.
  -spec user_info(UserMid, Input) -> Result.

  -doc """
  Equivalent to versions2/0.
  Types: `VersionInfo :: list(), Reason :: term()`.
  """.
  -spec versions1() -> {ok, VersionInfo} | {error, Reason}.

  -doc """
  Utility functions used to retrieve some system and application info.
  Types: `VersionInfo :: list(), Reason :: term()`.
  """.
  -spec versions2() -> {ok, VersionInfo} | {error, Reason}.
