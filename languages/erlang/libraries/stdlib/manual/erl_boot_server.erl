-doc """
Erlang/OTP kernel module. Call its exports as `erl_boot_server:Function(Args)`.
""".
-module(erl_boot_server).

  -doc """
  Adds a Slave node to the list of allowed slave hosts.
  Types: `Slave :: Host, Host :: inet:ip_address() | inet:hostname(), Reason :: {badarg, Slave}`.
  """.
  -spec add_slave(Slave) -> ok | {error, Reason}.

  -doc """
  Deletes a Slave node from the list of allowed slave hosts.
  Types: `Slave :: Host, Host :: inet:ip_address() | inet:hostname(), Reason :: {badarg, Slave}`.
  """.
  -spec delete_slave(Slave) -> ok | {error, Reason}.

  -doc """
  The same as start(Slaves, #{}).
  Types: `Slaves :: [Host], Host :: inet:ip_address() | inet:hostname(), Pid :: pid(), Reason :: any()`.
  """.
  -spec start(Slaves) -> {ok, Pid} | {error, Reason}.

  -doc """
  Starts the boot server. Slaves is a list of IP addresses for hosts, which are allowed to use this server as a boot server. Options is a map with configuration options.
  Types: `Slaves :: [Host], Host :: inet:ip_address() | inet:hostname(), Options :: #{listen_port => inet:port_number()}, Pid :: pid(), Reason :: any()`.
  """.
  -spec start(Slaves, Options) -> {ok, Pid} | {error, Reason}.

  -doc """
  The same as start_link(Slaves, #{}).
  Types: `Slaves :: [Host], Host :: inet:ip_address() | inet:hostname(), Pid :: pid(), Reason :: any()`.
  """.
  -spec start_link(Slaves) -> {ok, Pid} | {error, Reason}.

  -doc """
  The same as start(Slaves, Options), but it also links to the caller.
  Types: `Slaves :: [Host], Host :: inet:ip_address() | inet:hostname(), Options :: #{listen_port => inet:port_number()}, Pid :: pid(), Reason :: any()`.
  """.
  -spec start_link(Slaves, Options) -> {ok, Pid} | {error, Reason}.

  -doc """
  Returns the current list of allowed slave hosts.
  Types: `Slaves :: [Slave], Slave :: {Netmask :: inet:ip_address(), Address :: inet:ip_address()}`.
  """.
  -spec which_slaves() -> Slaves.
