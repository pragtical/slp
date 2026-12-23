import std/intsets

## Specialization of the generic `packedsets module <packedsets.html>`_ (see its documentation for more examples) for ordinal sparse sets.
module intsets
  ## Collect the input values into a set, removing duplicates.
  proc toIntSet*(x: openArray[int]): IntSet
  ## Create an empty set ready for insertion and membership tests.
  proc initIntSet*(): IntSet
