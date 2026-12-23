defmodule Registry do
  @moduledoc """
  A local, decentralized and scalable key-value process storage.
  """

  @doc """
  Returns a specification to start a registry under a supervisor. Available since Elixir 1.5.0.
  """
  @spec child_spec([start_option]) :: Supervisor.child_spec()

  @doc """
  Returns the number of registered keys in a registry. It runs in constant time. Available since Elixir 1.7.0.
  """
  @spec count(registry) :: non_neg_integer()

  @doc """
  Returns the number of `{pid, value}` pairs under the given `key` in `registry` that match `pattern`. Available since Elixir 1.7.0.
  """
  @spec count_match(registry, key, match_pattern, guards) :: non_neg_integer()

  @doc """
  Works like `select/2`, but only returns the number of matching records. Available since Elixir 1.14.0.
  """
  @spec count_select(registry, spec) :: non_neg_integer()

  @doc """
  Deletes registry metadata for the given `key` in `registry`. Available since Elixir 1.11.0.
  """
  @spec delete_meta(registry, meta_key) :: :ok

  @doc """
  Invokes the callback with all entries under `key` in each partition for the given `registry`. Available since Elixir 1.4.0.
  """
  @spec dispatch(registry, key, dispatcher, dispatch_opts) :: :ok

  @doc """
  Returns the known keys for the given `pid` in `registry` in no particular order. Available since Elixir 1.4.0.
  """
  @spec keys(registry, pid) :: [key]

  @doc """
  Out-of-band locking of the given `lock_key` for the duration of `function`. Available since Elixir 1.18.0.
  """
  @spec lock(registry, term, (-> result)) :: result when result: var

  @doc """
  Finds the `{pid, value}` pair for the given `key` in `registry` in no particular order. Available since Elixir 1.4.0.
  """
  @spec lookup(registry, key) :: [{pid, value}]

  @doc """
  Returns `{pid, value}` pairs under the given `key` in `registry` that match `pattern`. Available since Elixir 1.4.0.
  """
  @spec match(registry, key, match_pattern, guards) :: [{pid, term}]

  @doc """
  Reads registry metadata given on `start_link/1`. Available since Elixir 1.4.0.
  """
  @spec meta(registry, meta_key) :: {:ok, meta_value} | :error

  @doc """
  Stores registry metadata. Available since Elixir 1.4.0.
  """
  @spec put_meta(registry, meta_key, meta_value) :: :ok

  @doc """
  Registers the current process under the given `key` in `registry`. Available since Elixir 1.4.0.
  """
  @spec register(registry, key, value) :: {:ok, pid} | {:error, {:already_registered, pid}}

  @doc """
  Selects key, pid, and values registered using full match specs. Available since Elixir 1.9.0.
  """
  @spec select(registry, spec) :: [term]

  @doc """
  Starts the registry as a supervisor process. Available since Elixir 1.5.0.
  """
  @spec start_link([start_option]) :: {:ok, pid} | {:error, term}

  @doc """
  Unregisters all entries for the given `key` associated to the current process in `registry`. Available since Elixir 1.4.0.
  """
  @spec unregister(registry, key) :: :ok

  @doc """
  Unregisters entries for keys matching a pattern associated to the current process in `registry`. Available since Elixir 1.5.0.
  """
  @spec unregister_match(registry, key, match_pattern, guards) :: :ok

  @doc """
  Reads the values for the given `key` for `pid` in `registry`. Available since Elixir 1.12.0.
  """
  @spec values(registry, key, pid) :: [value]
end
