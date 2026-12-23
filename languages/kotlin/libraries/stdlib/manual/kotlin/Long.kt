package kotlin

/** Counts the number of consecutive most significant bits that are zero in the binary representation of this Long number.
 * @see kotlin.countLeadingZeroBits */
fun Long.countLeadingZeroBits(): Int

/** Counts the number of set bits in the binary representation of this Long number.
 * @see kotlin.countOneBits */
fun Long.countOneBits(): Int

/** Counts the number of consecutive least significant bits that are zero in the binary representation of this Long number.
 * @see kotlin.countTrailingZeroBits */
fun Long.countTrailingZeroBits(): Int

/** Use `Long.floorDiv(other: Byte)` to obtain `Long`.
 * @see kotlin.floorDiv */
fun Long.floorDiv(other: Byte): Long

/** Use `Long.floorDiv(other: Short)` to obtain `Long`.
 * @see kotlin.floorDiv */
fun Long.floorDiv(other: Short): Long

/** Use `Long.floorDiv(other: Int)` to obtain `Long`.
 * @see kotlin.floorDiv */
fun Long.floorDiv(other: Int): Long

/** Divides this value by the other value, flooring the result to an integer that is closer to negative infinity.
 * @see kotlin.floorDiv */
fun Long.floorDiv(other: Long): Long

/** Represents a 64-bit signed integer. */
class Long : Number, Comparable<Long> {
}

/** Performs a bitwise AND operation between the two values. */
fun Long.and(other: Long): Long

/** Use `Long.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-long/-companion/index.html). */
object Long.Companion {
}

/** Use `Long.compareTo(other: Byte)` to obtain `Int`. */
fun Long.compareTo(other: Byte): Int

/** Use `Long.compareTo(other: Short)` to obtain `Int`. */
fun Long.compareTo(other: Short): Int

/** Use `Long.compareTo(other: Int)` to obtain `Int`. */
fun Long.compareTo(other: Int): Int

/** Use `Long.compareTo(other: Long)` to obtain `Int`. */
fun Long.compareTo(other: Long): Int

/** Use `Long.compareTo(other: Float)` to obtain `Int`. */
fun Long.compareTo(other: Float): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun Long.compareTo(other: Double): Int

/** Returns this value decremented by one. */
fun Long.dec(): Long

/** Use `Long.div(other: Byte)` to obtain `Long`. */
fun Long.div(other: Byte): Long

/** Use `Long.div(other: Short)` to obtain `Long`. */
fun Long.div(other: Short): Long

/** Use `Long.div(other: Int)` to obtain `Long`. */
fun Long.div(other: Int): Long

/** Divides this value by the other value, truncating the result to an integer that is closer to zero. */
fun Long.div(other: Long): Long

/** Use `Long.div(other: Float)` to obtain `Float`. */
fun Long.div(other: Float): Float

/** Divides this value by the other value. */
fun Long.div(other: Double): Double

/** Indicates whether some other object is "equal to" this one. */
fun Long.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Long.hashCode(): Int

/** Returns this value incremented by one. */
fun Long.inc(): Long

/** Inverts the bits in this value. */
fun Long.inv(): Long

/** Use `Long.minus(other: Byte)` to obtain `Long`. */
fun Long.minus(other: Byte): Long

/** Use `Long.minus(other: Short)` to obtain `Long`. */
fun Long.minus(other: Short): Long

/** Use `Long.minus(other: Int)` to obtain `Long`. */
fun Long.minus(other: Int): Long

/** Use `Long.minus(other: Long)` to obtain `Long`. */
fun Long.minus(other: Long): Long

/** Use `Long.minus(other: Float)` to obtain `Float`. */
fun Long.minus(other: Float): Float

/** Subtracts the other value from this value. */
fun Long.minus(other: Double): Double

/** Performs a bitwise OR operation between the two values. */
fun Long.or(other: Long): Long

/** Use `Long.plus(other: Byte)` to obtain `Long`. */
fun Long.plus(other: Byte): Long

/** Use `Long.plus(other: Short)` to obtain `Long`. */
fun Long.plus(other: Short): Long

/** Use `Long.plus(other: Int)` to obtain `Long`. */
fun Long.plus(other: Int): Long

/** Use `Long.plus(other: Long)` to obtain `Long`. */
fun Long.plus(other: Long): Long

/** Use `Long.plus(other: Float)` to obtain `Float`. */
fun Long.plus(other: Float): Float

/** Adds the other value to this value. */
fun Long.plus(other: Double): Double

/** Use `Long.rangeTo(other: Byte)` to obtain `LongRange`. */
fun Long.rangeTo(other: Byte): LongRange

/** Use `Long.rangeTo(other: Short)` to obtain `LongRange`. */
fun Long.rangeTo(other: Short): LongRange

/** Use `Long.rangeTo(other: Int)` to obtain `LongRange`. */
fun Long.rangeTo(other: Int): LongRange

/** Creates a range from this value to the specified other value. */
fun Long.rangeTo(other: Long): LongRange

/** Use `Long.rangeUntil(other: Byte)` to obtain `LongRange`. */
fun Long.rangeUntil(other: Byte): LongRange

