-doc """
Erlang/OTP snmp module. Call its exports as `snmp_standard_mib:Function(Args)`.
""".
-module(snmp_standard_mib).

  -doc """
  This function is called from the supervisor at system start-up.
  Types: `ConfDir :: string()`.
  """.
  -spec configure(ConfDir) -> snmp:void().

  -doc """
  Equivalent to inc/2.
  Types: `Name :: atom()`.
  """.
  -spec inc(Name) -> snmp:void().

  -doc """
  Increments a variable in the MIB with N, or one if N is not specified.
  Types: `Name :: atom(), N :: integer()`.
  """.
  -spec inc(Name, N) -> snmp:void().

  -doc """
  Inserts all data in the configuration files into the database and destroys all old data, including the rows with StorageType nonVolatile. The rows created from the configuration file will have StorageType nonVolatile.
  Types: `ConfDir :: string()`.
  """.
  -spec reconfigure(ConfDir) -> snmp:void().

  -doc """
  Resets all snmp counters to 0.
  """.
  -spec reset() -> snmp:void().

  -doc """
  Gets the system up time in hundredth of a second.
  Types: `Time :: integer()`.
  """.
  -spec sys_up_time() -> Time.
