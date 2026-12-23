defmodule Process do
  @moduledoc """
  Conveniences for working with processes and the process dictionary.
  """

  @doc """
  Creates a process alias. Available since Elixir 1.15.0.
  """
  @spec alias() :: alias

  @doc """
  Creates a process alias. Available since Elixir 1.15.0.
  """
  @spec alias([alias_opt]) :: alias

  @doc """
  Tells whether the given process is alive on the local node.
  """
  @spec alive?(pid) :: boolean

  @doc """
  Cancels a timer returned by `send_after/3`.
  """
  @spec cancel_timer(reference, options) :: non_neg_integer | false | :ok

  @doc """
  Deletes the given `key` from the process dictionary.
  """
  @spec delete(term) :: term | nil

  @doc """
  Demonitors the monitor identified by the given `reference`.
  """
  @spec demonitor(reference, options :: [:flush | :info]) :: boolean

  @doc """
  Sends an exit signal with the given `reason` to `pid`.
  """
  @spec exit(pid, term) :: true

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:async_dist, boolean) :: boolean

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:error_handler, module) :: module

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:fullsweep_after, non_neg_integer) :: non_neg_integer

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:max_heap_size, heap_size) :: heap_size

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:message_queue_data, :off_heap | :on_heap) :: :off_heap | :on_heap

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:min_bin_vheap_size, non_neg_integer) :: non_neg_integer

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:min_heap_size, non_neg_integer) :: non_neg_integer

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:monitor_nodes, term) :: term

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:priority, priority_level) :: priority_level

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:save_calls, 0..10_000) :: 0..10_000

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:sensitive, boolean) :: boolean

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag(:trap_exit, boolean) :: boolean

  @doc """
  Sets the given `flag` to `value` for the given process `pid`.
  """
  @spec flag(pid, :save_calls, 0..10_000) :: 0..10_000

  @doc """
  Sets the given `flag` to `value` for the calling process.
  """
  @spec flag({:monitor_nodes, term}, term) :: term

  @doc """
  Returns all key-value pairs in the process dictionary.
  """
  @spec get() :: [{term, term}]

  @doc """
  Returns the value for the given `key` in the process dictionary, or `default` if `key` is not set.
  """
  @spec get(term, default :: term) :: term

  @doc """
  Returns all keys in the process dictionary.
  """
  @spec get_keys() :: [term]

  @doc """
  Returns all keys in the process dictionary that have the given `value`.
  """
  @spec get_keys(term) :: [term]

  @doc """
  Returns the label set for the process `pid` as set with `set_label/1` or `:proc_lib.set_label/1`. Available since Elixir 1.20.0.
  """
  @spec get_label(pid()) :: term()

  @doc """
  Returns the PID of the group leader for the calling process.
  """
  @spec group_leader() :: pid

  @doc """
  Sets the group leader of the given `pid` to `leader`.
  """
  @spec group_leader(pid, leader :: pid) :: true

  @doc """
  Puts the calling process into a "hibernation" state.
  """
  @spec hibernate(module, atom, list) :: no_return

  @doc """
  Returns information about the process identified by `pid`, or returns `nil` if the process is not alive.
  """
  @spec info(pid) :: keyword | nil

  @doc """
  Returns information about the process identified by `pid`, or returns `nil` if the process is not alive.
  """
  @spec info(pid, [process_info_item]) :: [process_info_result_item] | nil

  @doc """
  Returns information about the process identified by `pid`, or returns `nil` if the process is not alive.
  """
  @spec info(pid, process_info_item) :: process_info_result_item | nil

  @doc """
  Creates a link between the calling process and the given item (process or port).
  """
  @spec link(pid | port) :: true

  @doc """
  Returns a list of PIDs corresponding to all the processes currently existing on the local node.
  """
  @spec list() :: [pid]

  @doc """
  Starts monitoring the given `item` from the calling process.
  """
  @spec monitor(pid | {name, node} | name) :: reference when name: atom

  @doc """
  Starts monitoring the given `item` from the calling process. Available since Elixir 1.15.0.
  """
  @spec monitor(pid | {name, node} | name, [:erlang.monitor_option()]) :: reference

  @doc """
  Stores the given `key`-`value` pair in the process dictionary.
  """
  @spec put(term, term) :: term | nil

  @doc """
  Reads a timer created by `send_after/3`.
  """
  @spec read_timer(reference) :: non_neg_integer | false

  @doc """
  Registers the given `pid_or_port` under the given `name` on the local node.
  """
  @spec register(pid | port, atom) :: true

  @doc """
  Returns a list of names which have been registered using `register/2`.
  """
  @spec registered() :: [atom]

  @doc """
  Sends a message to the given `dest`.
  """
  @spec send(dest, msg, [option]) :: :ok | :noconnect | :nosuspend

  @doc """
  Sends `msg` to `dest` after `time` milliseconds.
  """
  @spec send_after(pid | atom, term, integer, [option]) :: reference

  @doc """
  Adds a descriptive term to the current process. Available since Elixir 1.17.0.
  """
  @spec set_label(term()) :: :ok

  @doc """
  Sleeps the current process for the given `timeout`.
  """
  @spec sleep(timeout) :: :ok

  @doc """
  Spawns the given function according to the given options.
  """
  @spec spawn((-> any), spawn_opts) :: pid | {pid, reference}

  @doc """
  Spawns the given function `fun` from module `mod`, passing the given `args` according to the given options.
  """
  @spec spawn(module, atom, list, spawn_opts) :: pid | {pid, reference}

  @doc """
  Explicitly deactivates a process alias. Available since Elixir 1.15.0.
  """
  @spec unalias(alias) :: boolean

  @doc """
  Removes the link between the calling process and the given item (process or port).
  """
  @spec unlink(pid | port) :: true

  @doc """
  Removes the registered `name`, associated with a PID or a port identifier.
  """
  @spec unregister(atom) :: true

  @doc """
  Returns the PID or port identifier registered under `name` or `nil` if the name is not registered.
  """
  @spec whereis(atom) :: pid | port | nil
end
