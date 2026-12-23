-doc """
Erlang/OTP common_test module. Call its exports as `ct_cover:Function(Args)`.
""".
-module(ct_cover).

  -doc """
  Adds nodes to current cover test. Notice that this only works if cover support is active.
  Types: `Nodes :: node() | [node()], StartedNodes :: [node()], Reason :: cover_not_running | term()`.
  """.
  -spec add_nodes(Nodes) -> {ok, StartedNodes} | {error, Reason}.

  -doc """
  Accumulates cover results over multiple tests. See section Cross Cover Analysis in the User's Guide.
  Types: `Level :: overview | details, Tests :: [{Tag :: atom(), Dir :: file:name_all()}]`.
  """.
  -spec cross_cover_analyse(Level, Tests) -> ok.

  -doc """
  Removes nodes from the current cover test.
  Types: `Nodes :: node() | [node()], Reason :: cover_not_running | not_main_node | term()`.
  """.
  -spec remove_nodes(Nodes) -> ok | {error, Reason}.
