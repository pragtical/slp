defmodule Application do
  @moduledoc """
  A module for working with applications and defining application callbacks.
  """

  @doc """
  Gets the directory for `app`.
  """
  @spec app_dir(app) :: String.t()

  @doc """
  Returns the given path inside `app_dir/1`.
  """
  @spec app_dir(app, String.t() | [String.t()]) :: String.t()

  @doc """
  Reads the application environment at compilation time from a macro or raises. Available since Elixir 1.14.0.
  """
  @spec compile_env!(Macro.Env.t(), app, key | list) :: value

  @doc """
  Reads the application environment at compilation time or raises. Available since Elixir 1.10.0.
  """
  @spec compile_env!(app, key | list) :: value

  @doc """
  Reads the application environment at compilation time from a macro. Available since Elixir 1.14.0.
  """
  @spec compile_env(Macro.Env.t(), app, key | list, value) :: value

  @doc """
  Reads the application environment at compilation time. Available since Elixir 1.10.0.
  """
  @spec compile_env(app, key | list, value) :: value

  @doc """
  Deletes the `key` from the given `app` environment.
  """
  @spec delete_env(app, key, timeout: timeout, persistent: boolean) :: :ok

  @doc """
  Ensures the given `app` is loaded. Available since Elixir 1.10.0.
  """
  @spec ensure_loaded(app) :: :ok | {:error, term}

  @doc """
  Ensures the given `app` is started with `t:restart_type/0`.
  """
  @spec ensure_started(app, restart_type()) :: :ok | {:error, term}

  @doc """
  Returns the value for `key` in `app`'s environment.
  """
  @spec fetch_env!(app, key) :: value

  @doc """
  Returns the value for `key` in `app`'s environment in a tuple.
  """
  @spec fetch_env(app, key) :: {:ok, value} | :error

  @doc """
  Formats the error reason returned by `start/2`, `ensure_started/2`, `stop/1`, `load/1` and `unload/1`, and returns a string.
  """
  @spec format_error(any) :: String.t()

  @doc """
  Returns all key-value pairs for `app`.
  """
  @spec get_all_env(app) :: [{key, value}]

  @doc """
  Gets the application for the given module.
  """
  @spec get_application(module) :: app | nil

  @doc """
  Returns the value for `key` in `app`'s environment.
  """
  @spec get_env(app, key, value) :: value

  @doc """
  Loads the given `app`.
  """
  @spec load(app) :: :ok | {:error, term}

  @doc """
  Puts the environment for multiple applications at the same time. Available since Elixir 1.9.0.
  """
  @spec put_all_env([{app, [{key, value}]}], timeout: timeout, persistent: boolean) :: :ok

  @doc """
  Puts the `value` in `key` for the given `app`.
  """
  @spec put_env(app, key, value, timeout: timeout, persistent: boolean) :: :ok

  @doc """
  Returns the spec for `app`.
  """
  @spec spec(app) :: [{application_key, value}] | nil

  @doc """
  Returns the value for `key` in `app`'s specification.
  """
  @spec spec(app, application_key) :: value | nil

  @doc """
  Starts the given `app` with `t:restart_type/0`.
  """
  @spec start(app, restart_type()) :: :ok | {:error, term}

  @doc """
  Returns a list with information about the applications which are currently running.
  """
  @spec started_applications(timeout) :: [{app, description :: charlist(), vsn :: charlist()}]

  @doc """
  Stops the given `app`.
  """
  @spec stop(app) :: :ok | {:error, term}

  @doc """
  Unloads the given `app`.
  """
  @spec unload(app) :: :ok | {:error, term}
end