/** Use `Long.rangeUntil(other: Short)` to obtain `LongRange`. */
fun Long.rangeUntil(other: Short): LongRange

/** Use `Long.rangeUntil(other: Int)` to obtain `LongRange`. */
fun Long.rangeUntil(other: Int): LongRange

/** Creates a range from this value up to but excluding the specified other value. */
fun Long.rangeUntil(other: Long): LongRange

/** Use `Long.rem(other: Byte)` to obtain `Long`. */
fun Long.rem(other: Byte): Long

/** Use `Long.rem(other: Short)` to obtain `Long`. */
fun Long.rem(other: Short): Long

/** Use `Long.rem(other: Int)` to obtain `Long`. */
fun Long.rem(other: Int): Long

/** Use `Long.rem(other: Long)` to obtain `Long`. */
fun Long.rem(other: Long): Long

/** Use `Long.rem(other: Float)` to obtain `Float`. */
fun Long.rem(other: Float): Float

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun Long.rem(other: Double): Double

/** Shifts this value left by the bitCount number of bits. */
fun Long.shl(bitCount: Int): Long

/** Shifts this value right by the bitCount number of bits, filling the leftmost bits with copies of the sign bit. */
fun Long.shr(bitCount: Int): Long

/** Use `Long.times(other: Byte)` to obtain `Long`. */
fun Long.times(other: Byte): Long

/** Use `Long.times(other: Short)` to obtain `Long`. */
fun Long.times(other: Short): Long

/** Use `Long.times(other: Int)` to obtain `Long`. */
fun Long.times(other: Int): Long

/** Use `Long.times(other: Long)` to obtain `Long`. */
fun Long.times(other: Long): Long

/** Use `Long.times(other: Float)` to obtain `Float`. */
fun Long.times(other: Float): Float

/** Multiplies this value by the other value. */
fun Long.times(other: Double): Double

/** Converts this Long value to Byte. */
fun Long.toByte(): Byte

/** Warning since 1.5 */
fun Long.toChar(): Char

/** Converts this Long value to Double. */
fun Long.toDouble(): Double

/** Converts this Long value to Float. */
fun Long.toFloat(): Float

/** Converts this Long value to Int. */
fun Long.toInt(): Int

/** Returns this value. */
fun Long.toLong(): Long

/** Converts this Long value to Short. */
fun Long.toShort(): Short

/** Returns a string representation of the object. */
fun Long.toString(): String

/** Returns the negative of this value. */
fun Long.unaryMinus(): Long

/** Returns this value. */
fun Long.unaryPlus(): Long

/** Shifts this value right by the bitCount number of bits, filling the leftmost bits with zeros. */
fun Long.ushr(bitCount: Int): Long

/** Performs a bitwise XOR operation between the two values. */
fun Long.xor(other: Long): Long

/** Use `Long.mod(other: Byte)` to obtain `Byte`.
 * @see kotlin.mod */
fun Long.mod(other: Byte): Byte

/** Use `Long.mod(other: Short)` to obtain `Short`.
 * @see kotlin.mod */
fun Long.mod(other: Short): Short

/** Use `Long.mod(other: Int)` to obtain `Int`.
 * @see kotlin.mod */
fun Long.mod(other: Int): Int

/** Calculates the remainder of flooring division of this value (dividend) by the other value (divisor).
 * @see kotlin.mod */
fun Long.mod(other: Long): Long

/** Rotates the binary representation of this Long number left by the specified bitCount number of bits. The most significant bits pushed out from the left side reenter the number as the least significant bits on the right side.
 * @see kotlin.rotateLeft */
fun Long.rotateLeft(bitCount: Int): Long

/** Rotates the binary representation of this Long number right by the specified bitCount number of bits. The least significant bits pushed out from the right side reenter the number as the most significant bits on the left side.
 * @see kotlin.rotateRight */
fun Long.rotateRight(bitCount: Int): Long

/** Returns a number having a single bit set in the position of the most significant set bit of this Long number, or zero, if this number is zero.
 * @see kotlin.takeHighestOneBit */
fun Long.takeHighestOneBit(): Long

/** Returns a number having a single bit set in the position of the least significant set bit of this Long number, or zero, if this number is zero.
 * @see kotlin.takeLowestOneBit */
fun Long.takeLowestOneBit(): Long

/** Returns the value of this Long number as a BigDecimal.
 * @see kotlin.toBigDecimal */
fun Long.toBigDecimal(): BigDecimal

/** Returns the value of this Long number as a BigDecimal.
 * @see kotlin.toBigDecimal */
fun Long.toBigDecimal(mathContext: MathContext): BigDecimal

/** Returns the value of this Long number as a BigInteger.
 * @see kotlin.toBigInteger */
fun Long.toBigInteger(): BigInteger

/** Converts this Long value to UByte.
 * @see kotlin.toUByte */
fun Long.toUByte(): UByte

/** Converts this Long value to UInt.
 * @see kotlin.toUInt */
fun Long.toUInt(): UInt

/** Converts this Long value to ULong.
 * @see kotlin.toULong */
fun Long.toULong(): ULong

/** Converts this Long value to UShort.
 * @see kotlin.toUShort */
fun Long.toUShort(): UShort
