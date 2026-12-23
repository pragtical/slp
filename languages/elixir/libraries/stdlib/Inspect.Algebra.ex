defmodule Inspect.Algebra do
  @moduledoc """
  A set of functions for creating and manipulating algebra documents.
  """

  @doc """
  Returns a break document based on the given `string`.
  """
  @spec break(binary) :: doc_break

  @doc """
  Collapse any new lines and whitespace following this node, emitting up to `max` new lines. Available since Elixir 1.6.0.
  """
  @spec collapse_lines(pos_integer) :: doc_collapse

  @doc """
  Colors a document with the given color (preceding the document itself). Available since Elixir 1.18.0.
  """
  @spec color(t, binary) :: t

  @doc """
  Colors a document if the `color_key` has a color in the options. Available since Elixir 1.18.0.
  """
  @spec color_doc(t, Inspect.Opts.color_key(), Inspect.Opts.t()) :: t

  @doc """
  Concatenates a list of documents returning a new document.
  """
  @spec concat([t]) :: t

  @doc """
  Concatenates two document entities returning a new document.
  """
  @spec concat(t, t) :: t

  @doc """
  Returns a document entity used to represent nothingness.
  """
  @spec empty() :: doc_nil()

  @doc """
  Returns a flex break document based on the given `string`. Available since Elixir 1.6.0.
  """
  @spec flex_break(binary) :: doc_break

  @doc """
  Glues two documents (`doc1` and `doc2`) inserting a `flex_break/1` given by `break_string` between them. Available since Elixir 1.6.0.
  """
  @spec flex_glue(t, binary, t) :: t

  @doc """
  Folds a list of documents into a document using the given folder function. Available since Elixir 1.18.0.
  """
  @spec fold([t], (t, t -> t)) :: t

  @doc """
  Forces the current group to be unfit. Available since Elixir 1.6.0.
  """
  @spec force_unfit(t) :: doc_force

  @doc """
  Formats a given document for a given width.
  """
  @spec format(t, non_neg_integer | :infinity) :: iodata

  @doc """
  Glues two documents (`doc1` and `doc2`) inserting the given break `break_string` between them.
  """
  @spec glue(t, binary, t) :: t

  @doc """
  Returns a group containing the specified document `doc`.
  """
  @spec group(t, :normal | :optimistic | :pessimistic) :: doc_group

  @doc """
  A mandatory linebreak. Available since Elixir 1.6.0.
  """
  @spec line() :: t

  @doc """
  Inserts a mandatory linebreak between two documents.
  """
  @spec line(t, t) :: t

  @doc """
  Nests the given document at the given `level`.
  """
  @spec nest(t, non_neg_integer | :cursor | :reset, :always | :break) :: doc_nest | t

  @doc """
  Considers the next break as fit.
  """
  @spec next_break_fits(t, :enabled | :disabled) :: doc_fits

  @doc """
  Disable any rendering limit while rendering the given document. Available since Elixir 1.14.0.
  """
  @spec no_limit(t) :: t

  @doc """
  Inserts a mandatory single space between two documents.
  """
  @spec space(t, t) :: t

  @doc """
  Creates a document represented by string. Available since Elixir 1.6.0.
  """
  @spec string(String.t()) :: doc_string

  @doc """
  Creates a document represented by string with the given `length`. Available since Elixir 1.22.0.
  """
  @spec string(String.t(), non_neg_integer()) :: doc_string

  @doc """
  Converts an Elixir term to an algebra document according to the `Inspect` protocol.
  """
  @spec to_doc(any, Inspect.Opts.t()) :: t

  @doc """
  Converts an Elixir term to an algebra document according to the `Inspect` protocol, alongside the updated options. Available since Elixir 1.19.0.
  """
  @spec to_doc_with_opts(any, Inspect.Opts.t()) :: {t, Inspect.Opts.t()}
end
