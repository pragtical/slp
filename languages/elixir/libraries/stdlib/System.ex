defmodule System do
  @moduledoc """
  An exception raised when a system environment variable is not set.
  """

  @doc """
  Lists command line arguments.
  """
  @spec argv() :: [String.t()]

  @doc """
  Modifies command line arguments.
  """
  @spec argv([String.t()]) :: :ok

  @doc """
  Registers a program exit handler function.
  """
  @spec at_exit((non_neg_integer -> any)) :: :ok

  @doc """
  Elixir build information.
  """
  @spec build_info() :: %{

  @doc """
  Executes the given `command` with `args`.
  """
  @spec cmd(binary, [binary], cmd_opts) :: {Collectable.t(), exit_status :: non_neg_integer}

  @doc """
  Returns the endianness the system was compiled with.
  """
  @spec compiled_endianness() :: :little | :big

  @doc """
  Converts `time` from time unit `from_unit` to time unit `to_unit`.
  """
  @spec convert_time_unit(integer, time_unit | :native, time_unit | :native) :: integer

  @doc """
  Current working directory, exception on error.
  """
  @spec cwd!() :: String.t()

  @doc """
  Current working directory.
  """
  @spec cwd() :: String.t() | nil

  @doc """
  Deletes an environment variable.
  """
  @spec delete_env(String.t()) :: :ok

  @doc """
  Returns the endianness.
  """
  @spec endianness() :: :little | :big

  @doc """
  Returns the value of the given environment variable or raises if not found. Available since Elixir 1.9.0.
  """
  @spec fetch_env!(String.t()) :: String.t()

  @doc """
  Returns the value of the given environment variable or `:error` if not found. Available since Elixir 1.9.0.
  """
  @spec fetch_env(String.t()) :: {:ok, String.t()} | :error

  @doc """
  Locates an executable on the system.
  """
  @spec find_executable(binary) :: binary | nil

  @doc """
  Returns all system environment variables.
  """
  @spec get_env() :: %{optional(String.t()) => String.t()}

  @doc """
  Returns the value of the given environment variable. Available since Elixir 1.9.0.
  """
  @spec get_env(String.t(), String.t()) :: String.t()

  @doc """
  Returns the value of the given environment variable. Available since Elixir 1.9.0.
  """
  @spec get_env(String.t(), nil) :: String.t() | nil

  @doc """
  Erlang VM process identifier.
  """
  @spec get_pid() :: binary

  @doc """
  Immediately halts the Erlang runtime system.
  """
  @spec halt() :: no_return

  @doc """
  Immediately halts the Erlang runtime system.
  """
  @spec halt(non_neg_integer | binary | :abort) :: no_return

  @doc """
  Returns the current monotonic time in the `:native` time unit.
  """
  @spec monotonic_time() :: integer

  @doc """
  Returns the current monotonic time in the given time unit.
  """
  @spec monotonic_time(time_unit | :native) :: integer

  @doc """
  Checks if the system will halt or not at the end of ARGV processing. Available since Elixir 1.9.0.
  """
  @spec no_halt() :: boolean

  @doc """
  Marks if the system should halt or not at the end of ARGV processing. Available since Elixir 1.9.0.
  """
  @spec no_halt(boolean) :: :ok

  @doc """
  Returns the current operating system (OS) time.
  """
  @spec os_time() :: integer

  @doc """
  Returns the current operating system (OS) time in the given time `unit`.
  """
  @spec os_time(time_unit | :native) :: integer

  @doc """
  Sets multiple environment variables.
  """
  @spec put_env(Enumerable.t()) :: :ok

  @doc """
  Sets an environment variable value.
  """
  @spec put_env(binary, binary) :: :ok

  @doc """
  Executes the given `command` in the OS shell. Available since Elixir 1.12.0.
  """
  @spec shell(binary, shell_opts) :: {Collectable.t(), exit_status :: non_neg_integer}

  @doc """
  Asynchronously and carefully stops the Erlang runtime system. Available since Elixir 1.5.0.
  """
  @spec stop(non_neg_integer | binary) :: :ok

  @doc """
  Returns the current system time in the `:native` time unit.
  """
  @spec system_time() :: integer

  @doc """
  Returns the current system time in the given time unit.
  """
  @spec system_time(time_unit | :native) :: integer

  @doc """
  Returns the current time offset between the Erlang VM monotonic time and the Erlang VM system time.
  """
  @spec time_offset() :: integer

  @doc """
  Returns the current time offset between the Erlang VM monotonic time and the Erlang VM system time.
  """
  @spec time_offset(time_unit | :native) :: integer

  @doc """
  Writable temporary directory, exception on error.
  """
  @spec tmp_dir!() :: String.t()

  @doc """
  Writable temporary directory.
  """
  @spec tmp_dir() :: String.t() | nil

  @doc """
  Traps the given `signal` to execute the `fun`. Available since Elixir 1.12.0.
  """
  @spec trap_signal(signal, (-> :ok)) :: {:ok, reference()} | {:error, :not_sup}

  @doc """
  Generates and returns an integer that is unique in the current runtime instance.
  """
  @spec unique_integer([:positive | :monotonic]) :: integer

  @doc """
  Removes a previously registered `signal` with `id`. Available since Elixir 1.12.0.
  """
  @spec untrap_signal(signal, id) :: :ok | {:error, :not_found} when id: term

  @doc """
  User home directory, exception on error.
  """
  @spec user_home!() :: String.t()

  @doc """
  User home directory.
  """
  @spec user_home() :: String.t() | nil

  @doc """
  Elixir version information.
  """
  @spec version() :: String.t()
end
