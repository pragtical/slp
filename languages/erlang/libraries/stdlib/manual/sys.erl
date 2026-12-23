-doc """
Erlang/OTP stdlib module. Call its exports as `sys:Function(Args)`.
""".
-module(sys).

  -doc """
  Equivalent to change_code(Name, Module, OldVsn, Extra, 5000).
  Types: `Name :: name(), Module :: module(), OldVsn :: undefined | term(), Extra :: term(), Reason :: term()`.
  """.
  -spec change_code(Name, Module, OldVsn, Extra) -> ok | {error, Reason}.

  -doc """
  Tells the process to change code.
  Types: `Name :: name(), Module :: module(), OldVsn :: undefined | term(), Extra :: term(), Timeout :: timeout(), Reason :: term()`.
  """.
  -spec change_code(Name, Module, OldVsn, Extra, Timeout) -> ok | {error, Reason}.

  -doc """
  Can be used by a process that initiates a debug structure from a list of options. The values of argument Opt are the same as for the corresponding functions.
  """.
  -spec debug_options([Opt :: debug_option()]) -> [dbg_opt()].

  -doc """
  Gets the data associated with a debug option. Default is returned if Item is not found. Can be used by the process to retrieve debug data for printing before it terminates.
  Types: `Item :: log | statistics, Debug :: [dbg_opt()], Default :: term()`.
  """.
  -spec get_debug(Item, Debug, Default) -> term().

  -doc """
  Returns the logged system events in the debug structure, that is the last argument to handle_debug/4.
  Types: `Debug :: [dbg_opt()]`.
  """.
  -spec get_log(Debug) -> [system_event()].

  -doc """
  Equivalent to get_state(Name, 5000).
  Types: `Name :: name(), State :: term()`.
  """.
  -spec get_state(Name) -> State.

  -doc """
  Gets the state of the process.
  Types: `Name :: name(), Timeout :: timeout(), State :: term()`.
  """.
  -spec get_state(Name, Timeout) -> State.

  -doc """
  Equivalent to get_status(Name, 5000).
  Types: `Name :: name(), Status :: {status, Pid :: pid(), {module, Module :: module()}, [SItem]}, SItem :: (PDict :: [{Key :: term(), Value :: term()}]) | (SysState :: running | suspended) | (Parent :: pid()) | (Dbg :: [dbg_opt()]) | (Misc :: term())`.
  """.
  -spec get_status(Name) -> Status.

  -doc """
  Gets the status of the process.
  Types: `Name :: name(), Timeout :: timeout(), Status :: {status, Pid :: pid(), {module, Module :: module()}, [SItem]}, SItem :: (PDict :: [{Key :: term(), Value :: term()}]) | (SysState :: running | suspended) | (Parent :: pid()) | (Dbg :: [dbg_opt()]) | (Misc :: term())`.
  """.
  -spec get_status(Name, Timeout) -> Status.

  -doc """
  This function is called by a process when it generates a system event. FormFunc is a formatting function, called as FormFunc(Device, Event, Extra) to print the events, which is necessary if tracing is activated. Extra is any extra information that the process needs in the format function, for example, the process name.
  Types: `Debug :: [dbg_opt()], FormFunc :: format_fun(), Extra :: term(), Event :: system_event()`.
  """.
  -spec handle_debug(Debug, FormFunc, Extra, Event) -> [dbg_opt()].

  -doc """
  This function is used by a process module to take care of system messages. The process receives a {system, From, Msg} message and passes Msg and From to this function.
  Types: `Msg :: term(), From :: {pid(), Tag :: _}, Parent :: pid(), Module :: module(), Debug :: [dbg_opt()], Misc :: term()`.
  """.
  -spec handle_system_msg(Msg, From, Parent, Module, Debug, Misc) -> no_return().

  -doc """
  Equivalent to install(Name, FuncSpec, 5000).
  Types: `Name :: name(), FuncSpec :: {Func, FuncState} | {FuncId, Func, FuncState}, FuncId :: term(), Func :: dbg_fun(), FuncState :: term()`.
  """.
  -spec install(Name, FuncSpec) -> ok.

  -doc """
  Enables installation of alternative debug functions. An example of such a function is a trigger, a function that waits for some special event and performs some action when the event is generated. For example, turning on low-level tracing.
  Types: `Name :: name(), FuncSpec :: {Func, FuncState} | {FuncId, Func, FuncState}, FuncId :: term(), Func :: dbg_fun(), FuncState :: term(), Timeout :: timeout()`.
  """.
  -spec install(Name, FuncSpec, Timeout) -> ok.

  -doc """
  Equivalent to log(Name, Flag, 5000).
  Types: `Name :: name(), Flag :: true | {true, N :: pos_integer()} | false | get | print`.
  """.
  -spec log(Name, Flag) -> ok | {ok, [system_event()]}.

  -doc """
  Turns the logging of system events on or off. If on, a maximum of N events are kept in the debug structure (default is 10).
  Types: `Name :: name(), Flag :: true | {true, N :: pos_integer()} | false | get | print, Timeout :: timeout()`.
  """.
  -spec log(Name, Flag, Timeout) -> ok | {ok, [system_event()]}.

  -doc """
  Equivalent to log_to_file(Name, FileName, 5000).
  Types: `Name :: name(), Flag :: (FileName :: string()) | false`.
  """.
  -spec log_to_file(Name, Flag) -> ok | {error, open_file}.

  -doc """
  Enables or disables the logging of all system events in text format to the file. The events are formatted with a function that is defined by the process that generated the event (with a call to handle_debug/4). The file is opened with encoding UTF-8.
  Types: `Name :: name(), Flag :: (FileName :: string()) | false, Timeout :: timeout()`.
  """.
  -spec log_to_file(Name, Flag, Timeout) -> ok | {error, open_file}.

  -doc """
  Equivalent to no_debug(Name, 5000).
  Types: `Name :: name()`.
  """.
  -spec no_debug(Name) -> ok.

  -doc """
  Turns off all debugging for the process. This includes functions that are installed explicitly with function install/2,3, for example, triggers.
  Types: `Name :: name(), Timeout :: timeout()`.
  """.
  -spec no_debug(Name, Timeout) -> ok.

  -doc """
  Prints the logged system events in the debug structure, using FormFunc as defined when the event was generated by a call to handle_debug/4.
  Types: `Debug :: [dbg_opt()]`.
  """.
  -spec print_log(Debug) -> ok.

  -doc """
  Equivalent to remove(Name, FuncOrFuncId, 5000).
  Types: `Name :: name(), Func :: dbg_fun(), FuncId :: term()`.
  """.
  -spec remove(Name, Func | FuncId) -> ok.

  -doc """
  Removes an installed debug function from the process. Func or FuncId must be the same as previously installed.
  Types: `Name :: name(), Func :: dbg_fun(), FuncId :: term(), Timeout :: timeout()`.
  """.
  -spec remove(Name, Func | FuncId, Timeout) -> ok.

  -doc """
  Equivalent to replace_state(Name, StateFun, 5000).
  Types: `Name :: name(), StateFun :: fun((State :: term()) -> NewState :: term()), NewState :: term()`.
  """.
  -spec replace_state(Name, StateFun) -> NewState.

  -doc """
  Replaces the state of the process, and returns the new state.
  Types: `Name :: name(), StateFun :: fun((State :: term()) -> NewState :: term()), Timeout :: timeout(), NewState :: term()`.
  """.
  -spec replace_state(Name, StateFun, Timeout) -> NewState.

  -doc """
  Equivalent to resume(Name, 5000).
  Types: `Name :: name()`.
  """.
  -spec resume(Name) -> ok.

  -doc """
  Resumes a suspended process.
  Types: `Name :: name(), Timeout :: timeout()`.
  """.
  -spec resume(Name, Timeout) -> ok.

  -doc """
  Equivalent to statistics(Name, Flag, 5000).
  Types: `Name :: name(), Flag :: true | false | get, Statistics :: [StatisticsTuple] | no_statistics, StatisticsTuple :: {start_time, DateTime1} | {current_time, DateTime2} | {reductions, non_neg_integer()} | {messages_in, non_neg_integer()} | {messages_out, non_neg_integer()}, DateTime1 :: file:date_time(), DateTime2 :: file:date_time()`.
  """.
  -spec statistics(Name, Flag) -> ok | {ok, Statistics}.

  -doc """
  Enables or disables the collection of statistics. If Flag is get, the statistical collection is returned.
  Types: `Name :: name(), Flag :: true | false | get, Statistics :: [StatisticsTuple] | no_statistics, StatisticsTuple :: {start_time, DateTime1} | {current_time, DateTime2} | {reductions, non_neg_integer()} | {messages_in, non_neg_integer()} | {messages_out, non_neg_integer()}, DateTime1 :: file:date_time(), DateTime2 :: file:date_time(), Timeout :: timeout()`.
  """.
  -spec statistics(Name, Flag, Timeout) -> ok | {ok, Statistics}.

  -doc """
  Equivalent to suspend(Name, 5000).
  Types: `Name :: name()`.
  """.
  -spec suspend(Name) -> ok.

  -doc """
  Suspends the process. When the process is suspended, it only responds to other system messages, but not other messages.
  Types: `Name :: name(), Timeout :: timeout()`.
  """.
  -spec suspend(Name, Timeout) -> ok.

  -doc """
  Equivalent to terminate(Name, Reason, 5000).
  Types: `Name :: name(), Reason :: term()`.
  """.
  -spec terminate(Name, Reason) -> ok.

  -doc """
  Orders the process to terminate with the specified Reason. The termination is done asynchronously, so it is not guaranteed that the process is terminated when the function returns.
  Types: `Name :: name(), Reason :: term(), Timeout :: timeout()`.
  """.
  -spec terminate(Name, Reason, Timeout) -> ok.

  -doc """
  Equivalent to trace(Name, Flag, 5000).
  Types: `Name :: name(), Flag :: boolean()`.
  """.
  -spec trace(Name, Flag) -> ok.

  -doc """
  Prints all system events on standard_io. The events are formatted with a function that is defined by the process that generated the event (with a call to handle_debug/4).
  Types: `Name :: name(), Flag :: boolean(), Timeout :: timeout()`.
  """.
  -spec trace(Name, Flag, Timeout) -> ok.
