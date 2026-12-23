defmodule String do
  @moduledoc """
  Strings in Elixir are UTF-8 encoded binaries.
  """

  @doc """
  Returns the grapheme at the `position` of the given UTF-8 `string`. If `position` is greater than `string` length, then it returns `nil`.
  """
  @spec at(t, integer) :: grapheme | nil

  @doc """
  Computes the bag distance between two strings.
  """
  @spec bag_distance(t, t) :: float

  @doc """
  Returns a substring starting at (or after) `start_bytes` and of at most the given `size_bytes`. Available since Elixir 1.17.0.
  """
  @spec byte_slice(t, integer, non_neg_integer) :: t

  @doc """
  Converts the first character in the given string to uppercase and the remainder to lowercase according to `mode`.
  """
  @spec capitalize(t, :default | :ascii | :greek | :turkic) :: t

  @doc """
  Splits the string into chunks of characters that share a common trait.
  """
  @spec chunk(t, :valid | :printable) :: [t]

  @doc """
  Returns a list of code points encoded as strings.
  """
  @spec codepoints(t) :: [codepoint]

  @doc """
  Searches if `string` contains any of the given `contents`.
  """
  @spec contains?(t, [t] | pattern) :: boolean

  @doc """
  Counts the number of non-overlapping occurrences of a `pattern` in a `string`.
  """
  @spec count(t, pattern | Regex.t()) :: non_neg_integer

  @doc """
  Converts all characters in the given string to lowercase according to `mode`.
  """
  @spec downcase(t, :default | :ascii | :greek | :turkic) :: t

  @doc """
  Returns a string `subject` repeated `n` times.
  """
  @spec duplicate(t, non_neg_integer) :: t

  @doc """
  Returns `true` if `string` ends with any of the suffixes given.
  """
  @spec ends_with?(t, t | [t]) :: boolean

  @doc """
  Returns `true` if `string1` is canonically equivalent to `string2`.
  """
  @spec equivalent?(t, t) :: boolean

  @doc """
  Returns the first grapheme from a UTF-8 string, `nil` if the string is empty.
  """
  @spec first(t) :: grapheme | nil

  @doc """
  Returns Unicode graphemes in the string as per Extended Grapheme Cluster algorithm.
  """
  @spec graphemes(t) :: [grapheme]

  @doc """
  Computes the Jaro distance (similarity) between two strings.
  """
  @spec jaro_distance(t, t) :: float

  @doc """
  Returns the last grapheme from a UTF-8 string, `nil` if the string is empty.
  """
  @spec last(t) :: grapheme | nil

  @doc """
  Returns the number of Unicode graphemes in a UTF-8 string.
  """
  @spec length(t) :: non_neg_integer

  @doc """
  Checks if `string` matches the given regular expression.
  """
  @spec match?(t, Regex.t()) :: boolean

  @doc """
  Returns a keyword list that represents an edit script. Available since Elixir 1.3.0.
  """
  @spec myers_difference(t, t) :: [{:eq | :ins | :del, t}]

  @doc """
  Returns the next code point in a string.
  """
  @spec next_codepoint(t) :: {codepoint, t} | nil

  @doc """
  Returns the next grapheme in a string.
  """
  @spec next_grapheme(t) :: {grapheme, t} | nil

  @doc """
  Returns the size (in bytes) of the next grapheme.
  """
  @spec next_grapheme_size(t) :: {pos_integer, t} | nil

  @doc """
  Converts all characters in `string` to Unicode normalization form identified by `form`.
  """
  @spec normalize(t, :nfd | :nfc | :nfkd | :nfkc) :: t

  @doc """
  Returns a new string padded with a leading filler which is made of elements from the `padding`.
  """
  @spec pad_leading(t, non_neg_integer, t | [t]) :: t

  @doc """
  Returns a new string padded with a trailing filler which is made of elements from the `padding`.
  """
  @spec pad_trailing(t, non_neg_integer, t | [t]) :: t

  @doc """
  Checks if a string contains only printable characters up to `character_limit`.
  """
  @spec printable?(t, 0) :: true

  @doc """
  Checks if a string contains only printable characters up to `character_limit`.
  """
  @spec printable?(t, pos_integer | :infinity) :: boolean

  @doc """
  Returns a new string created by replacing occurrences of `pattern` in `subject` with `replacement`.
  """
  @spec replace(t, pattern | Regex.t(), t | (t -> t | iodata), replace_opts) :: t

  @doc """
  Returns a new string created by replacing all invalid bytes with `replacement` (`"�"` by default). Available since Elixir 1.16.0.
  """
  @spec replace_invalid(binary, t) :: t

  @doc """
  Replaces all leading occurrences of `match` by `replacement` in `string`.
  """
  @spec replace_leading(t, t, t) :: t

  @doc """
  Replaces prefix in `string` by `replacement` if it matches `match`.
  """
  @spec replace_prefix(t, t, t) :: t

  @doc """
  Replaces suffix in `string` by `replacement` if it matches `match`.
  """
  @spec replace_suffix(t, t, t) :: t

  @doc """
  Replaces all trailing occurrences of `match` by `replacement` in `string`.
  """
  @spec replace_trailing(t, t, t) :: t

  @doc """
  Reverses the graphemes in given string.
  """
  @spec reverse(t) :: t

  @doc """
  Returns a substring from the offset given by the start of the range to the offset given by the end of the range.
  """
  @spec slice(t, Range.t()) :: t

  @doc """
  Returns a substring starting at the offset `start`, and of the given `length`.
  """
  @spec slice(t, integer, non_neg_integer) :: t

  @doc """
  Divides a string into substrings at each Unicode whitespace occurrence with leading and trailing whitespace ignored.
  """
  @spec split(t) :: [t]

  @doc """
  Divides a string into parts based on a pattern.
  """
  @spec split(t, Regex.t(), Regex.split_opts()) :: [t]

  @doc """
  Divides a string into parts based on a pattern.
  """
  @spec split(t, pattern, split_opts()) :: [t]

  @doc """
  Splits a string into two at the specified offset. When the offset given is negative, location is counted from the end of the string.
  """
  @spec split_at(t, integer) :: {t, t}

  @doc """
  Returns an enumerable that splits a string on demand.
  """
  @spec splitter(t, pattern, splitter_opts) :: Enumerable.t()

  @doc """
  Returns `true` if `string` starts with any of the prefixes given.
  """
  @spec starts_with?(t, t | [t]) :: boolean
  @doc """
  Convert to a list of Unicode code points. Use `to_charlist` in new code.
  """
  @spec to_char_list(t) :: charlist

  @doc """
  Converts a string into a charlist.
  """
  @spec to_charlist(t) :: charlist

  @doc """
  Converts a string to an existing atom or raises if the atom does not exist.
  """
  @spec to_existing_atom(String.t()) :: atom

  @doc """
  Converts a string to one of the `allowed_atoms` or raises. Available since Elixir 1.21.0.
  """
  @spec to_existing_atom(String.t(), nonempty_list(a)) :: a when a: atom()

  @doc """
  Returns a float whose text representation is `string`.
  """
  @spec to_float(String.t()) :: float

  @doc """
  Returns an integer whose text representation is `string`.
  """
  @spec to_integer(String.t()) :: integer

  @doc """
  Returns an integer whose text representation is `string` in base `base`.
  """
  @spec to_integer(String.t(), 2..36) :: integer

  @doc """
  Converts a string to an existing atom or creates a new one. Available since Elixir 1.21.0.
  """
  @spec to_unsafe_atom(String.t()) :: atom

  @doc """
  Returns a string where all leading and trailing Unicode whitespaces have been removed.
  """
  @spec trim(t) :: t

  @doc """
  Returns a string where all leading and trailing `to_trim` characters have been removed.
  """
  @spec trim(t, t) :: t

  @doc """
  Returns a string where all leading Unicode whitespaces have been removed.
  """
  @spec trim_leading(t) :: t

  @doc """
  Returns a string where all leading `to_trim` characters have been removed.
  """
  @spec trim_leading(t, t) :: t

  @doc """
  Returns a string where all trailing Unicode whitespaces have been removed.
  """
  @spec trim_trailing(t) :: t

  @doc """
  Returns a string where all trailing `to_trim` characters have been removed.
  """
  @spec trim_trailing(t, t) :: t

  @doc """
  Converts all characters in the given string to uppercase according to `mode`.
  """
  @spec upcase(t, :default | :ascii | :greek | :turkic) :: t

  @doc """
  Checks whether `string` contains only valid characters.
  """
  @spec valid?(t, :default | :fast_ascii) :: boolean
end
