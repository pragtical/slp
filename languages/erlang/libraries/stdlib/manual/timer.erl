-doc """
Erlang/OTP stdlib module. Call its exports as `timer:Function(Args)`.
""".
-module(timer).

  -doc """
  Evaluates spawn(erlang, apply, [Function, []]) after Time milliseconds.
  Types: `Time :: time(), Function :: fun(() -> _), TRef :: tref(), Reason :: term()`.
  """.
  -spec apply_after(Time, Function) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates spawn(erlang, apply, [Function, Arguments]) after Time milliseconds.
  Types: `Time :: time(), Function :: fun((...) -> _), Arguments :: [term()], TRef :: tref(), Reason :: term()`.
  """.
  -spec apply_after(Time, Function, Arguments) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates spawn(Module, Function, Arguments) after Time milliseconds.
  Types: `Time :: time(), Module :: module(), Function :: atom(), Arguments :: [term()], TRef :: tref(), Reason :: term()`.
  """.
  -spec apply_after(Time, Module, Function, Arguments) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates spawn(erlang, apply, [Function, []]) repeatedly at intervals of Time, irrespective of whether a previously spawned process has finished or not.
  Types: `Time :: time(), Function :: fun(() -> _), TRef :: tref(), Reason :: term()`.
  """.
  -spec apply_interval(Time, Function) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates spawn(erlang, apply, [Function, Arguments]) repeatedly at intervals of Time, irrespective of whether a previously spawned process has finished or not.
  Types: `Time :: time(), Function :: fun((...) -> _), Arguments :: [term()], TRef :: tref(), Reason :: term()`.
  """.
  -spec apply_interval(Time, Function, Arguments) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates spawn(Module, Function, Arguments) repeatedly at intervals of Time, irrespective of whether a previously spawned process has finished or not.
  Types: `Time :: time(), Module :: module(), Function :: atom(), Arguments :: [term()], TRef :: tref(), Reason :: term()`.
  """.
  -spec apply_interval(Time, Module, Function, Arguments) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates spawn(erlang, apply, [Function, []]) repeatedly at intervals of Time, waiting for the spawned process to finish before starting the next.
  Types: `Time :: time(), Function :: fun(() -> _), TRef :: tref(), Reason :: term()`.
  """.
  -spec apply_repeatedly(Time, Function) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates spawn(erlang, apply, [Function, Arguments]) repeatedly at intervals of Time, waiting for the spawned process to finish before starting the next.
  Types: `Time :: time(), Function :: fun((...) -> _), Arguments :: [term()], TRef :: tref(), Reason :: term()`.
  """.
  -spec apply_repeatedly(Time, Function, Arguments) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates spawn(Module, Function, Arguments) repeatedly at intervals of Time, waiting for the spawned process to finish before starting the next.
  Types: `Time :: time(), Module :: module(), Function :: atom(), Arguments :: [term()], TRef :: tref(), Reason :: term()`.
  """.
  -spec apply_repeatedly(Time, Module, Function, Arguments) -> {ok, TRef} | {error, Reason}.

  -doc """
  Cancels a previously requested time-out. TRef is a unique timer reference returned by the related timer function.
  Types: `TRef :: tref(), Reason :: term()`.
  """.
  -spec cancel(TRef) -> {ok, cancel} | {error, Reason}.

  -doc """
  Equivalent to exit_after(Time, self(), Reason).
  Types: `Time :: time(), TRef :: tref(), Reason1 :: term(), Reason2 :: term()`.
  """.
  -spec exit_after(Time, Reason1) -> {ok, TRef} | {error, Reason2}.

  -doc """
  Sends an exit signal with reason Reason1 to Target, which can be a local process identifier or an atom of a registered name.
  Types: `Time :: time(), Target :: pid() | (RegName :: atom()), TRef :: tref(), Reason1 :: term(), Reason2 :: term()`.
  """.
  -spec exit_after(Time, Target, Reason1) -> {ok, TRef} | {error, Reason2}.

  -doc """
  Returns the number of milliseconds in Hours + Minutes + Seconds.
  Types: `Hours :: non_neg_integer(), Minutes :: non_neg_integer(), Seconds :: non_neg_integer(), MilliSeconds :: time()`.
  """.
  -spec hms(Hours, Minutes, Seconds) -> MilliSeconds.

  -doc """
  Returns the number of milliseconds in Hours.
  Types: `Hours :: non_neg_integer(), MilliSeconds :: time()`.
  """.
  -spec hours(Hours) -> MilliSeconds.

  -doc """
  Equivalent to exit_after(Time, self(), kill).
  Types: `Time :: time(), TRef :: tref(), Reason2 :: term()`.
  """.
  -spec kill_after(Time) -> {ok, TRef} | {error, Reason2}.

  -doc """
  Equivalent to exit_after(Time, Target, kill).
  Types: `Time :: time(), Target :: pid() | (RegName :: atom()), TRef :: tref(), Reason2 :: term()`.
  """.
  -spec kill_after(Time, Target) -> {ok, TRef} | {error, Reason2}.

  -doc """
  Returns the number of milliseconds in Minutes.
  Types: `Minutes :: non_neg_integer(), MilliSeconds :: time()`.
  """.
  -spec minutes(Minutes) -> MilliSeconds.

  -doc """
  Calculates the time difference Tdiff = T2 - T1 in microseconds, where T1 and T2 are time-stamp tuples on the same format as returned from erlang:timestamp/0 or os:timestamp/0.
  Types: `T1 :: erlang:timestamp(), T2 :: erlang:timestamp(), Tdiff :: integer()`.
  """.
  -spec now_diff(T2, T1) -> Tdiff.

  -doc """
  Returns the number of milliseconds in Seconds.
  Types: `Seconds :: non_neg_integer(), MilliSeconds :: time()`.
  """.
  -spec seconds(Seconds) -> MilliSeconds.

  -doc """
  Equivalent to send_after(Time, self(), Message).
  Types: `Time :: time(), Message :: term(), TRef :: tref(), Reason :: term()`.
  """.
  -spec send_after(Time, Message) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates Destination ! Message after Time milliseconds.
  Types: `Time :: time(), Destination :: pid() | (RegName :: atom()) | {RegName :: atom(), Node :: node()}, Message :: term(), TRef :: tref(), Reason :: term()`.
  """.
  -spec send_after(Time, Destination, Message) -> {ok, TRef} | {error, Reason}.

  -doc """
  Equivalent to send_interval(Time, self(), Message).
  Types: `Time :: time(), Message :: term(), TRef :: tref(), Reason :: term()`.
  """.
  -spec send_interval(Time, Message) -> {ok, TRef} | {error, Reason}.

  -doc """
  Evaluates Destination ! Message repeatedly after Time milliseconds.
  Types: `Time :: time(), Destination :: pid() | (RegName :: atom()) | {RegName :: atom(), Node :: node()}, Message :: term(), TRef :: tref(), Reason :: term()`.
  """.
  -spec send_interval(Time, Destination, Message) -> {ok, TRef} | {error, Reason}.

  -doc """
  Suspends the process calling this function for Time milliseconds and then returns ok, or suspends the process forever if Time is the atom infinity. Naturally, this function does not return immediately.
  Types: `Time :: time() | infinity`.
  """.
  -spec sleep(Time) -> ok.

  -doc """
  Starts the timer server.
  """.
  -spec start() -> ok.

  -doc """
  Equivalent to tc(Fun, microsecond).
  Types: `Fun :: fun(() -> term()), Time :: integer(), Value :: term()`.
  """.
  -spec tc(Fun) -> {Time, Value}.

  -doc """
  Measures the execution time of Fun.
  Types: `Fun :: fun((...) -> term()), Arguments :: [term()], Time :: integer(), Value :: term(); (Fun, TimeUnit) -> {Time, Value} when Fun :: fun(() -> term()), TimeUnit :: erlang:time_unit(), Time :: integer(), Value :: term()`.
  """.
  -spec tc(Fun, Arguments) -> {Time, Value}.

  -doc """
  Measures the execution time of Fun or apply(Module, Function, Arguments).
  Types: `Module :: module(), Function :: atom(), Arguments :: [term()], Time :: integer(), Value :: term(); (Fun, Arguments, TimeUnit) -> {Time, Value} when Fun :: fun((...) -> term()), Arguments :: [term()], TimeUnit :: erlang:time_unit(), Time :: integer(), Value :: term()`.
  """.
  -spec tc(Module, Function, Arguments) -> {Time, Value}.

  -doc """
  Evaluates apply(Module, Function, Arguments) and measures the elapsed real time as reported by erlang:monotonic_time/0.
  Types: `Module :: module(), Function :: atom(), Arguments :: [term()], TimeUnit :: erlang:time_unit(), Time :: integer(), Value :: term()`.
  """.
  -spec tc(Module, Function, Arguments, TimeUnit) -> {Time, Value}.
