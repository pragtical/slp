package kotlin

/** Counts the number of consecutive most significant bits that are zero in the binary representation of this UShort number.
 * @see kotlin.countLeadingZeroBits */
fun UShort.countLeadingZeroBits(): Int

/** Counts the number of set bits in the binary representation of this UShort number.
 * @see kotlin.countOneBits */
fun UShort.countOneBits(): Int

/** Counts the number of consecutive least significant bits that are zero in the binary representation of this UShort number.
 * @see kotlin.countTrailingZeroBits */
fun UShort.countTrailingZeroBits(): Int

/** Rotates the binary representation of this UShort number left by the specified bitCount number of bits. The most significant bits pushed out from the left side reenter the number as the least significant bits on the right side.
 * @see kotlin.rotateLeft */
fun UShort.rotateLeft(bitCount: Int): UShort

/** Rotates the binary representation of this UShort number right by the specified bitCount number of bits. The least significant bits pushed out from the right side reenter the number as the most significant bits on the left side.
 * @see kotlin.rotateRight */
fun UShort.rotateRight(bitCount: Int): UShort

/** Returns a number having a single bit set in the position of the most significant set bit of this UShort number, or zero, if this number is zero.
 * @see kotlin.takeHighestOneBit */
fun UShort.takeHighestOneBit(): UShort

/** Returns a number having a single bit set in the position of the least significant set bit of this UShort number, or zero, if this number is zero.
 * @see kotlin.takeLowestOneBit */
fun UShort.takeLowestOneBit(): UShort

/** Use `UShort` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-short/index.html). */
class UShort : Comparable<UShort> {
}

/** Performs a bitwise AND operation between the two values. */
fun UShort.and(other: UShort): UShort

/** Use `UShort.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-short/-companion/index.html). */
object UShort.Companion {
}

/** Use `UShort.compareTo(other: UByte)` to obtain `Int`. */
fun UShort.compareTo(other: UByte): Int

/** Use `UShort.compareTo(other: UShort)` to obtain `Int`. */
fun UShort.compareTo(other: UShort): Int

/** Use `UShort.compareTo(other: UInt)` to obtain `Int`. */
fun UShort.compareTo(other: UInt): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun UShort.compareTo(other: ULong): Int

/** Returns this value decremented by one. */
fun UShort.dec(): UShort

/** Use `UShort.div(other: UByte)` to obtain `UInt`. */
fun UShort.div(other: UByte): UInt

/** Use `UShort.div(other: UShort)` to obtain `UInt`. */
fun UShort.div(other: UShort): UInt

/** Use `UShort.div(other: UInt)` to obtain `UInt`. */
fun UShort.div(other: UInt): UInt

/** Divides this value by the other value, truncating the result to an integer that is closer to zero. */
fun UShort.div(other: ULong): ULong

/** Use `UShort.floorDiv(other: UByte)` to obtain `UInt`. */
fun UShort.floorDiv(other: UByte): UInt

/** Use `UShort.floorDiv(other: UShort)` to obtain `UInt`. */
fun UShort.floorDiv(other: UShort): UInt

/** Use `UShort.floorDiv(other: UInt)` to obtain `UInt`. */
fun UShort.floorDiv(other: UInt): UInt

/** Divides this value by the other value, flooring the result to an integer that is closer to negative infinity. */
fun UShort.floorDiv(other: ULong): ULong

/** Returns this value incremented by one. */
fun UShort.inc(): UShort

/** Inverts the bits in this value. */
fun UShort.inv(): UShort

/** Use `UShort.minus(other: UByte)` to obtain `UInt`. */
fun UShort.minus(other: UByte): UInt

/** Use `UShort.minus(other: UShort)` to obtain `UInt`. */
fun UShort.minus(other: UShort): UInt

/** Use `UShort.minus(other: UInt)` to obtain `UInt`. */
fun UShort.minus(other: UInt): UInt

/** Subtracts the other value from this value. */
fun UShort.minus(other: ULong): ULong

/** Use `UShort.mod(other: UByte)` to obtain `UByte`. */
fun UShort.mod(other: UByte): UByte

/** Use `UShort.mod(other: UShort)` to obtain `UShort`. */
fun UShort.mod(other: UShort): UShort

/** Use `UShort.mod(other: UInt)` to obtain `UInt`. */
fun UShort.mod(other: UInt): UInt

/** Calculates the remainder of flooring division of this value (dividend) by the other value (divisor). */
fun UShort.mod(other: ULong): ULong

/** Performs a bitwise OR operation between the two values. */
fun UShort.or(other: UShort): UShort

/** Use `UShort.plus(other: UByte)` to obtain `UInt`. */
fun UShort.plus(other: UByte): UInt

/** Use `UShort.plus(other: UShort)` to obtain `UInt`. */
fun UShort.plus(other: UShort): UInt

/** Use `UShort.plus(other: UInt)` to obtain `UInt`. */
fun UShort.plus(other: UInt): UInt

/** Adds the other value to this value. */
fun UShort.plus(other: ULong): ULong

/** Creates a range from this value to the specified other value. */
fun UShort.rangeTo(other: UShort): UIntRange

/** Creates a range from this value up to but excluding the specified other value. */
fun UShort.rangeUntil(other: UShort): UIntRange

/** Use `UShort.rem(other: UByte)` to obtain `UInt`. */
fun UShort.rem(other: UByte): UInt

/** Use `UShort.rem(other: UShort)` to obtain `UInt`. */
fun UShort.rem(other: UShort): UInt

/** Use `UShort.rem(other: UInt)` to obtain `UInt`. */
fun UShort.rem(other: UInt): UInt

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun UShort.rem(other: ULong): ULong

/** Use `UShort.times(other: UByte)` to obtain `UInt`. */
fun UShort.times(other: UByte): UInt

/** Use `UShort.times(other: UShort)` to obtain `UInt`. */
fun UShort.times(other: UShort): UInt

/** Use `UShort.times(other: UInt)` to obtain `UInt`. */
fun UShort.times(other: UInt): UInt

/** Multiplies this value by the other value. */
fun UShort.times(other: ULong): ULong

/** Converts this UShort value to Byte. */
fun UShort.toByte(): Byte

/** Converts this UShort value to Double. */
fun UShort.toDouble(): Double

/** Converts this UShort value to Float. */
fun UShort.toFloat(): Float

/** Converts this UShort value to Int. */
fun UShort.toInt(): Int

/** Converts this UShort value to Long. */
fun UShort.toLong(): Long

/** Converts this UShort value to Short. */
fun UShort.toShort(): Short

/** Returns a string representation of the object. */
fun UShort.toString(): String

/** Converts this UShort value to UByte. */
fun UShort.toUByte(): UByte

/** Converts this UShort value to UInt. */
fun UShort.toUInt(): UInt

/** Converts this UShort value to ULong. */
fun UShort.toULong(): ULong

/** Returns this value. */
fun UShort.toUShort(): UShort

/** Performs a bitwise XOR operation between the two values. */
fun UShort.xor(other: UShort): UShort
