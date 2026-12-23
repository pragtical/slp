-doc """
Erlang/OTP os_mon module. Call its exports as `cpu_sup:Function(Args)`.
""".
-module(cpu_sup).

  -doc """
  Returns the average system load in the last minute, as described above. 0 represents no load, 256 represents the load reported as 1.00 by rup.
  """.
  -spec avg1() -> SystemLoad :: integer() | {error, any()}.

  -doc """
  Returns the average system load in the last 15 minutes, as described above. 0 represents no load, 256 represents the load reported as 1.00 by rup.
  """.
  -spec avg15() -> SystemLoad :: integer() | {error, any()}.

  -doc """
  Returns the average system load in the last five minutes, as described above. 0 represents no load, 256 represents the load reported as 1.00 by rup.
  """.
  -spec avg5() -> SystemLoad :: integer() | {error, any()}.

  -doc """
  Returns the number of UNIX processes running on this machine. This is a crude way of measuring the system load, but it may be of interest in some cases.
  """.
  -spec nprocs() -> UnixProcesses :: integer() | {error, any()}.

  -doc """
  Returns CPU utilization since the last call to util/0 or util/1 by the calling process.
  """.
  -spec util() -> CpuUtil :: number() | {error, any()}.

  -doc """
  Returns CPU utilization since the last call to util/0 or util/1 by the calling process, in more detail than util/0.
  """.
  -spec util([detailed | per_cpu]) -> util_desc() | [util_desc()] | {error, any()}.
