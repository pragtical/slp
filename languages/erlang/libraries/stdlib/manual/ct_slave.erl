-doc """
Erlang/OTP common_test module. Call its exports as `ct_slave:Function(Args)`.
""".
-module(ct_slave).

  -doc """
  Starts an Erlang node with name Node on the local host.
  Types: `Node :: node(), Reason :: atom()`.
  """.
  -spec start(Node) -> ok | {error, Reason, Node}.

  -doc """
  Starts an Erlang node with default options on a specified host, or on the local host with specified options. That is, the call is interpreted as start(Host, Node) when the second argument is atom-valued and start(Node, Opts) when it is list-valued.
  Types: `HostOrNode :: atom() | node(), NodeOrOpts :: node() | start_options(), Reason :: atom(), Node :: node()`.
  """.
  -spec start(HostOrNode, NodeOrOpts) -> ok | {error, Reason, Node}.

  -doc """
  Starts an Erlang node with name Node on host Host as specified by the combination of options in Opts.
  Types: `Host :: atom(), Node :: node(), Opts :: start_options(), Reason :: atom()`.
  """.
  -spec start(Host, Node, Opts) -> ok | {error, Reason, Node}.

  -doc """
  Stops the running Erlang node with name Node on the local host.
  Types: `Node :: node(), Reason :: atom()`.
  """.
  -spec stop(Node) -> {ok, Node} | {error, Reason, Node}.

  -doc """
  Stops the running Erlang node with name Node on host Host.
  Types: `HostOrNode :: atom() | Node, Node :: node(), NodeOrOpts :: Node | stop_options(), Reason :: atom()`.
  """.
  -spec stop(HostOrNode, NodeOrOpts) -> {ok, Node} | {error, Reason, Node}.
