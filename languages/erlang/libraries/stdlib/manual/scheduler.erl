-doc """
Erlang/OTP runtime_tools module. Call its exports as `scheduler:Function(Args)`.
""".
-module(scheduler).

  -doc """
  Returns a scheduler utilization sample for normal and dirty-cpu schedulers. Returns undefined if system flag scheduler_wall_time has not been enabled.
  """.
  -spec get_sample() -> sched_sample() | undefined.

  -doc """
  Return a scheduler utilization sample for all schedulers, including dirty-io schedulers. Returns undefined if system flag scheduler_wall_time has not been enabled.
  """.
  -spec get_sample_all() -> sched_sample() | undefined.

  -doc """
  Return a scheduler utilization sample for normal and dirty-cpu schedulers. Will call erlang:system_flag(scheduler_wall_time, true) first if not already already enabled.
  """.
  -spec sample() -> sched_sample().

  -doc """
  Return a scheduler utilization sample for all schedulers, including dirty-io schedulers. Will call erlang:system_flag(scheduler_wall_time, true) first if not already already enabled.
  """.
  -spec sample_all() -> sched_sample().

  -doc """
  Measure utilization for normal and dirty-cpu schedulers during Seconds seconds, and then return the result.
  Types: `Seconds :: pos_integer(); (Sample) -> sched_util_result() when Sample :: sched_sample()`.
  """.
  -spec utilization(Seconds) -> sched_util_result().

  -doc """
  Calculates scheduler utilizations for the time interval between the two samples obtained from calling get_sample/0 or get_sample_all/0.
  Types: `Sample1 :: sched_sample(), Sample2 :: sched_sample()`.
  """.
  -spec utilization(Sample1, Sample2) -> sched_util_result().
