package kotlin

/** Counts the number of consecutive most significant bits that are zero in the binary representation of this ULong number.
 * @see kotlin.countLeadingZeroBits */
fun ULong.countLeadingZeroBits(): Int

/** Counts the number of set bits in the binary representation of this ULong number.
 * @see kotlin.countOneBits */
fun ULong.countOneBits(): Int

/** Counts the number of consecutive least significant bits that are zero in the binary representation of this ULong number.
 * @see kotlin.countTrailingZeroBits */
fun ULong.countTrailingZeroBits(): Int

/** Rotates the binary representation of this ULong number left by the specified bitCount number of bits. The most significant bits pushed out from the left side reenter the number as the least significant bits on the right side.
 * @see kotlin.rotateLeft */
fun ULong.rotateLeft(bitCount: Int): ULong

/** Rotates the binary representation of this ULong number right by the specified bitCount number of bits. The least significant bits pushed out from the right side reenter the number as the most significant bits on the left side.
 * @see kotlin.rotateRight */
fun ULong.rotateRight(bitCount: Int): ULong

/** Returns a number having a single bit set in the position of the most significant set bit of this ULong number, or zero, if this number is zero.
 * @see kotlin.takeHighestOneBit */
fun ULong.takeHighestOneBit(): ULong

/** Returns a number having a single bit set in the position of the least significant set bit of this ULong number, or zero, if this number is zero.
 * @see kotlin.takeLowestOneBit */
fun ULong.takeLowestOneBit(): ULong

/** Returns the value of this ULong number as a BigInteger.
 * @see kotlin.toBigInteger */
fun ULong.toBigInteger(): BigInteger

/** Use `ULong` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-long/index.html). */
class ULong : Comparable<ULong> {
}

/** Performs a bitwise AND operation between the two values. */
fun ULong.and(other: ULong): ULong

/** Use `ULong.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-long/-companion/index.html). */
object ULong.Companion {
}

/** Use `ULong.compareTo(other: UByte)` to obtain `Int`. */
fun ULong.compareTo(other: UByte): Int

/** Use `ULong.compareTo(other: UShort)` to obtain `Int`. */
fun ULong.compareTo(other: UShort): Int

/** Use `ULong.compareTo(other: UInt)` to obtain `Int`. */
fun ULong.compareTo(other: UInt): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun ULong.compareTo(other: ULong): Int

/** Returns this value decremented by one. */
fun ULong.dec(): ULong

/** Use `ULong.div(other: UByte)` to obtain `ULong`. */
fun ULong.div(other: UByte): ULong

/** Use `ULong.div(other: UShort)` to obtain `ULong`. */
fun ULong.div(other: UShort): ULong

/** Use `ULong.div(other: UInt)` to obtain `ULong`. */
fun ULong.div(other: UInt): ULong

/** Divides this value by the other value, truncating the result to an integer that is closer to zero. */
fun ULong.div(other: ULong): ULong

/** Use `ULong.floorDiv(other: UByte)` to obtain `ULong`. */
fun ULong.floorDiv(other: UByte): ULong

/** Use `ULong.floorDiv(other: UShort)` to obtain `ULong`. */
fun ULong.floorDiv(other: UShort): ULong

/** Use `ULong.floorDiv(other: UInt)` to obtain `ULong`. */
fun ULong.floorDiv(other: UInt): ULong

/** Divides this value by the other value, flooring the result to an integer that is closer to negative infinity. */
fun ULong.floorDiv(other: ULong): ULong

/** Returns this value incremented by one. */
fun ULong.inc(): ULong

/** Inverts the bits in this value. */
fun ULong.inv(): ULong

/** Use `ULong.minus(other: UByte)` to obtain `ULong`. */
fun ULong.minus(other: UByte): ULong

/** Use `ULong.minus(other: UShort)` to obtain `ULong`. */
fun ULong.minus(other: UShort): ULong

/** Use `ULong.minus(other: UInt)` to obtain `ULong`. */
fun ULong.minus(other: UInt): ULong

/** Subtracts the other value from this value. */
fun ULong.minus(other: ULong): ULong

/** Use `ULong.mod(other: UByte)` to obtain `UByte`. */
fun ULong.mod(other: UByte): UByte

/** Use `ULong.mod(other: UShort)` to obtain `UShort`. */
fun ULong.mod(other: UShort): UShort

/** Use `ULong.mod(other: UInt)` to obtain `UInt`. */
fun ULong.mod(other: UInt): UInt

/** Calculates the remainder of flooring division of this value (dividend) by the other value (divisor). */
fun ULong.mod(other: ULong): ULong

/** Performs a bitwise OR operation between the two values. */
fun ULong.or(other: ULong): ULong

/** Use `ULong.plus(other: UByte)` to obtain `ULong`. */
fun ULong.plus(other: UByte): ULong

/** Use `ULong.plus(other: UShort)` to obtain `ULong`. */
fun ULong.plus(other: UShort): ULong

/** Use `ULong.plus(other: UInt)` to obtain `ULong`. */
fun ULong.plus(other: UInt): ULong

/** Adds the other value to this value. */
fun ULong.plus(other: ULong): ULong

/** Creates a range from this value to the specified other value. */
fun ULong.rangeTo(other: ULong): ULongRange

/** Creates a range from this value up to but excluding the specified other value. */
fun ULong.rangeUntil(other: ULong): ULongRange

/** Use `ULong.rem(other: UByte)` to obtain `ULong`. */
fun ULong.rem(other: UByte): ULong

/** Use `ULong.rem(other: UShort)` to obtain `ULong`. */
fun ULong.rem(other: UShort): ULong

/** Use `ULong.rem(other: UInt)` to obtain `ULong`. */
fun ULong.rem(other: UInt): ULong

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun ULong.rem(other: ULong): ULong

/** Shifts this value left by the bitCount number of bits. */
fun ULong.shl(bitCount: Int): ULong

/** Shifts this value right by the bitCount number of bits, filling the leftmost bits with zeros. */
fun ULong.shr(bitCount: Int): ULong

/** Use `ULong.times(other: UByte)` to obtain `ULong`. */
fun ULong.times(other: UByte): ULong

/** Use `ULong.times(other: UShort)` to obtain `ULong`. */
fun ULong.times(other: UShort): ULong

/** Use `ULong.times(other: UInt)` to obtain `ULong`. */
fun ULong.times(other: UInt): ULong

/** Multiplies this value by the other value. */
fun ULong.times(other: ULong): ULong

/** Converts this ULong value to Byte. */
fun ULong.toByte(): Byte

/** Converts this ULong value to Double. */
fun ULong.toDouble(): Double

/** Converts this ULong value to Float. */
fun ULong.toFloat(): Float

/** Converts this ULong value to Int. */
fun ULong.toInt(): Int

/** Converts this ULong value to Long. */
fun ULong.toLong(): Long

/** Converts this ULong value to Short. */
fun ULong.toShort(): Short

/** Returns a string representation of the object. */
fun ULong.toString(): String

/** Converts this ULong value to UByte. */
fun ULong.toUByte(): UByte

/** Converts this ULong value to UInt. */
fun ULong.toUInt(): UInt

/** Returns this value. */
fun ULong.toULong(): ULong

/** Converts this ULong value to UShort. */
fun ULong.toUShort(): UShort

/** Performs a bitwise XOR operation between the two values. */
fun ULong.xor(other: ULong): ULong
