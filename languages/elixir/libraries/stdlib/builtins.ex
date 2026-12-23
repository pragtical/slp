@doc """
Return true only for `nil`. This test may be used in guards.
"""
@spec is_nil(term) :: boolean

@doc """
Read the length of the sequence.
"""
@spec length(list) :: non_neg_integer

@doc """
Get a text representation of the value.
"""
@spec to_string(term) :: binary
@doc """
Return the printable Elixir representation of the term. Formatting options control limits and pretty printing.
"""
@spec inspect(term) :: binary
