import std/varints

## A variable length integer encoding implementation inspired by SQLite.
module varints
  ## Read an unsigned variable-length integer and return the number of bytes consumed. Check the count before advancing the input position.
  proc readVu64*(z: openArray[byte]; pResult: var uint64): int

  ## Write a varint into z. The buffer z must be at least 9 characters long to accommodate the largest possible varint. Returns the number of bytes used.
  proc writeVu64*(z: var openArray[byte], x: uint64): int
  ## Map a signed integer to an unsigned value, interleaving positive and negative values near zero.
  proc encodeZigzag*(x: int64): uint64
  ## Recover a signed integer from the unsigned zigzag representation used for compact encoding.
  proc decodeZigzag*(x: uint64): int64
