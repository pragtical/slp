import std/hashes

## This module implements efficient computations of hash values for diverse Nim types. All the procs are based on these two building blocks: - `!& proc <#!&,Hash,int>`_ used to start or mix a hash value, and - `!$ proc <#!$,Hash>`_ used to finish the hash value.
module hashes

  ## Wang Yi's hash_v1 for 64-bit ints (see https://github.com/rurban/smhasher for more details). This passed all scrambling tests in Spring 2019 and is simple.
  proc hashWangYi1*(x: int64|uint64|Hash): Hash

  ## Hashes an array of bytes of size `size`.
  proc hashData*(data: pointer, size: int): Hash

  ## The identity hash, i.e. `hashIdentity(x) = x`.
  proc hashIdentity*(x: T): Hash

  ## Efficient `hash` overload.
  proc hash*(x: pointer): Hash

  ## Efficient `hash` overload.
  proc hash*(x: ptr[T]): Hash

  ## Efficient hashing of floats.
  proc hash*(x: float): Hash
  ## Efficient `hash` overload. `hash(cstring"abracadabra") == hash("abracadabra")`.
  proc hash*(x: openArray[A]): Hash

  ## Efficient hashing of strings.
  proc hash*(x: string): Hash

  ## Efficient hashing of null-terminated strings.
  proc hash*(x: cstring): Hash

  ## Efficient hashing of a string buffer, from starting position `sPos` to ending position `ePos` (included).
  proc hash*(sBuf: string, sPos, ePos: int): Hash

  ## Efficient hashing of strings; style is ignored.
  proc hashIgnoreStyle*(x: string): Hash

  ## Efficient hashing of a string buffer, from starting position `sPos` to ending position `ePos` (included); style is ignored.
  proc hashIgnoreStyle*(sBuf: string, sPos, ePos: int): Hash

  ## Efficient hashing of strings; case is ignored.
  proc hashIgnoreCase*(x: string): Hash

  ## Efficient hashing of a string buffer, from starting position `sPos` to ending position `ePos` (included); case is ignored.
  proc hashIgnoreCase*(sBuf: string, sPos, ePos: int): Hash

  ## Efficient `hash` overload.
  proc hash*(x: T): Hash

  ## Efficient hashing of arrays and sequences. There must be a `hash` proc defined for the element type `A`.
  proc hash*(x: openArray[A]): Hash

  ## Efficient hashing of portions of arrays and sequences, from starting position `sPos` to ending position `ePos` (included). There must be a `hash` proc defined for the element type `A`.
  proc hash*(aBuf: openArray[A], sPos, ePos: int): Hash

  ## Efficient hashing of sets. There must be a `hash` proc defined for the element type `A`.
  proc hash*(x: set[A]): Hash
