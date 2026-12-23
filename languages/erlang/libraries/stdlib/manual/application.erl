-doc """
Erlang/OTP kernel module. Call its exports as `application:Function(Args)`.
""".
-module(application).

  -doc """
  Equivalent to ensure_all_started(Applications, temporary, serial).
  Types: `Applications :: atom() | [atom()], Started :: [atom()], Reason :: term()`.
  """.
  -spec ensure_all_started(Applications) -> {ok, Started} | {error, Reason}.

  -doc """
  Equivalent to ensure_all_started(Applications, Type, serial).
  Types: `Applications :: atom() | [atom()], Type :: restart_type(), Started :: [atom()], AppReason :: {atom(), term()}`.
  """.
  -spec ensure_all_started(Applications, Type) -> {ok, Started} | {error, AppReason}.

  -doc """
  Applications is either an an atom/0 or a list of atom/0 representing multiple applications.
  Types: `Applications :: atom() | [atom()], Type :: restart_type(), Mode :: serial | concurrent, Started :: [atom()], AppReason :: {atom(), term()}`.
  """.
  -spec ensure_all_started(Applications, Type, Mode) -> {ok, Started} | {error, AppReason}.

  -doc """
  Equivalent to start(Application) except it returns ok for already started applications.
  Types: `Application :: atom(), Reason :: term()`.
  """.
  -spec ensure_started(Application) -> ok | {error, Reason}.

  -doc """
  Equivalent to start(Application, Type) except it returns ok for already started applications.
  Types: `Application :: atom(), Type :: restart_type(), Reason :: term()`.
  """.
  -spec ensure_started(Application, Type) -> ok | {error, Reason}.

  -doc """
  Equivalent to get_all_env(application:get_application()).
  Types: `Env :: [{Par :: atom(), Val :: term()}]`.
  """.
  -spec get_all_env() -> Env.

  -doc """
  Returns the configuration parameters and their values for Application.
  Types: `Application :: atom(), Env :: [{Par :: atom(), Val :: term()}]`.
  """.
  -spec get_all_env(Application) -> Env.

  -doc """
  Equivalent to get_all_key(application:get_application()).
  Types: `Keys :: [{Key :: atom(), Val :: term()}, ...]`.
  """.
  -spec get_all_key() -> [] | {ok, Keys}.

  -doc """
  Returns the application specification keys and their values for Application. If the argument is omitted, it defaults to the application of the calling process.
  Types: `Application :: atom(), Keys :: {ok, [{Key :: atom(), Val :: term()}, ...]}`.
  """.
  -spec get_all_key(Application) -> undefined | Keys.

  -doc """
  Equivalent to get_application(self()).
  Types: `Application :: atom()`.
  """.
  -spec get_application() -> undefined | {ok, Application}.

  -doc """
  Returns the name of the application to which the process Pid or the module Module belongs.
  Types: `PidOrModule :: (Pid :: pid()) | (Module :: module()), Application :: atom()`.
  """.
  -spec get_application(PidOrModule) -> undefined | {ok, Application}.

  -doc """
  Equivalent to get_env(application:get_application(), Par).
  Types: `Par :: atom(), Val :: term()`.
  """.
  -spec get_env(Par) -> undefined | {ok, Val}.

  -doc """
  Returns the value of configuration parameter Par for Application.
  Types: `Application :: atom(), Par :: atom(), Val :: term()`.
  """.
  -spec get_env(Application, Par) -> undefined | {ok, Val}.

  -doc """
  Works like get_env/2 but returns value Def when configuration parameter Par does not exist.
  Types: `Application :: atom(), Par :: atom(), Def :: term(), Val :: term()`.
  """.
  -spec get_env(Application, Par, Def) -> Val.

  -doc """
  Equivalent to get_key(application:get_application(), Key).
  Types: `Key :: atom(), Val :: term()`.
  """.
  -spec get_key(Key) -> undefined | {ok, Val}.

  -doc """
  Returns the value of the application specification key Key for Application.
  Types: `Application :: atom(), Key :: atom(), Val :: term()`.
  """.
  -spec get_key(Application, Key) -> undefined | {ok, Val}.

  -doc """
  Returns the Pid of the supervisor running at the root of Application.
  Types: `Pid :: pid(), Application :: atom()`.
  """.
  -spec get_supervisor(Application) -> undefined | {ok, Pid}.

  -doc """
  Equivalent to load(AppDescr, []).
  Types: `AppDescr :: Application | (AppSpec :: application_spec()), Application :: atom(), Reason :: term()`.
  """.
  -spec load(AppDescr) -> ok | {error, Reason}.

  -doc """
  Loads the application specification for an application into the application controller. It also loads the application specifications for any included applications. Notice that the function does not load the Erlang object code.
  Types: `AppDescr :: Application | (AppSpec :: application_spec()), Application :: atom(), Distributed :: {Application, Nodes} | {Application, Time, Nodes} | default, Nodes :: [node() | tuple_of(node())], Time :: pos_integer(), Reason :: term()`.
  """.
  -spec load(AppDescr, Distributed) -> ok | {error, Reason}.

  -doc """
  Returns a list with information about the applications, and included applications, which are loaded using load/1,2. Application is the application name. Description and Vsn are the values of their description and vsn application specification keys, respectively.
  Types: `Application :: atom(), Description :: string(), Vsn :: string()`.
  """.
  -spec loaded_applications() -> [{Application, Description, Vsn}].

  -doc """
  Changes the permission for Application to run at the current node. The application must be loaded using load/1,2 for the function to have effect.
  Types: `Application :: atom(), Permission :: boolean(), Reason :: term()`.
  """.
  -spec permit(Application, Permission) -> ok | {error, Reason}.

  -doc """
  Equivalent to set_env(Config, []).
  Types: `Config :: [{Application, Env}], Application :: atom(), Env :: [{Par :: atom(), Val :: term()}]`.
  """.
  -spec set_env(Config) -> ok.

  -doc """
  Sets the configuration Config for multiple applications.
  Types: `Config :: [{Application, Env}], Application :: atom(), Env :: [{Par :: atom(), Val :: term()}], Opts :: [{timeout, timeout()} | {persistent, boolean()}]`.
  """.
  -spec set_env(Config, Opts) -> ok.

  -doc """
  Equivalent to set_env(Application, Par, Val, []).
  Types: `Application :: atom(), Par :: atom(), Val :: term()`.
  """.
  -spec set_env(Application, Par, Val) -> ok.

  -doc """
  Sets the value of configuration parameter Par for Application.
  Types: `Application :: atom(), Par :: atom(), Val :: term(), Opts :: [{timeout, timeout()} | {persistent, boolean()}]`.
  """.
  -spec set_env(Application, Par, Val, Opts) -> ok.

  -doc """
  Equivalent to start(Application, temporary).
  Types: `Application :: atom(), Reason :: term()`.
  """.
  -spec start(Application) -> ok | {error, Reason}.

  -doc """
  Starts Application. If it is not loaded, the application controller first loads it using load/1. It ensures that any included applications are loaded, but does not start them. That is assumed to be taken care of in the code for Application.
  Types: `Application :: atom(), Type :: restart_type(), Reason :: term()`.
  """.
  -spec start(Application, Type) -> ok | {error, Reason}.

  -doc """
  This function is intended to be called by a process belonging to an application, when the application is started, to determine the start type, which is StartType or local.
  Types: `StartType :: start_type()`.
  """.
  -spec start_type() -> StartType | undefined | local.

  -doc """
  Stops Application. The application master calls Module:prep_stop/1, if such a function is defined, and then tells the top supervisor of the application to shut down (see supervisor).
  Types: `Application :: atom(), Reason :: term()`.
  """.
  -spec stop(Application) -> ok | {error, Reason}.

  -doc """
  Takes over the distributed application Application, which executes at another node Node.
  Types: `Application :: atom(), Type :: restart_type(), Reason :: term()`.
  """.
  -spec takeover(Application, Type) -> ok | {error, Reason}.

  -doc """
  Unloads the application specification for Application from the application controller. It also unloads the application specifications for any included applications. Notice that the function does not purge the Erlang object code.
  Types: `Application :: atom(), Reason :: term()`.
  """.
  -spec unload(Application) -> ok | {error, Reason}.

  -doc """
  Equivalent to unset_env(Application, Par, []).
  Types: `Application :: atom(), Par :: atom()`.
  """.
  -spec unset_env(Application, Par) -> ok.

  -doc """
  Removes the configuration parameter Par and its value for Application.
  Types: `Application :: atom(), Par :: atom(), Opts :: [{timeout, timeout()} | {persistent, boolean()}]`.
  """.
  -spec unset_env(Application, Par, Opts) -> ok.

  -doc """
  Equivalent to which_applications(5000).
  Types: `Application :: atom(), Description :: string(), Vsn :: string()`.
  """.
  -spec which_applications() -> [{Application, Description, Vsn}].

  -doc """
  Returns a list with information about the applications that are currently running.
  Types: `Timeout :: timeout(), Application :: atom(), Description :: string(), Vsn :: string()`.
  """.
  -spec which_applications(Timeout) -> [{Application, Description, Vsn}].
