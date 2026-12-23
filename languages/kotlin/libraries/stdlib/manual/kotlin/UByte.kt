package kotlin

/** Counts the number of consecutive most significant bits that are zero in the binary representation of this UByte number.
 * @see kotlin.countLeadingZeroBits */
fun UByte.countLeadingZeroBits(): Int

/** Counts the number of set bits in the binary representation of this UByte number.
 * @see kotlin.countOneBits */
fun UByte.countOneBits(): Int

/** Counts the number of consecutive least significant bits that are zero in the binary representation of this UByte number.
 * @see kotlin.countTrailingZeroBits */
fun UByte.countTrailingZeroBits(): Int

/** Rotates the binary representation of this UByte number left by the specified bitCount number of bits. The most significant bits pushed out from the left side reenter the number as the least significant bits on the right side.
 * @see kotlin.rotateLeft */
fun UByte.rotateLeft(bitCount: Int): UByte

/** Rotates the binary representation of this UByte number right by the specified bitCount number of bits. The least significant bits pushed out from the right side reenter the number as the most significant bits on the left side.
 * @see kotlin.rotateRight */
fun UByte.rotateRight(bitCount: Int): UByte

/** Returns a number having a single bit set in the position of the most significant set bit of this UByte number, or zero, if this number is zero.
 * @see kotlin.takeHighestOneBit */
fun UByte.takeHighestOneBit(): UByte

/** Returns a number having a single bit set in the position of the least significant set bit of this UByte number, or zero, if this number is zero.
 * @see kotlin.takeLowestOneBit */
fun UByte.takeLowestOneBit(): UByte

/** Use `UByte` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-byte/index.html). */
class UByte : Comparable<UByte> {
}

/** Performs a bitwise AND operation between the two values. */
fun UByte.and(other: UByte): UByte

/** Use `UByte.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-byte/-companion/index.html). */
object UByte.Companion {
}

/** Use `UByte.compareTo(other: UByte)` to obtain `Int`. */
fun UByte.compareTo(other: UByte): Int

/** Use `UByte.compareTo(other: UShort)` to obtain `Int`. */
fun UByte.compareTo(other: UShort): Int

/** Use `UByte.compareTo(other: UInt)` to obtain `Int`. */
fun UByte.compareTo(other: UInt): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun UByte.compareTo(other: ULong): Int

/** Returns this value decremented by one. */
fun UByte.dec(): UByte

/** Use `UByte.div(other: UByte)` to obtain `UInt`. */
fun UByte.div(other: UByte): UInt

/** Use `UByte.div(other: UShort)` to obtain `UInt`. */
fun UByte.div(other: UShort): UInt

/** Use `UByte.div(other: UInt)` to obtain `UInt`. */
fun UByte.div(other: UInt): UInt

/** Divides this value by the other value, truncating the result to an integer that is closer to zero. */
fun UByte.div(other: ULong): ULong

/** Use `UByte.floorDiv(other: UByte)` to obtain `UInt`. */
fun UByte.floorDiv(other: UByte): UInt

/** Use `UByte.floorDiv(other: UShort)` to obtain `UInt`. */
fun UByte.floorDiv(other: UShort): UInt

/** Use `UByte.floorDiv(other: UInt)` to obtain `UInt`. */
fun UByte.floorDiv(other: UInt): UInt

/** Divides this value by the other value, flooring the result to an integer that is closer to negative infinity. */
fun UByte.floorDiv(other: ULong): ULong

/** Returns this value incremented by one. */
fun UByte.inc(): UByte

/** Inverts the bits in this value. */
fun UByte.inv(): UByte

/** Use `UByte.minus(other: UByte)` to obtain `UInt`. */
fun UByte.minus(other: UByte): UInt

/** Use `UByte.minus(other: UShort)` to obtain `UInt`. */
fun UByte.minus(other: UShort): UInt

/** Use `UByte.minus(other: UInt)` to obtain `UInt`. */
fun UByte.minus(other: UInt): UInt

/** Subtracts the other value from this value. */
fun UByte.minus(other: ULong): ULong

/** Use `UByte.mod(other: UByte)` to obtain `UByte`. */
fun UByte.mod(other: UByte): UByte

/** Use `UByte.mod(other: UShort)` to obtain `UShort`. */
fun UByte.mod(other: UShort): UShort

/** Use `UByte.mod(other: UInt)` to obtain `UInt`. */
fun UByte.mod(other: UInt): UInt

/** Calculates the remainder of flooring division of this value (dividend) by the other value (divisor). */
fun UByte.mod(other: ULong): ULong

/** Performs a bitwise OR operation between the two values. */
fun UByte.or(other: UByte): UByte

/** Use `UByte.plus(other: UByte)` to obtain `UInt`. */
fun UByte.plus(other: UByte): UInt

/** Use `UByte.plus(other: UShort)` to obtain `UInt`. */
fun UByte.plus(other: UShort): UInt

/** Use `UByte.plus(other: UInt)` to obtain `UInt`. */
fun UByte.plus(other: UInt): UInt

/** Adds the other value to this value. */
fun UByte.plus(other: ULong): ULong

/** Creates a range from this value to the specified other value. */
fun UByte.rangeTo(other: UByte): UIntRange

/** Creates a range from this value up to but excluding the specified other value. */
fun UByte.rangeUntil(other: UByte): UIntRange

/** Use `UByte.rem(other: UByte)` to obtain `UInt`. */
fun UByte.rem(other: UByte): UInt

/** Use `UByte.rem(other: UShort)` to obtain `UInt`. */
fun UByte.rem(other: UShort): UInt

/** Use `UByte.rem(other: UInt)` to obtain `UInt`. */
fun UByte.rem(other: UInt): UInt

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun UByte.rem(other: ULong): ULong

/** Use `UByte.times(other: UByte)` to obtain `UInt`. */
fun UByte.times(other: UByte): UInt

/** Use `UByte.times(other: UShort)` to obtain `UInt`. */
fun UByte.times(other: UShort): UInt

/** Use `UByte.times(other: UInt)` to obtain `UInt`. */
fun UByte.times(other: UInt): UInt

/** Multiplies this value by the other value. */
fun UByte.times(other: ULong): ULong

/** Converts this UByte value to Byte. */
fun UByte.toByte(): Byte

/** Converts this UByte value to Double. */
fun UByte.toDouble(): Double

/** Converts this UByte value to Float. */
fun UByte.toFloat(): Float

/** Converts this UByte value to Int. */
fun UByte.toInt(): Int

/** Converts this UByte value to Long. */
fun UByte.toLong(): Long

/** Converts this UByte value to Short. */
fun UByte.toShort(): Short

/** Returns a string representation of the object. */
fun UByte.toString(): String

/** Returns this value. */
fun UByte.toUByte(): UByte

/** Converts this UByte value to UInt. */
fun UByte.toUInt(): UInt

/** Converts this UByte value to ULong. */
fun UByte.toULong(): ULong

/** Converts this UByte value to UShort. */
fun UByte.toUShort(): UShort

/** Performs a bitwise XOR operation between the two values. */
fun UByte.xor(other: UByte): UByte
