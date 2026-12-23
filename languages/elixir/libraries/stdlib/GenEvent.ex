defmodule GenEvent do
  @moduledoc """
  An event manager with event handlers behaviour.
  """
  @doc """
  Wait for the manager to acknowledge receipt of an event before returning. This API is deprecated.
  """
  @spec ack_notify(manager, term) :: :ok
  @doc """
  Register an event handler and pass the initial arguments to its initialization callback. This API is deprecated.
  """
  @spec add_handler(manager, handler, term) :: :ok | {:error, term}
  @doc """
  Install a handler monitored by the calling process. The handler is removed if that process exits. This API is deprecated.
  """
  @spec add_mon_handler(manager, handler, term) :: :ok | {:error, term}
  @doc """
  Send a synchronous request to one handler and await its reply up to the timeout. This API is deprecated.
  """
  @spec call(manager, handler, term, timeout) :: term | {:error, term}
  @doc """
  Send an event asynchronously to all registered handlers. This API is deprecated.
  """
  @spec notify(manager, term) :: :ok
  @doc """
  Remove a handler and pass the supplied arguments to its termination callback. This API is deprecated.
  """
  @spec remove_handler(manager, handler, term) :: term | {:error, term}
  @doc """
  Start an event manager without linking it to the caller. This API is deprecated.
  """
  @spec start(options) :: on_start
  @doc """
  Start an event manager linked to the current process. This API is deprecated.
  """
  @spec start_link(options) :: on_start
  @doc """
  Ask the manager to terminate, using the specified exit reason and timeout. This API is deprecated.
  """
  @spec stop(manager, reason :: term, timeout) :: :ok
  @doc """
  Build a lazy stream that registers for manager events when enumerated. This API is deprecated.
  """
  @spec stream(manager, keyword) :: GenEvent.Stream.t()
  @doc """
  Terminate the old handler and initialize its replacement using the returned state. This API is deprecated.
  """
  @spec swap_handler(manager, handler, term, handler, term) :: :ok | {:error, term}
  @doc """
  Replace the handler and arrange monitoring for the new registration. This API is deprecated.
  """
  @spec swap_mon_handler(manager, handler, term, handler, term) :: :ok | {:error, term}
  @doc """
  Wait for all handlers to process the event before returning. This API is deprecated.
  """
  @spec sync_notify(manager, term) :: :ok
  @doc """
  List identifiers of the handlers currently installed in the manager. This API is deprecated.
  """
  @spec which_handlers(manager) :: [handler]
end
