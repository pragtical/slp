defmodule Macro do
  @moduledoc """
  Functions for manipulating AST and implementing macros.
  """

  @doc """
  Converts the given string to CamelCase format.
  """
  @spec camelize(String.t()) :: String.t()

  @doc """
  Classifies an `atom` based on its possible AST placement. Available since Elixir 1.14.0.
  """
  @spec classify_atom(atom) :: :alias | :identifier | :quoted | :unquoted

  @doc """
  Applies a `mod`, `function`, and `args` at compile-time in `caller`. Available since Elixir 1.16.0.
  """
  @spec compile_apply(module(), atom(), [term()], Macro.Env.t()) :: term()

  @doc """
  Default backend for `Kernel.dbg/2`. Available since Elixir 1.14.0.
  """
  @spec dbg(t, t, Macro.Env.t()) :: t

  @doc """
  Decomposes a local or remote call into its remote part (when provided), function name and argument list.
  """
  @spec decompose_call(t()) :: {atom, [t()]} | {t(), atom, [t()]} | :error

  @doc """
  Recursively escapes a value so it can be inserted into a syntax tree.
  """
  @spec escape(term, escape_opts) :: t()

  @doc """
  Receives an AST node and expands it until it can no longer be expanded.
  """
  @spec expand(input(), Macro.Env.t()) :: output()

  @doc """
  Expands all literals in `ast` with the given `env`. Available since Elixir 1.14.1.
  """
  @spec expand_literals(input(), Macro.Env.t()) :: output()

  @doc """
  Expands all literals in `ast` with the given `acc` and `fun`. Available since Elixir 1.14.1.
  """
  @spec expand_literals(t(), acc, (t(), acc -> {t(), acc})) :: {t(), acc} when acc: term()

  @doc """
  Receives an AST node and expands it once.
  """
  @spec expand_once(input(), Macro.Env.t()) :: output()

  @doc """
  Generates AST nodes for a given number of required argument variables using `Macro.var/2`. Available since Elixir 1.5.0.
  """
  @spec generate_arguments(0, context :: atom) :: []

  @doc """
  Generates AST nodes for a given number of required argument variables using `Macro.var/2`. Available since Elixir 1.5.0.
  """
  @spec generate_arguments(pos_integer, context) :: [{atom, [], context}, ...] when context: atom

  @doc """
  Generates AST nodes for a given number of required argument variables using `Macro.unique_var/2`. Available since Elixir 1.11.3.
  """
  @spec generate_unique_arguments(0, context :: atom) :: []

  @doc """
  Inspects `atom` according to different source formats. Available since Elixir 1.14.0.
  """
  @spec inspect_atom(:literal | :key | :remote_call, atom, inspect_atom_opts) :: binary

  @doc """
  Returns `true` if the given name and arity is an operator. Available since Elixir 1.7.0.
  """
  @spec operator?(name :: atom(), arity()) :: boolean()

  @doc """
  Returns the path to the node in `ast` for which `fun` returns a truthy value. Available since Elixir 1.14.0.
  """
  @spec path(t, (t -> as_boolean(term))) :: [t] | nil

  @doc """
  Pipes `expr` into the `call_args` at the given `position`.
  """
  @spec pipe(t(), t(), integer) :: t()

  @doc """
  This function behaves like `prewalk/2`, but performs a depth-first, post-order traversal of quoted expressions.
  """
  @spec postwalk(t, (t -> t)) :: t

  @doc """
  This function behaves like `prewalk/3`, but performs a depth-first, post-order traversal of quoted expressions using an accumulator.
  """
  @spec postwalk(t, any, (t, any -> {t, any})) :: {t, any}

  @doc """
  Returns an enumerable that traverses the `ast` in depth-first, post-order traversal. Available since Elixir 1.13.0.
  """
  @spec postwalker(t()) :: Enumerable.t()

  @doc """
  Performs a depth-first, pre-order traversal of quoted expressions.
  """
  @spec prewalk(t, (t -> t)) :: t

  @doc """
  Performs a depth-first, pre-order traversal of quoted expressions using an accumulator.
  """
  @spec prewalk(t, any, (t, any -> {t, any})) :: {t, any}

  @doc """
  Returns an enumerable that traverses the `ast` in depth-first, pre-order traversal. Available since Elixir 1.13.0.
  """
  @spec prewalker(t()) :: Enumerable.t()

  @doc """
  Returns `true` if the given quoted expression represents a quoted literal. Available since Elixir 1.7.0.
  """
  @spec quoted_literal?(t, (t -> boolean)) :: boolean

  @doc """
  Returns `true` if the given name and arity is a special form. Available since Elixir 1.7.0.
  """
  @spec special_form?(name :: atom(), arity()) :: boolean()

  @doc """
  Converts the given expression AST to a string.
  """
  @spec to_string(t()) :: String.t()

  @doc """
  Converts the given expression AST to a string.
  """
  @spec to_string(t(), (t(), String.t() -> String.t())) :: String.t()

  @doc """
  Performs a depth-first traversal of quoted expressions using an accumulator.
  """
  @spec traverse(t, any, (t, any -> {t, any}), (t, any -> {t, any})) :: {t, any}

  @doc """
  Converts the given argument to a string with the underscore-slash format.
  """
  @spec underscore(atom() | String.t()) :: String.t()

  @doc """
  Unescapes characters in a string.
  """
  @spec unescape_string(String.t()) :: String.t()

  @doc """
  Generates an AST node representing a unique variable given by the atoms `var` and `context`. Available since Elixir 1.11.3.
  """
  @spec unique_var(var, context) :: {var, metadata(), context}

  @doc """
  Breaks a pipeline expression into a list.
  """
  @spec unpipe(t()) :: [{t(), non_neg_integer}]

  @doc """
  Applies the given function to the node metadata if it contains one.
  """
  @spec update_meta(t, (keyword -> keyword)) :: t

  @doc """
  Validates the given expressions are valid quoted expressions.
  """
  @spec validate(term) :: :ok | {:error, term}

  @doc """
  Generates an AST node representing the variable given by the atoms `var` and `context`.
  """
  @spec var(var, context) :: {var, [], context} when var: atom, context: atom
end
