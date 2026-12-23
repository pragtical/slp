defmodule Module do
  @moduledoc """
  A very useful module.
  """

  @doc """
  Returns all module attributes names defined in `module`. Available since Elixir 1.13.0.
  """
  @spec attributes_in(module) :: [atom]
  @doc """
  Query the callback names and arities declared by a behaviour. Select `:callbacks` for this form.
  """
  @spec behaviour_info(:callbacks) :: [function_info]
  @doc """
  Query the callback names and arities declared by a behaviour. Select `:optional_callbacks` for this form.
  """
  @spec behaviour_info(:optional_callbacks) :: [function_info]

  @doc """
  Concatenates a list of aliases and returns a new alias.
  """
  @spec concat([binary | atom]) :: atom

  @doc """
  Concatenates two aliases and returns a new alias.
  """
  @spec concat(binary | atom, binary | atom) :: atom

  @doc """
  Creates a module with the given name and defined by the given quoted expressions.
  """
  @spec create(module, Macro.t(), Macro.Env.t() | create_opts) :: {:module, module, binary, term}

  @doc """
  Checks if the module defines the given function or macro.
  """
  @spec defines?(module, definition) :: boolean

  @doc """
  Checks if the module defines a function or macro of the given kind.
  """
  @spec defines?(module, definition, def_kind) :: boolean

  @doc """
  Checks if the current module defines the given type (private, opaque or not). Available since Elixir 1.7.0.
  """
  @spec defines_type?(module, definition) :: boolean

  @doc """
  Returns all functions and macros defined in `module`.
  """
  @spec definitions_in(module) :: [definition]

  @doc """
  Returns all functions defined in `module`, according to its kind.
  """
  @spec definitions_in(module, def_kind) :: [definition]

  @doc """
  Deletes the entry (or entries) for the given module attribute.
  """
  @spec delete_attribute(module, atom) :: term

  @doc """
  Deletes a definition from a module. Available since Elixir 1.12.0.
  """
  @spec delete_definition(module, definition) :: boolean()

  @doc """
  Gets the given attribute from a module.
  """
  @spec get_attribute(module, atom, term) :: term

  @doc """
  Gets the last set value of a given attribute from a module. Available since Elixir 1.15.0.
  """
  @spec get_last_attribute(module, atom, term) :: term

  @doc """
  Checks if the given attribute has been defined. Available since Elixir 1.10.0.
  """
  @spec has_attribute?(module, atom) :: boolean

  @doc """
  Makes the given functions in `module` overridable.
  """
  @spec make_overridable(module, [definition]) :: :ok
  @doc """
  Allow a module under compilation to replace previously defined functions. An override can invoke `super`.
  """
  @spec make_overridable(module, module) :: :ok
  @doc """
  Inspect compiled BEAM metadata. The selector determines the returned part of the module information. Select `:attributes` for this form.
  """
  @spec module_info(:attributes) :: keyword()
  @doc """
  Inspect compiled BEAM metadata. The selector determines the returned part of the module information. Select `:compile` for this form.
  """
  @spec module_info(:compile) :: keyword()
  @doc """
  Inspect compiled BEAM metadata. The selector determines the returned part of the module information. Select `:exports` for this form.
  """
  @spec module_info(:exports) :: [function_info]
  @doc """
  Inspect compiled BEAM metadata. The selector determines the returned part of the module information. Select `:functions` for this form.
  """
  @spec module_info(:functions) :: [function_info]
  @doc """
  Inspect compiled BEAM metadata. The selector determines the returned part of the module information. Select `:md5` for this form.
  """
  @spec module_info(:md5) :: binary()
  @doc """
  Inspect compiled BEAM metadata. The selector determines the returned part of the module information. Select `:module` for this form.
  """
  @spec module_info(:module) :: module() # Returns the module itself
  @doc """
  Inspect compiled BEAM metadata. The selector determines the returned part of the module information. Select `:nifs` for this form.
  """
  @spec module_info(:nifs) :: [function_info]

  @doc """
  Checks if a module is open.
  """
  @spec open?(module) :: boolean

  @doc """
  Returns `true` if `tuple` in `module` was marked as overridable at some point.
  """
  @spec overridable?(module, definition) :: boolean

  @doc """
  Returns all overridable definitions in `module`. Available since Elixir 1.13.0.
  """
  @spec overridables_in(module) :: [definition]

  @doc """
  Puts a module attribute with `key` and `value` in the given `module`.
  """
  @spec put_attribute(module, atom, term) :: :ok

  @doc """
  Registers an attribute.
  """
  @spec register_attribute(module, atom, [{:accumulate, boolean}, {:persist, boolean}]) :: :ok

  @doc """
  Returns information about module attributes used by Elixir. Available since Elixir 1.12.0.
  """
  @spec reserved_attributes() :: %{optional(atom()) => %{doc: binary()}}

  @doc """
  Concatenates a list of aliases and returns a new alias only if the alias was already referenced.
  """
  @spec safe_concat([binary | atom]) :: atom

  @doc """
  Concatenates two aliases and returns a new alias only if the alias was already referenced.
  """
  @spec safe_concat(binary | atom, binary | atom) :: atom

  @doc """
  Copies the given spec as a callback. Available since Elixir 1.7.0.
  """
  @spec spec_to_callback(module, definition) :: boolean

  @doc """
  Splits the given module name into binary parts.
  """
  @spec split(module | String.t()) :: [String.t(), ...]
end
