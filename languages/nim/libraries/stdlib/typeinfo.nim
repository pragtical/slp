import std/typeinfo

## This module implements an interface to Nim's `runtime type information`:idx: (`RTTI`:idx:). See the `marshal <marshal.html>`_ module for an example of what this allows you to do.
module typeinfo

  ## Constructs an `Any` object from `x`. This captures `x`'s address, so `x` can be modified with its `Any` wrapper! The caller needs to ensure that the wrapper **does not** live longer than `x`!
  proc toAny*(x: var T): Any

  ## Gets the type kind.
  proc kind*(x: Any): AnyKind

  ## Returns the size of `x`'s type.
  proc size*(x: Any): int

  ## Gets the base type's kind. If `x` has no base type, `akNone` is returned.
  proc baseTypeKind*(x: Any): AnyKind

  ## Returns the size of `x`'s base type. If `x` has no base type, 0 is returned.
  proc baseTypeSize*(x: Any): int

  ## Performs `new(x)`. `x` needs to represent a `ref`.
  proc invokeNew*(x: Any)

  ## Performs `newSeq(x, len)`. `x` needs to represent a `seq`.
  proc invokeNewSeq*(x: Any, len: int)

  ## Performs `setLen(x, x.len+1)`. `x` needs to represent a `seq`.
  proc extendSeq*(x: Any)

  ## This needs to be called to set `x`'s runtime object type field.
  proc setObjectRuntimeType*(x: Any)

  ## `len` for an any `x` that represents an array or a sequence.
  proc len*(x: Any): int

  ## Returns the base type of `x` (useful for inherited object types).
  proc base*(x: Any): Any

  ## `isNil` for an `x` that represents a cstring, proc or some pointer type.
  proc isNil*(x: Any): bool

  ## Retrieves the pointer value out of `x`. `x` needs to be of kind `akString`, `akCString`, `akProc`, `akRef`, `akPtr`, `akPointer` or `akSequence`.
  proc getPointer*(x: Any): pointer

  ## Sets the pointer value of `x`. `x` needs to be of kind `akString`, `akCString`, `akProc`, `akRef`, `akPtr`, `akPointer` or `akSequence`.
  proc setPointer*(x: Any, y: pointer)

  ## Iterates over every active field of `x`. `x` needs to represent an object or a tuple.
  iterator fields*(x: Any): tuple[name: string, any: Any]

  ## Retrieves the `int` value out of `x`. `x` needs to represent an `int`.
  proc getInt*(x: Any): int

  ## Retrieves the `int8` value out of `x`. `x` needs to represent an `int8`.
  proc getInt8*(x: Any): int8

  ## Retrieves the `int16` value out of `x`. `x` needs to represent an `int16`.
  proc getInt16*(x: Any): int16

  ## Retrieves the `int32` value out of `x`. `x` needs to represent an `int32`.
  proc getInt32*(x: Any): int32

  ## Retrieves the `int64` value out of `x`. `x` needs to represent an `int64`.
  proc getInt64*(x: Any): int64

  ## Retrieves the integer value out of `x`. `x` needs to represent some integer, a bool, a char, an enum or a small enough bit set. The value might be sign-extended to `BiggestInt`.
  proc getBiggestInt*(x: Any): BiggestInt

  ## Sets the integer value of `x`. `x` needs to represent some integer, a bool, a char, an enum or a small enough bit set.
  proc setBiggestInt*(x: Any, y: BiggestInt)

  ## Retrieves the `uint` value out of `x`. `x` needs to represent a `uint`.
  proc getUInt*(x: Any): uint

  ## Retrieves the `uint8` value out of `x`. `x` needs to represent a `uint8`.
  proc getUInt8*(x: Any): uint8

  ## Retrieves the `uint16` value out of `x`. `x` needs to represent a `uint16`.
  proc getUInt16*(x: Any): uint16

  ## Retrieves the `uint32` value out of `x`. `x` needs to represent a `uint32`.
  proc getUInt32*(x: Any): uint32

  ## Retrieves the `uint64` value out of `x`. `x` needs to represent a `uint64`.
  proc getUInt64*(x: Any): uint64

  ## Retrieves the unsigned integer value out of `x`. `x` needs to represent an unsigned integer.
  proc getBiggestUint*(x: Any): uint64

  ## Sets the unsigned integer value of `x`. `x` needs to represent an unsigned integer.
  proc setBiggestUint*(x: Any; y: uint64)

  ## Retrieves the `char` value out of `x`. `x` needs to represent a `char`.
  proc getChar*(x: Any): char

  ## Retrieves the `bool` value out of `x`. `x` needs to represent a `bool`.
  proc getBool*(x: Any): bool

  ## Skips the range information of `x`.
  proc skipRange*(x: Any): Any

  ## Gets the enum field ordinal from `name`. `x` needs to represent an enum but is only used to access the type information. In case of an error `low(int)` is returned.
  proc getEnumOrdinal*(x: Any, name: string): int

  ## Gets the enum field name as a string. `x` needs to represent an enum but is only used to access the type information. The field name of `ordinalValue` is returned.
  proc getEnumField*(x: Any, ordinalValue: int): string

  ## Gets the enum field name as a string. `x` needs to represent an enum.
  proc getEnumField*(x: Any): string

  ## Retrieves the `float` value out of `x`. `x` needs to represent a `float`.
  proc getFloat*(x: Any): float

  ## Retrieves the `float32` value out of `x`. `x` needs to represent a `float32`.
  proc getFloat32*(x: Any): float32

  ## Retrieves the `float64` value out of `x`. `x` needs to represent a `float64`.
  proc getFloat64*(x: Any): float64

  ## Retrieves the float value out of `x`. `x` needs to represent some float. The value is extended to `BiggestFloat`.
  proc getBiggestFloat*(x: Any): BiggestFloat

  ## Sets the float value of `x`. `x` needs to represent some float.
  proc setBiggestFloat*(x: Any, y: BiggestFloat)

  ## Retrieves the `string` value out of `x`. `x` needs to represent a `string`.
  proc getString*(x: Any): string

  ## Sets the `string` value of `x`. `x` needs to represent a `string`.
  proc setString*(x: Any, y: string)

  ## Retrieves the `cstring` value out of `x`. `x` needs to represent a `cstring`.
  proc getCString*(x: Any): cstring

  ## Copies the value of `y` to `x`. The assignment operator for `Any` does NOT do this; it performs a shallow copy instead!
  proc assign*(x, y: Any)

  ## Iterates over every element of `x`. `x` needs to represent a `set`.
  iterator elements*(x: Any): int

  ## Includes an element `elem` in `x`. `x` needs to represent a Nim bitset.
  proc inclSetElement*(x: Any, elem: int)
