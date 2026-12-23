defmodule Protocol do
  @moduledoc """
  Reference and functions for working with protocols.
  """
  @doc """
  Query a protocol implementation for its protocol, target or implemented type. Select `:for` for this form.
  """
  @spec __impl__(:for) :: unquote(for)
  @doc """
  Query a protocol implementation for its protocol, target or implemented type. Select `:protocol` for this form.
  """
  @spec __impl__(:protocol) :: unquote(protocol)
  @doc """
  Inspect a protocol's name, functions, consolidation status or implementations using the selector. Select `:consolidated?` for this form.
  """
  @spec __protocol__(:consolidated?) :: boolean()
  @doc """
  Inspect a protocol's name, functions, consolidation status or implementations using the selector. Select `:functions` for this form.
  """
  @spec __protocol__(:functions) :: [{atom(), arity()}]
  @doc """
  Inspect a protocol's name, functions, consolidation status or implementations using the selector. Select `:impls` for this form.
  """
  @spec __protocol__(:impls) :: :not_consolidated | {:consolidated, [module()]}
  @doc """
  Inspect a protocol's name, functions, consolidation status or implementations using the selector. Select `:module` for this form.
  """
  @spec __protocol__(:module) :: __MODULE__

  @doc """
  Checks if the given module is loaded and is an implementation of the given protocol.
  """
  @spec assert_impl!(module, module) :: :ok

  @doc """
  Checks if the given module is loaded and is protocol.
  """
  @spec assert_protocol!(module) :: :ok

  @doc """
  Returns `true` if the protocol was consolidated.
  """
  @spec consolidated?(module) :: boolean

  @doc """
  Extracts all types implemented for the given protocol from the given paths.
  """
  @spec extract_impls(module, [charlist | String.t() | {charlist, [charlist]}]) :: [atom]

  @doc """
  Extracts all protocols from the given paths.
  """
  @spec extract_protocols([charlist | String.t() | {charlist, [charlist]}], keyword) :: [atom]
  @doc """
  Resolve the implementation for a value, raising `Protocol.UndefinedError` if none exists.
  """
  @spec impl_for!(term) :: atom
  @doc """
  Resolve the implementation module for a value, or return `nil` when unsupported.
  """
  @spec impl_for(term) :: atom | nil
end
