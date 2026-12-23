defmodule Code do
  @moduledoc """
  Utilities for managing code compilation, code evaluation, and code loading.
  """

  @doc """
  Appends a path to the Erlang VM code path list.
  """
  @spec append_path(Path.t(), cache: boolean()) :: boolean()

  @doc """
  Appends a list of `paths` to the Erlang VM code path list. Available since Elixir 1.15.0.
  """
  @spec append_paths([Path.t()], cache: boolean()) :: :ok

  @doc """
  Returns a list with all available compiler options.
  """
  @spec available_compiler_options() :: [atom]

  @doc """
  Compiles the given file. Available since Elixir 1.7.0.
  """
  @spec compile_file(binary, nil | binary) :: [{module, binary}]

  @doc """
  Compiles the quoted expression.
  """
  @spec compile_quoted(Macro.t(), binary) :: [{module, binary}]

  @doc """
  Compiles the given string.
  """
  @spec compile_string(List.Chars.t(), binary) :: [{module, binary}]

  @doc """
  Stores all given compilation options.
  """
  @spec compiler_options(Enumerable.t({atom, term})) :: %{optional(atom) => term}

  @doc """
  Deletes a path from the Erlang VM code path list.
  """
  @spec delete_path(Path.t()) :: boolean

  @doc """
  Deletes a list of paths from the Erlang VM code path list. Available since Elixir 1.15.0.
  """
  @spec delete_paths([Path.t()]) :: :ok

  @doc """
  Same as `ensure_all_loaded/1` but raises if any of the modules cannot be loaded. Available since Elixir 1.15.0.
  """
  @spec ensure_all_loaded!([module]) :: :ok

  @doc """
  Ensures the given modules are loaded. Available since Elixir 1.15.0.
  """
  @spec ensure_all_loaded([module]) :: :ok | {:error, [{module, reason}]}

  @doc """
  Ensures the given module is compiled and loaded. Available since Elixir 1.12.0.
  """
  @spec ensure_compiled!(module) :: module

  @doc """
  Same as `ensure_loaded/1` but raises if the module cannot be loaded. Available since Elixir 1.12.0.
  """
  @spec ensure_loaded!(module) :: module

  @doc """
  Ensures the given module is loaded.
  """
  @spec ensure_loaded?(module) :: boolean

  @doc """
  Returns an environment for evaluation. Available since Elixir 1.14.0.
  """
  @spec env_for_eval(Macro.Env.t() | [env_eval_opt]) :: Macro.Env.t()

  @doc """
  Evaluates the given file.
  """
  @spec eval_file(binary, nil | binary) :: {term, binding}

  @doc """
  Formats a file. Available since Elixir 1.6.0.
  """
  @spec format_file!(binary, [format_opt]) :: iodata

  @doc """
  Formats the given code `string`. Available since Elixir 1.6.0.
  """
  @spec format_string!(binary, [format_opt]) :: iodata

  @doc """
  Returns the value of a given compiler option. Available since Elixir 1.10.0.
  """
  @spec get_compiler_option(atom) :: term

  @doc """
  Returns `true` if the module is loaded. Available since Elixir 1.15.0.
  """
  @spec loaded?(module) :: boolean

  @doc """
  Prepends a path to the Erlang VM code path list.
  """
  @spec prepend_path(Path.t(), cache: boolean()) :: boolean()

  @doc """
  Prepends a list of `paths` to the Erlang VM code path list. Available since Elixir 1.15.0.
  """
  @spec prepend_paths([Path.t()], cache: boolean()) :: :ok

  @doc """
  Purge compiler modules. Available since Elixir 1.7.0.
  """
  @spec purge_compiler_modules() :: {:ok, non_neg_integer()}

  @doc """
  Stores a compilation option. Available since Elixir 1.10.0.
  """
  @spec put_compiler_option(atom, term) :: :ok

  @doc """
  Requires the given `file`.
  """
  @spec require_file(binary, nil | binary) :: [{module, binary}] | nil

  @doc """
  Lists all required files. Available since Elixir 1.7.0.
  """
  @spec required_files() :: [binary]

  @doc """
  Converts the given string to its quoted form.
  """
  @spec string_to_quoted!(List.Chars.t(), parser_opts) :: Macro.t()

  @doc """
  Converts the given string to its quoted form and a list of comments. Available since Elixir 1.13.0.
  """
  @spec string_to_quoted_with_comments!(List.Chars.t(), parser_opts) :: {Macro.t(), list(map())}

  @doc """
  Removes files from the required files list. Available since Elixir 1.7.0.
  """
  @spec unrequire_files([binary]) :: :ok
end
