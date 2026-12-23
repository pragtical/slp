defmodule Macro.Env do
  @moduledoc """
  A struct that holds compile time environment information.
  """

  @doc """
  Checks if a variable belongs to the environment. Available since Elixir 1.7.0.
  """
  @spec has_var?(t, variable) :: boolean()

  @doc """
  Returns whether the compilation environment is currently inside a guard.
  """
  @spec in_guard?(t) :: boolean

  @doc """
  Returns whether the compilation environment is currently inside a match clause.
  """
  @spec in_match?(t) :: boolean

  @doc """
  Returns a keyword list containing the file and line information as keys.
  """
  @spec location(t) :: [file: file, line: line]

  @doc """
  Returns the names of any aliases for the given module or atom. Available since Elixir 1.15.0.
  """
  @spec lookup_alias_as(t, atom) :: [atom]

  @doc """
  Returns the modules from which the given `{name, arity}` was imported. Available since Elixir 1.13.0.
  """
  @spec lookup_import(t, name_arity) :: [{:function | :macro, module}]

  @doc """
  Prepend a tracer to the list of tracers in the environment. Available since Elixir 1.13.0.
  """
  @spec prepend_tracer(t, module) :: t

  @doc """
  Prunes compile information from the environment. Available since Elixir 1.14.0.
  """
  @spec prune_compile_info(t) :: t

  @doc """
  Returns `true` if the given module has been required. Available since Elixir 1.13.0.
  """
  @spec required?(t, module) :: boolean

  @doc """
  Returns the environment stacktrace.
  """
  @spec stacktrace(t) :: [{module, atom, arity, keyword}]

  @doc """
  Returns an environment in the guard context. Available since Elixir 1.17.0.
  """
  @spec to_guard(t) :: t

  @doc """
  Returns an environment in the match context.
  """
  @spec to_match(t) :: t

  @doc """
  Returns a list of variables in the current environment. Available since Elixir 1.7.0.
  """
  @spec vars(t) :: [variable]
end
