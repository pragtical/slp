-doc """
Erlang/OTP common_test module. Call its exports as `ct_property_test:Function(Args)`.
""".
-module(ct_property_test).

  -doc """
  Returns a list of commands (function calls) generated in the Cmnd sequence, without Module, Arguments and other details.
  Types: `Cs :: command_list() | parallel_testcase(), Result :: [function_name()]`.
  """.
  -spec cmnd_names(Cs) -> Result.

  -doc """
  Initializes and extends Config for property based testing.
  Types: `Config :: proplists:proplist(), Reason :: string()`.
  """.
  -spec init_per_suite(Config) -> Config | {skip, Reason} | {fail, Reason}.

  -doc """
  Returns number of command calls in a test case.
  Types: `Cs :: command_list() | parallel_testcase(), Result :: [non_neg_integer()]`.
  """.
  -spec num_calls(Cs) -> Result.

  -doc """
  Equivalent to present_result(Module, Cmds, Triple, Config, []).
  Types: `Module :: module(), Cmds :: command_list() | parallel_testcase(), Triple :: {H, Sf, Result}, H :: history(), Sf :: dynamic_state(), Result :: statem_result(), Config :: proplists:proplist()`.
  """.
  -spec present_result(Module, Cmds, Triple, Config) -> boolean().

  -doc """
  Presents the result of stateful (statem) property testing using the aggregate function in PropEr, QuickCheck or other similar property testing tool.
  Types: `Module :: module(), Cmds :: command_list() | parallel_testcase(), Triple :: {H, Sf, Result}, H :: history(), Sf :: dynamic_state(), Result :: statem_result(), Config :: proplists:proplist(), Options0 :: proplists:proplist()`.
  """.
  -spec present_result(Module, Cmds, Triple, Config, Options0) -> boolean().

  -doc """
  Calls the selected tool's function for running the Property. It is usually and by historical reasons called quickcheck, and that is why that name is used in this module (ct_property_test).
  Types: `Property :: term(), Config :: proplists:proplist(), Reason :: term()`.
  """.
  -spec quickcheck(Property, Config) -> true | {fail, Reason}.

  -doc """
  Returns a list with information about sequential and parallel parts.
  Types: `Cs :: command_list() | parallel_testcase(), Result :: [atom()]`.
  """.
  -spec sequential_parallel(Cs) -> Result.
