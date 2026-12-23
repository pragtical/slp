import std/marshal

## This module contains procs for `serialization`:idx: and `deserialization`:idx: of arbitrary Nim data structures. The serialization format uses `JSON`:idx:.
module marshal

  ## Loads `data` from the stream `s`. Raises `IOError` in case of an error.
  proc load*(s: Stream, data: var T)

  ## Stores `data` into the stream `s`. Raises `IOError` in case of an error.
  proc store*(s: Stream, data: sink T)

  ## Reads data and transforms it to a type `T` (deserialization, unmarshalling).
  proc to*(data: string): T
