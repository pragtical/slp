-doc """
Erlang/OTP os_mon module. Call its exports as `disksup:Function(Args)`.
""".
-module(disksup).

  -doc """
  Returns the threshold, in percent, for disk space utilization.
  """.
  -spec get_almost_full_threshold() -> Percent :: integer().

  -doc """
  Returns the time interval, in milliseconds, for the periodic disk space check.
  """.
  -spec get_check_interval() -> Milliseconds :: timer:time().

  -doc """
  Returns the result of the latest disk check.
  Types: `DiskData :: {Id, TotalKiB, Capacity}, Id :: string(), TotalKiB :: integer(), Capacity :: integer()`.
  """.
  -spec get_disk_data() -> [DiskData].

  -doc """
  Immediately fetches total space, available space and capacity for local disks.
  Types: `DiskData :: {Id, TotalKiB, AvailableKiB, Capacity}, Id :: string(), TotalKiB :: integer(), AvailableKiB :: integer(), Capacity :: integer()`.
  """.
  -spec get_disk_info() -> [DiskData].

  -doc """
  Immediately fetches total space, available space and capacity for a path.
  Types: `DiskData :: {Id, TotalKiB, AvailableKiB, Capacity}, Id :: string(), TotalKiB :: integer(), AvailableKiB :: integer(), Capacity :: integer()`.
  """.
  -spec get_disk_info(Path :: string()) -> [DiskData].

  -doc """
  Changes the threshold, given as a float (0.0 =< Float =< 1.0), for disk space utilization.
  """.
  -spec set_almost_full_threshold(Float :: float()) -> ok.

  -doc """
  Changes the time interval for the periodic disk space check.
  """.
  -spec set_check_interval(time()) -> ok.
