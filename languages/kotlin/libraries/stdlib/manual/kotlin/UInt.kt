package kotlin

/** Counts the number of consecutive most significant bits that are zero in the binary representation of this UInt number.
 * @see kotlin.countLeadingZeroBits */
fun UInt.countLeadingZeroBits(): Int

/** Counts the number of set bits in the binary representation of this UInt number.
 * @see kotlin.countOneBits */
fun UInt.countOneBits(): Int

/** Counts the number of consecutive least significant bits that are zero in the binary representation of this UInt number.
 * @see kotlin.countTrailingZeroBits */
fun UInt.countTrailingZeroBits(): Int

/** Rotates the binary representation of this UInt number left by the specified bitCount number of bits. The most significant bits pushed out from the left side reenter the number as the least significant bits on the right side.
 * @see kotlin.rotateLeft */
fun UInt.rotateLeft(bitCount: Int): UInt

/** Rotates the binary representation of this UInt number right by the specified bitCount number of bits. The least significant bits pushed out from the right side reenter the number as the most significant bits on the left side.
 * @see kotlin.rotateRight */
fun UInt.rotateRight(bitCount: Int): UInt

/** Returns a number having a single bit set in the position of the most significant set bit of this UInt number, or zero, if this number is zero.
 * @see kotlin.takeHighestOneBit */
fun UInt.takeHighestOneBit(): UInt

/** Returns a number having a single bit set in the position of the least significant set bit of this UInt number, or zero, if this number is zero.
 * @see kotlin.takeLowestOneBit */
fun UInt.takeLowestOneBit(): UInt

/** Returns the value of this UInt number as a BigInteger.
 * @see kotlin.toBigInteger */
fun UInt.toBigInteger(): BigInteger

/** Use `UInt` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-int/index.html). */
class UInt : Comparable<UInt> {
}

/** Performs a bitwise AND operation between the two values. */
fun UInt.and(other: UInt): UInt

/** Use `UInt.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-int/-companion/index.html). */
object UInt.Companion {
}

/** Use `UInt.compareTo(other: UByte)` to obtain `Int`. */
fun UInt.compareTo(other: UByte): Int

/** Use `UInt.compareTo(other: UShort)` to obtain `Int`. */
fun UInt.compareTo(other: UShort): Int

/** Use `UInt.compareTo(other: UInt)` to obtain `Int`. */
fun UInt.compareTo(other: UInt): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun UInt.compareTo(other: ULong): Int

/** Returns this value decremented by one. */
fun UInt.dec(): UInt

/** Use `UInt.div(other: UByte)` to obtain `UInt`. */
fun UInt.div(other: UByte): UInt

/** Use `UInt.div(other: UShort)` to obtain `UInt`. */
fun UInt.div(other: UShort): UInt

/** Use `UInt.div(other: UInt)` to obtain `UInt`. */
fun UInt.div(other: UInt): UInt

/** Divides this value by the other value, truncating the result to an integer that is closer to zero. */
fun UInt.div(other: ULong): ULong

/** Use `UInt.floorDiv(other: UByte)` to obtain `UInt`. */
fun UInt.floorDiv(other: UByte): UInt

/** Use `UInt.floorDiv(other: UShort)` to obtain `UInt`. */
fun UInt.floorDiv(other: UShort): UInt

/** Use `UInt.floorDiv(other: UInt)` to obtain `UInt`. */
fun UInt.floorDiv(other: UInt): UInt

/** Divides this value by the other value, flooring the result to an integer that is closer to negative infinity. */
fun UInt.floorDiv(other: ULong): ULong

/** Returns this value incremented by one. */
fun UInt.inc(): UInt

/** Inverts the bits in this value. */
fun UInt.inv(): UInt

/** Use `UInt.minus(other: UByte)` to obtain `UInt`. */
fun UInt.minus(other: UByte): UInt

/** Use `UInt.minus(other: UShort)` to obtain `UInt`. */
fun UInt.minus(other: UShort): UInt

/** Use `UInt.minus(other: UInt)` to obtain `UInt`. */
fun UInt.minus(other: UInt): UInt

/** Subtracts the other value from this value. */
fun UInt.minus(other: ULong): ULong

/** Use `UInt.mod(other: UByte)` to obtain `UByte`. */
fun UInt.mod(other: UByte): UByte

/** Use `UInt.mod(other: UShort)` to obtain `UShort`. */
fun UInt.mod(other: UShort): UShort

/** Use `UInt.mod(other: UInt)` to obtain `UInt`. */
fun UInt.mod(other: UInt): UInt

/** Calculates the remainder of flooring division of this value (dividend) by the other value (divisor). */
fun UInt.mod(other: ULong): ULong

/** Performs a bitwise OR operation between the two values. */
fun UInt.or(other: UInt): UInt

/** Use `UInt.plus(other: UByte)` to obtain `UInt`. */
fun UInt.plus(other: UByte): UInt

/** Use `UInt.plus(other: UShort)` to obtain `UInt`. */
fun UInt.plus(other: UShort): UInt

/** Use `UInt.plus(other: UInt)` to obtain `UInt`. */
fun UInt.plus(other: UInt): UInt

/** Adds the other value to this value. */
fun UInt.plus(other: ULong): ULong

/** Creates a range from this value to the specified other value. */
fun UInt.rangeTo(other: UInt): UIntRange

/** Creates a range from this value up to but excluding the specified other value. */
fun UInt.rangeUntil(other: UInt): UIntRange

/** Use `UInt.rem(other: UByte)` to obtain `UInt`. */
fun UInt.rem(other: UByte): UInt

/** Use `UInt.rem(other: UShort)` to obtain `UInt`. */
fun UInt.rem(other: UShort): UInt

/** Use `UInt.rem(other: UInt)` to obtain `UInt`. */
fun UInt.rem(other: UInt): UInt

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun UInt.rem(other: ULong): ULong

/** Shifts this value left by the bitCount number of bits. */
fun UInt.shl(bitCount: Int): UInt

/** Shifts this value right by the bitCount number of bits, filling the leftmost bits with zeros. */
fun UInt.shr(bitCount: Int): UInt

/** Use `UInt.times(other: UByte)` to obtain `UInt`. */
fun UInt.times(other: UByte): UInt

/** Use `UInt.times(other: UShort)` to obtain `UInt`. */
fun UInt.times(other: UShort): UInt

/** Use `UInt.times(other: UInt)` to obtain `UInt`. */
fun UInt.times(other: UInt): UInt

/** Multiplies this value by the other value. */
fun UInt.times(other: ULong): ULong

/** Converts this UInt value to Byte. */
fun UInt.toByte(): Byte

/** Converts this UInt value to Double. */
fun UInt.toDouble(): Double

/** Converts this UInt value to Float. */
fun UInt.toFloat(): Float

/** Converts this UInt value to Int. */
fun UInt.toInt(): Int

/** Converts this UInt value to Long. */
fun UInt.toLong(): Long

/** Converts this UInt value to Short. */
fun UInt.toShort(): Short

/** Returns a string representation of the object. */
fun UInt.toString(): String

/** Converts this UInt value to UByte. */
fun UInt.toUByte(): UByte

/** Returns this value. */
fun UInt.toUInt(): UInt

/** Converts this UInt value to ULong. */
fun UInt.toULong(): ULong

/** Converts this UInt value to UShort. */
fun UInt.toUShort(): UShort

/** Performs a bitwise XOR operation between the two values. */
fun UInt.xor(other: UInt): UInt
