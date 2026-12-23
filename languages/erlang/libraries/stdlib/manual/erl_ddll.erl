-doc """
Erlang/OTP kernel module. Call its exports as `erl_ddll:Function(Args)`.
""".
-module(erl_ddll).

  -doc """
  Removes a driver monitor in much the same way as erlang:demonitor/1 in ERTS does with process monitors.
  Types: `MonitorRef :: reference()`.
  """.
  -spec demonitor(MonitorRef) -> ok.

  -doc """
  Takes an ErrorDesc returned by load, unload, or reload functions and returns a string that describes the error or warning.
  Types: `ErrorDesc :: term()`.
  """.
  -spec format_error(ErrorDesc) -> string().

  -doc """
  Returns a list of tuples {DriverName, InfoList}, where InfoList is the result of calling info/1 for that DriverName. Only dynamically linked-in drivers are included in the list.
  Types: `AllInfoList :: [DriverInfo], DriverInfo :: {DriverName, InfoList}, DriverName :: string(), InfoList :: [InfoItem], InfoItem :: {Tag :: atom(), Value :: term()}`.
  """.
  -spec info() -> AllInfoList.

  -doc """
  Returns a list of tuples {Tag, Value}, where Tag is the information item and Value is the result of calling info/2 with this driver name and this tag. The result is a tuple list containing all information available about a driver.
  Types: `Name :: driver(), InfoList :: [InfoItem, ...], InfoItem :: {Tag :: atom(), Value :: term()}`.
  """.
  -spec info(Name) -> InfoList.

  -doc """
  Returns specific information about one aspect of a driver. Parameter Tag specifies which aspect to get information about. The return Value differs between different tags:
  Types: `Name :: driver(), Tag :: processes | driver_options | port_count | linked_in_driver | permanent | awaiting_load | awaiting_unload, Value :: term()`.
  """.
  -spec info(Name, Tag) -> Value.

  -doc """
  Loads and links the dynamic driver Name. Path is a file path to the directory containing the driver. Name must be a shareable object/dynamic library. Two drivers with different Path parameters cannot be loaded under the same name. Name is a string or atom containing at least one character.
  Types: `Path :: path(), Name :: driver(), ErrorDesc :: term()`.
  """.
  -spec load(Path, Name) -> ok | {error, ErrorDesc}.

  -doc """
  Works essentially as load/2, but loads the driver with other options. All ports using the driver are killed with reason driver_unloaded when the driver is to be unloaded.
  Types: `Path :: path(), Name :: driver(), ErrorDesc :: term()`.
  """.
  -spec load_driver(Path, Name) -> ok | {error, ErrorDesc}.

  -doc """
  Returns a list of all the available drivers, both (statically) linked-in and dynamically loaded ones.
  Types: `Drivers :: [Driver], Driver :: string()`.
  """.
  -spec loaded_drivers() -> {ok, Drivers}.

  -doc """
  Creates a driver monitor and works in many ways as erlang:monitor/2 in ERTS, does for processes. When a driver changes state, the monitor results in a monitor message that is sent to the calling process. MonitorRef returned by this function is included in the message sent.
  Types: `Tag :: driver, Item :: {Name, When}, Name :: driver(), When :: loaded | unloaded | unloaded_only, MonitorRef :: reference()`.
  """.
  -spec monitor(Tag, Item) -> MonitorRef.

  -doc """
  Reloads the driver named Name from a possibly different Path than previously used. This function is used in the code change scenario described in the introduction.
  Types: `Path :: path(), Name :: driver(), ErrorDesc :: pending_process | OpaqueError, OpaqueError :: term()`.
  """.
  -spec reload(Path, Name) -> ok | {error, ErrorDesc}.

  -doc """
  Works exactly as reload/2, but for drivers loaded with the load_driver/2 interface.
  Types: `Path :: path(), Name :: driver(), ErrorDesc :: pending_process | OpaqueError, OpaqueError :: term()`.
  """.
  -spec reload_driver(Path, Name) -> ok | {error, ErrorDesc}.

  -doc """
  Provides more control than the load/2/reload/2 and load_driver/2/reload_driver/2 interfaces. It never waits for completion of other operations related to the driver, but immediately returns the status of the driver as one of the following:
  Types: `Path :: path(), Name :: driver(), OptionList :: [Option], Option :: {driver_options, DriverOptionList} | {monitor, MonitorOption} | {reload, ReloadOption}, DriverOptionList :: [DriverOption], DriverOption :: kill_ports, MonitorOption :: pending_driver | pending, ReloadOption :: pending_driver | pending, Status :: loaded | already_loaded | PendingStatus, PendingStatus :: pending_driver | pending_process, Ref :: reference(), ErrorDesc :: ErrorAtom | OpaqueError, ErrorAtom :: linked_in_driver | inconsistent | permanent | not_loaded_by_this_process | not_loaded | pending_reload | pending_process, OpaqueError :: term()`.
  """.
  -spec try_load(Path, Name, OptionList) -> {ok, Status} | {ok, PendingStatus, Ref} | {error, ErrorDesc}.

  -doc """
  This is the low-level function to unload (or decrement reference counts of) a driver. It can be used to force port killing, in much the same way as the driver option kill_ports implicitly does. Also, it can trigger a monitor either because other users still have the driver loaded or because open ports use the driver.
  Types: `Name :: driver(), OptionList :: [Option], Option :: {monitor, MonitorOption} | kill_ports, MonitorOption :: pending_driver | pending, Status :: unloaded | PendingStatus, PendingStatus :: pending_driver | pending_process, Ref :: reference(), ErrorAtom :: linked_in_driver | not_loaded | not_loaded_by_this_process | permanent`.
  """.
  -spec try_unload(Name, OptionList) -> {ok, Status} | {ok, PendingStatus, Ref} | {error, ErrorAtom}.

  -doc """
  Unloads, or at least dereferences the driver named Name. If the caller is the last user of the driver, and no more open ports use the driver, the driver gets unloaded. Otherwise, unloading is delayed until all ports are closed and no users remain.
  Types: `Name :: driver(), ErrorDesc :: term()`.
  """.
  -spec unload(Name) -> ok | {error, ErrorDesc}.

  -doc """
  Unloads, or at least dereferences the driver named Name. If the caller is the last user of the driver, all remaining open ports using the driver are killed with reason driver_unloaded and the driver eventually gets unloaded.
  Types: `Name :: driver(), ErrorDesc :: term()`.
  """.
  -spec unload_driver(Name) -> ok | {error, ErrorDesc}.
