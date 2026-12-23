-doc """
Erlang/OTP inets module. Call its exports as `inets:Function(Args)`.
""".
-module(inets).

  -doc """
  Returns a list of available service names.
  """.
  -spec service_names() -> [inets_service()].

  -doc """
  Returns a list of currently running services.
  """.
  -spec services() -> [{inets_service(), pid()}] | {error, inets_not_started}.

  -doc """
  Returns a list of currently running services where each service is described by an [{Option, Value}] list. The information in the list is specific for each service and each service has probably its own info function that gives more details about the service. If specific service info returns {error, Reason}, Info will contain Reason term.
  """.
  -spec services_info() -> [service_info()] | {error, inets_not_started}.

  -doc """
  Equivalent to start/1.
  Types: `Reason :: term()`.
  """.
  -spec start() -> ok | {error, Reason}.

  -doc """
  Starts the Inets application. Default type is temporary. See also application.
  Types: `Type :: application:restart_type(), Reason :: term()`.
  """.
  -spec start(Type) -> ok | {error, Reason}.

  -doc """
  Equivalent to start/3.
  Types: `Service :: inets_service(), ServiceConfig :: ConfPropList | ConfFile, ConfPropList :: [{Property, Value}], ConfFile :: string(), Property :: term(), Value :: term(), Result :: {ok, pid()} | {error, term()}`.
  """.
  -spec start(Service, ServiceConfig) -> Result.

  -doc """
  Dynamically starts an Inets service after the Inets application has been started.
  Types: `Service :: inets_service(), ServiceConfig :: ConfPropList | ConfFile, How :: inets | stand_alone, ConfPropList :: [{Property, Value}], ConfFile :: string(), Property :: term(), Value :: term(), Result :: {ok, pid()} | {error, term()}`.
  """.
  -spec start(Service, ServiceConfig, How) -> Result.

  -doc """
  Stops the Inets application. See also application.
  """.
  -spec stop() -> ok.

  -doc """
  Stops a started service of the Inets application or takes down a stand_alone-service gracefully. When option stand_alone is used in start, only the pid is a valid argument to stop.
  Types: `Service :: inets_service() | stand_alone, Reference :: pid() | term(), Reason :: term()`.
  """.
  -spec stop(Service, Reference) -> ok | {error, Reason}.
