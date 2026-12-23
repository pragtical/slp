-doc """
Erlang/OTP runtime_tools module. Call its exports as `instrument:Function(Args)`.
""".
-module(instrument).

  -doc """
  Equivalent to allocations(#{}).
  Types: `Result :: allocation_summary(), Reason :: not_enabled`.
  """.
  -spec allocations() -> {ok, Result} | {error, Reason}.

  -doc """
  Returns a summary of all tagged allocations in the system, optionally filtered by allocator type and scheduler id.
  Types: `Result :: allocation_summary(), Reason :: not_enabled, Options :: #{scheduler_ids => [non_neg_integer()], allocator_types => [atom()], histogram_start => pos_integer(), histogram_width => pos_integer(), flags => [per_process | per_port | per_mfa]}`.
  """.
  -spec allocations(Options) -> {ok, Result} | {error, Reason}.

  -doc """
  Equivalent to carriers(#{}).
  Types: `Result :: carrier_info_list(), Reason :: not_enabled`.
  """.
  -spec carriers() -> {ok, Result} | {error, Reason}.

  -doc """
  Returns a summary of all carriers in the system, optionally filtered by allocator type and scheduler id.
  Types: `Result :: carrier_info_list(), Reason :: not_enabled, Options :: #{scheduler_ids => [non_neg_integer()], allocator_types => [atom()], histogram_start => pos_integer(), histogram_width => pos_integer()}`.
  """.
  -spec carriers(Options) -> {ok, Result} | {error, Reason}.
