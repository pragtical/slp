-doc """
Erlang/OTP os_mon module. Call its exports as `memsup:Function(Args)`.
""".
-module(memsup).

  -doc """
  Returns the time interval, in milliseconds, for the periodic memory check.
  """.
  -spec get_check_interval() -> Milliseconds :: timer:time().

  -doc """
  Returns the timeout value, in seconds, for memory checks.
  """.
  -spec get_helper_timeout() -> Seconds :: integer().

  -doc """
  Returns the result of the latest memory check, where Total is the total memory size and Allocated the allocated memory size, in bytes.
  Types: `Total :: integer(), Allocated :: integer(), Worst :: {Pid, PidAllocated} | undefined, Pid :: pid(), PidAllocated :: integer()`.
  """.
  -spec get_memory_data() -> {Total, Allocated, Worst}.

  -doc """
  Returns the wordsize of the current running operating system.
  Types: `Wordsize :: 32 | 64 | unsupported_os`.
  """.
  -spec get_os_wordsize() -> Wordsize.

  -doc """
  Returns the threshold, in percent, for process memory allocation.
  """.
  -spec get_procmem_high_watermark() -> integer().

  -doc """
  Returns the threshold, in percent, for system memory allocation.
  """.
  -spec get_sysmem_high_watermark() -> integer().

  -doc """
  Invokes a memory check and returns the resulting, system dependent, data as a list of tagged tuples, where Tag currently can be one of the following:
  Types: `MemDataList :: [{Tag, Size}], Tag :: atom(), Size :: integer()`.
  """.
  -spec get_system_memory_data() -> MemDataList.

  -doc """
  Changes the time interval, given in minutes, for the periodic memory check.
  """.
  -spec set_check_interval(Minutes :: non_neg_integer()) -> ok.

  -doc """
  Changes the timeout value, given in seconds, for memory checks.
  """.
  -spec set_helper_timeout(Seconds :: non_neg_integer()) -> ok.

  -doc """
  Changes the threshold, given as a float, for process memory allocation.
  """.
  -spec set_procmem_high_watermark(Float :: term()) -> ok.

  -doc """
  Changes the threshold, given as a float, for system memory allocation.
  """.
  -spec set_sysmem_high_watermark(Float :: term()) -> ok.
