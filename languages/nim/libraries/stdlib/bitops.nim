import std/bitops

## This module implements a series of low level methods for bit manipulation.
module bitops

  ## Computes the `bitwise complement` of the integer `x`.
  func bitnot*(x: T): T

  ## Computes the `bitwise and` of all arguments collectively.
  macro bitand*(x, y: T; z: varargs[T]): T

  ## Computes the `bitwise or` of all arguments collectively.
  macro bitor*(x, y: T; z: varargs[T]): T

  ## Computes the `bitwise xor` of all arguments collectively.
  macro bitxor*(x, y: T; z: varargs[T]): T

  ## Returns an extracted (and shifted) slice of bits from `v`.
  func bitsliced*(v: T; slice: Slice[int]): T

  ## Mutates `v` into an extracted (and shifted) slice of bits from `v`.
  proc bitslice*(v: var T; slice: Slice[int])

  ## Creates a bitmask based on a slice of bits.
  func toMask*(slice: Slice[int]): T

  ## Returns `v`, with only the `1` bits from `mask` matching those of `v` set to 1.
  proc masked*(v, mask :T): T

  ## Returns `v`, with only the `1` bits in the range of `slice` matching those of `v` set to 1.
  func masked*(v: T; slice: Slice[int]): T

  ## Mutates `v`, with only the `1` bits from `mask` matching those of `v` set to 1.
  proc mask*(v: var T; mask: T)

  ## Mutates `v`, with only the `1` bits in the range of `slice` matching those of `v` set to 1.
  proc mask*(v: var T; slice: Slice[int])

  ## Returns `v`, with all the `1` bits from `mask` set to 1.
  func setMasked*(v, mask :T): T

  ## Returns `v`, with all the `1` bits in the range of `slice` set to 1.
  func setMasked*(v: T; slice: Slice[int]): T

  ## Mutates `v`, with all the `1` bits from `mask` set to 1.
  proc setMask*(v: var T; mask: T)

  ## Mutates `v`, with all the `1` bits in the range of `slice` set to 1.
  proc setMask*(v: var T; slice: Slice[int])

  ## Returns `v`, with all the `1` bits from `mask` set to 0.
  func clearMasked*(v, mask :T): T

  ## Returns `v`, with all the `1` bits in the range of `slice` set to 0.
  func clearMasked*(v: T; slice: Slice[int]): T

  ## Mutates `v`, with all the `1` bits from `mask` set to 0.
  proc clearMask*(v: var T; mask: T)

  ## Mutates `v`, with all the `1` bits in the range of `slice` set to 0.
  proc clearMask*(v: var T; slice: Slice[int])

  ## Returns `v`, with all the `1` bits from `mask` flipped.
  func flipMasked*(v, mask :T): T

  ## Returns `v`, with all the `1` bits in the range of `slice` flipped.
  func flipMasked*(v: T; slice: Slice[int]): T

  ## Mutates `v`, with all the `1` bits from `mask` flipped.
  proc flipMask*(v: var T; mask: T)

  ## Mutates `v`, with all the `1` bits in the range of `slice` flipped.
  proc flipMask*(v: var T; slice: Slice[int])

  ## Mutates `v`, with the bit at position `bit` set to 1.
  proc setBit*(v: var T; bit: BitsRange[T])

  ## Mutates `v`, with the bit at position `bit` set to 0.
  proc clearBit*(v: var T; bit: BitsRange[T])

  ## Mutates `v`, with the bit at position `bit` flipped.
  proc flipBit*(v: var T; bit: BitsRange[T])

  ## Mutates `v`, with the bits at positions `bits` set to 1.
  macro setBits*(v: typed; bits: varargs[typed]): untyped

  ## Mutates `v`, with the bits at positions `bits` set to 0.
  macro clearBits*(v: typed; bits: varargs[typed]): untyped

  ## Mutates `v`, with the bits at positions `bits` set to 0.
  macro flipBits*(v: typed; bits: varargs[typed]): untyped

  ## Returns true if the bit in `v` at positions `bit` is set to 1.
  proc testBit*(v: T; bit: BitsRange[T]): bool

  ## Counts the set bits in an integer (also called `Hamming weight`:idx:).
  func countSetBits*(x: SomeInteger): int

  ## Alias for `countSetBits <#countSetBits,SomeInteger>`_ (Hamming weight).
  func popcount*(x: SomeInteger): int

  ## Calculate the bit parity in an integer. If the number of 1-bits is odd, the parity is 1, otherwise 0.
  func parityBits*(x: SomeInteger): int

  ## Returns the 1-based index of the least significant set bit of `x`. If `x` is zero, when `noUndefinedBitOpts` is set, the result is 0, otherwise the result is undefined.
  func firstSetBit*(x: SomeInteger): int

  ## Quickly find the log base 2 of an integer. If `x` is zero, when `noUndefinedBitOpts` is set, the result is -1, otherwise the result is undefined.
  func fastLog2*(x: SomeInteger): int

  ## Returns the number of leading zero bits in an integer. If `x` is zero, when `noUndefinedBitOpts` is set, the result is 0, otherwise the result is undefined.
  func countLeadingZeroBits*(x: SomeInteger): int

  ## Returns the number of trailing zeros in an integer. If `x` is zero, when `noUndefinedBitOpts` is set, the result is 0, otherwise the result is undefined.
  func countTrailingZeroBits*(x: SomeInteger): int

  ## Left-rotate bits in a `value`.
  func rotateLeftBits*(value: T, shift: range[0..(sizeof(T) * 8)]): T

  ## Right-rotate bits in a `value`.
  func rotateRightBits*(value: T, shift: range[0..(sizeof(T) * 8)]): T

  ## Return the bit reversal of x.
  func reverseBits*(x: T): T
