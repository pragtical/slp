defmodule Exception do
  @moduledoc """
  Functions for dealing with throw/catch/exit and exceptions.
  """

  @doc """
  Attaches information to throws/errors/exits for extra debugging. Available since Elixir 1.5.0.
  """
  @spec blame(:error, any, stacktrace) :: {t, stacktrace}

  @doc """
  Attaches information to throws/errors/exits for extra debugging. Available since Elixir 1.5.0.
  """
  @spec blame(non_error_kind, payload, stacktrace) :: {payload, stacktrace} when payload: var

  @doc """
  Normalizes and formats throws/errors/exits and stacktraces.
  """
  @spec format(kind, any, stacktrace) :: String.t()

  @doc """
  Normalizes and formats any throw/error/exit.
  """
  @spec format_banner(kind, any, stacktrace) :: String.t()

  @doc """
  Formats an exit. It returns a string.
  """
  @spec format_exit(any) :: String.t()

  @doc """
  Receives an anonymous function and arity and formats it as shown in stacktraces. The arity may also be a list of arguments.
  """
  @spec format_fa(fun, arity) :: String.t()

  @doc """
  Formats the given `file` and `line` as shown in stacktraces.
  """
  @spec format_file_line(String.t() | nil, non_neg_integer | nil, String.t()) :: String.t()

  @doc """
  Receives a module, fun and arity and formats it as shown in stacktraces. The arity may also be a list of arguments.
  """
  @spec format_mfa(module, atom, arity_or_args) :: String.t()

  @doc """
  Formats the stacktrace.
  """
  @spec format_stacktrace(stacktrace | nil) :: String.t()

  @doc """
  Receives a stacktrace entry and formats it into a string.
  """
  @spec format_stacktrace_entry(stacktrace_entry) :: String.t()

  @doc """
  Gets the message for an `exception`.
  """
  @spec message(t) :: String.t()

  @doc """
  Normalizes an exception, converting Erlang exceptions to Elixir exceptions.
  """
  @spec normalize(:error, any, stacktrace) :: t

  @doc """
  Normalizes an exception, converting Erlang exceptions to Elixir exceptions.
  """
  @spec normalize(non_error_kind, payload, stacktrace) :: payload when payload: var
end
