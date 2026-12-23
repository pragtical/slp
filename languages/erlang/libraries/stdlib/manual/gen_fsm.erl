-doc """
Erlang/OTP stdlib module. Call its exports as `gen_fsm:Function(Args)`.
""".
-module(gen_fsm).

  -doc """
  Cancel an internal timer in a generic FSM.
  Types: `Ref :: reference(), RemainingTime :: non_neg_integer()`.
  """.
  -spec cancel_timer(Ref) -> RemainingTime | false.

  -doc """
  Enter the gen_fsm receive loop.
  Types: `Module :: module(), Options :: [enter_loop_opt()], StateName :: atom(), StateData :: term()`.
  """.
  -spec enter_loop(Module, Options, StateName, StateData) -> no_return().

  -doc """
  Enter the gen_fsm receive loop.
  Types: `Module :: module(), Options :: [enter_loop_opt()], StateName :: atom(), StateData :: term(), FsmName :: fsm_name(); (Module, Options, StateName, StateData, Timeout) -> no_return() when Module :: module(), Options :: enter_loop_opt(), StateName :: atom(), StateData :: term(), Timeout :: timeout()`.
  """.
  -spec enter_loop(Module, Options, StateName, StateData, FsmName) -> no_return().

  -doc """
  Enter the gen_fsm receive loop.
  Types: `Module :: module(), Options :: [enter_loop_opt()], StateName :: atom(), StateData :: term(), FsmName :: fsm_name() | pid(), Timeout :: timeout()`.
  """.
  -spec enter_loop(Module, Options, StateName, StateData, FsmName, Timeout) -> no_return().

  -doc """
  Send a reply to a caller.
  Types: `Caller :: from(), Reply :: term(), Result :: term()`.
  """.
  -spec reply(Caller, Reply) -> Result.

  -doc """
  Send an event asynchronously to a generic FSM.
  Types: `FsmRef :: fsm_ref(), Event :: term()`.
  """.
  -spec send_all_state_event(FsmRef, Event) -> ok.

  -doc """
  Send an event asynchronously to a generic FSM.
  Types: `FsmRef :: fsm_ref(), Event :: term()`.
  """.
  -spec send_event(FsmRef, Event) -> ok.

  -doc """
  Send a delayed event internally in a generic FSM.
  Types: `Time :: non_neg_integer(), Event :: term(), Ref :: reference()`.
  """.
  -spec send_event_after(Time, Event) -> Ref.

  -doc """
  Create a standalone gen_fsm process, not registered.
  Types: `Module :: module(), Args :: term(), Options :: [start_opt()], Result :: {ok, Pid} | ignore | {error, Reason}, Pid :: pid(), Reason :: term()`.
  """.
  -spec start(Module, Args, Options) -> Result.

  -doc """
  Create a standalone gen_fsm process.
  Types: `FsmName :: fsm_name(), Module :: module(), Args :: term(), Options :: [start_opt()], Result :: {ok, Pid} | ignore | {error, Reason}, Pid :: pid(), Reason :: {already_started, Pid} | term()`.
  """.
  -spec start(FsmName, Module, Args, Options) -> Result.

  -doc """
  Create a gen_fsm process in a supervision tree, not registered.
  Types: `Module :: module(), Args :: term(), Options :: [start_opt()], Result :: {ok, Pid} | ignore | {error, Reason}, Pid :: pid(), Reason :: term()`.
  """.
  -spec start_link(Module, Args, Options) -> Result.

  -doc """
  Create a gen_fsm process in a supervision tree.
  Types: `FsmName :: fsm_name(), Module :: module(), Args :: term(), Options :: [start_opt()], Result :: {ok, Pid} | ignore | {error, Reason}, Pid :: pid(), Reason :: {already_started, Pid} | term()`.
  """.
  -spec start_link(FsmName, Module, Args, Options) -> Result.

  -doc """
  Send a time-out event internally in a generic FSM.
  Types: `Time :: non_neg_integer(), Msg :: term(), Ref :: reference()`.
  """.
  -spec start_timer(Time, Msg) -> Ref.

  -doc """
  Equivalent to stop(FsmRef, normal, infinity).
  Types: `FsmRef :: fsm_ref()`.
  """.
  -spec stop(FsmRef) -> ok.

  -doc """
  Synchronously stop a generic FSM.
  Types: `FsmRef :: fsm_ref(), Reason :: term(), Timeout :: timeout()`.
  """.
  -spec stop(FsmRef, Reason, Timeout) -> ok.

  -doc """
  Equivalent to sync_send_all_state_event(FsmRef, Event, 5000).
  Types: `FsmRef :: fsm_ref(), Event :: term(), Reply :: term()`.
  """.
  -spec sync_send_all_state_event(FsmRef, Event) -> Reply.

  -doc """
  Send an event synchronously to a generic FSM.
  Types: `FsmRef :: fsm_ref(), Event :: term(), Timeout :: timeout(), Reply :: term()`.
  """.
  -spec sync_send_all_state_event(FsmRef, Event, Timeout) -> Reply.

  -doc """
  Equivalent to sync_send_event(FsmRef, Event, 5000).
  Types: `FsmRef :: fsm_ref(), Event :: term(), Reply :: term()`.
  """.
  -spec sync_send_event(FsmRef, Event) -> Reply.

  -doc """
  Send an event synchronously to a generic FSM.
  Types: `FsmRef :: fsm_ref(), Event :: term(), Timeout :: timeout(), Reply :: term()`.
  """.
  -spec sync_send_event(FsmRef, Event, Timeout) -> Reply.
