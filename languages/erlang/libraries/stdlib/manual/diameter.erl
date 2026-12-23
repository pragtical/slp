-doc """
Erlang/OTP diameter module. Call its exports as `diameter:Function(Args)`.
""".
-module(diameter).

  -doc """
  Add transport capability to a service.
  Types: `SvcName :: service_name(), Transport :: {T, Opts}, T :: listen | connect, Opts :: [transport_opt()], TRef :: transport_ref(), Reason :: term()`.
  """.
  -spec add_transport(SvcName, Transport) -> {ok, TRef} | {error, Reason}.

  -doc """
  Send a Diameter request message.
  Types: `SvcName :: service_name(), App :: app_alias(), Request :: diameter_codec:message() | diameter_codec:packet(), CallOpts :: [call_opt()], Result :: ok | {error, Reason} | Answer, Answer :: term(), Reason :: term()`.
  """.
  -spec call(SvcName, App, Request, CallOpts) -> Result.

  -doc """
  Return a reasonable value for use as Origin-State-Id in outgoing messages.
  """.
  -spec origin_state_id() -> 'Unsigned32'().

  -doc """
  Remove previously added transports.
  Types: `SvcName :: service_name(), Pred :: transport_pred(), Reason :: term()`.
  """.
  -spec remove_transport(SvcName, Pred) -> ok | {error, Reason}.

  -doc """
  Return information about a started service. Requesting info for an unknown service causes undefined to be returned. Requesting a list of items causes a tagged list to be returned.
  Types: `SvcName :: service_name(), Item :: atom() | peer_ref()`.
  """.
  -spec service_info(SvcName, Item | [Item]) -> term().

  -doc """
  Return the list of started services.
  Types: `SvcName :: service_name()`.
  """.
  -spec services() -> [SvcName].

  -doc """
  Return a value for a Session-Id AVP.
  Types: `Ident :: 'DiameterIdentity'(), SessionId :: 'OctetString'()`.
  """.
  -spec session_id(Ident) -> SessionId.

  -doc """
  Start the diameter application.
  Types: `Reason :: term()`.
  """.
  -spec start() -> ok | {error, Reason}.

  -doc """
  Start a diameter service.
  Types: `SvcName :: service_name(), Opts :: [service_opt()], Reason :: term()`.
  """.
  -spec start_service(SvcName, Opts) -> ok | {error, Reason}.

  -doc """
  Stop the diameter application.
  Types: `Reason :: term()`.
  """.
  -spec stop() -> ok | {error, Reason}.

  -doc """
  Stop a diameter service.
  Types: `SvcName :: service_name(), Reason :: term()`.
  """.
  -spec stop_service(SvcName) -> ok | {error, Reason}.

  -doc """
  Subscribe to service_event() messages from a service.
  Types: `SvcName :: service_name()`.
  """.
  -spec subscribe(SvcName) -> true.

  -doc """
  Unsubscribe to event messages from a service.
  Types: `SvcName :: service_name()`.
  """.
  -spec unsubscribe(SvcName) -> true.

  -doc """
  Return a list of all connections, grouped by the service they are associated with.
  Types: `SvcName :: string(), PeerInfo :: #{pid := pid(), uptime := elapsed_time()}, WDInfo :: #{ref := reference(), type := atom(), pid := pid(), state := diameter_service:wd_state(), uptime := elapsed_time()}`.
  """.
  -spec which_connections() -> [{SvcName, [#{peer := PeerInfo, wd := WDInfo, peername := {inet:ip_address(), inet:port_number()}, sockname := {inet:ip_address(), inet:port_number()}}]}].

  -doc """
  Return a list of connections associated with the service 'SvcName'.
  Types: `SvcName :: string(), PeerInfo :: #{pid := pid(), uptime := elapsed_time()}, WDInfo :: #{ref := reference(), type := atom(), pid := pid(), state := diameter_service:wd_state(), uptime := elapsed_time()}`.
  """.
  -spec which_connections(SvcName) -> [#{peer := PeerInfo, wd := WDInfo, peername := {inet:ip_address(), inet:port_number()}, sockname := {inet:ip_address(), inet:port_number()}}].

  -doc """
  Return a list of all transports.
  """.
  -spec which_transports() -> [#{ref := reference(), type := atom(), service := string()}].

  -doc """
  Return a list of transports associated with the service 'SvcName'.
  Types: `SvcName :: string()`.
  """.
  -spec which_transports(SvcName) -> [#{ref := reference(), type := atom()}].

  -doc """
  Return a list of all watchdogs.
  Types: `SvcName :: string()`.
  """.
  -spec which_watchdogs() -> [#{ref := reference(), type := atom(), pid := pid(), state := diameter_service:wd_state(), peer := boolean() | pid(), uptime := elapsed_time(), service := SvcName}].

  -doc """
  Return a list of watchdogs associated with the service 'SvcName'.
  Types: `SvcName :: string()`.
  """.
  -spec which_watchdogs(SvcName) -> [#{ref := reference(), type := atom(), pid := pid(), state := diameter_service:wd_state(), peer := boolean() | pid(), uptime := elapsed_time()}].
