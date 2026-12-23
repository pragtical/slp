package kotlin

/** Counts the number of consecutive most significant bits that are zero in the binary representation of this Int number.
 * @see kotlin.countLeadingZeroBits */
fun Int.countLeadingZeroBits(): Int

/** Counts the number of set bits in the binary representation of this Int number.
 * @see kotlin.countOneBits */
fun Int.countOneBits(): Int

/** Counts the number of consecutive least significant bits that are zero in the binary representation of this Int number.
 * @see kotlin.countTrailingZeroBits */
fun Int.countTrailingZeroBits(): Int

/** Use `Int.floorDiv(other: Byte)` to obtain `Int`.
 * @see kotlin.floorDiv */
fun Int.floorDiv(other: Byte): Int

/** Use `Int.floorDiv(other: Short)` to obtain `Int`.
 * @see kotlin.floorDiv */
fun Int.floorDiv(other: Short): Int

/** Use `Int.floorDiv(other: Int)` to obtain `Int`.
 * @see kotlin.floorDiv */
fun Int.floorDiv(other: Int): Int

/** Use `Int.floorDiv(other: Long)` to obtain `Long`.
 * @see kotlin.floorDiv */
fun Int.floorDiv(other: Long): Long

/** Represents a 32-bit signed integer. */
class Int : Number, Comparable<Int> {
}

/** Performs a bitwise AND operation between the two values. */
fun Int.and(other: Int): Int

/** Use `Int.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-int/-companion/index.html). */
object Int.Companion {
}

/** Use `Int.compareTo(other: Byte)` to obtain `Int`. */
fun Int.compareTo(other: Byte): Int

/** Use `Int.compareTo(other: Short)` to obtain `Int`. */
fun Int.compareTo(other: Short): Int

/** Use `Int.compareTo(other: Int)` to obtain `Int`. */
fun Int.compareTo(other: Int): Int

/** Use `Int.compareTo(other: Long)` to obtain `Int`. */
fun Int.compareTo(other: Long): Int

/** Use `Int.compareTo(other: Float)` to obtain `Int`. */
fun Int.compareTo(other: Float): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun Int.compareTo(other: Double): Int

/** Returns this value decremented by one. */
fun Int.dec(): Int

/** Use `Int.div(other: Byte)` to obtain `Int`. */
fun Int.div(other: Byte): Int

/** Use `Int.div(other: Short)` to obtain `Int`. */
fun Int.div(other: Short): Int

/** Use `Int.div(other: Int)` to obtain `Int`. */
fun Int.div(other: Int): Int

/** Divides this value by the other value, truncating the result to an integer that is closer to zero. */
fun Int.div(other: Long): Long

/** Use `Int.div(other: Float)` to obtain `Float`. */
fun Int.div(other: Float): Float

/** Divides this value by the other value. */
fun Int.div(other: Double): Double

/** Indicates whether some other object is "equal to" this one. */
fun Int.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Int.hashCode(): Int

/** Returns this value incremented by one. */
fun Int.inc(): Int

/** Inverts the bits in this value. */
fun Int.inv(): Int

/** Use `Int.minus(other: Byte)` to obtain `Int`. */
fun Int.minus(other: Byte): Int

/** Use `Int.minus(other: Short)` to obtain `Int`. */
fun Int.minus(other: Short): Int

/** Use `Int.minus(other: Int)` to obtain `Int`. */
fun Int.minus(other: Int): Int

/** Use `Int.minus(other: Long)` to obtain `Long`. */
fun Int.minus(other: Long): Long

/** Use `Int.minus(other: Float)` to obtain `Float`. */
fun Int.minus(other: Float): Float

/** Subtracts the other value from this value. */
fun Int.minus(other: Double): Double

/** Performs a bitwise OR operation between the two values. */
fun Int.or(other: Int): Int

/** Use `Int.plus(other: Byte)` to obtain `Int`. */
fun Int.plus(other: Byte): Int

/** Use `Int.plus(other: Short)` to obtain `Int`. */
fun Int.plus(other: Short): Int

/** Use `Int.plus(other: Int)` to obtain `Int`. */
fun Int.plus(other: Int): Int

/** Use `Int.plus(other: Long)` to obtain `Long`. */
fun Int.plus(other: Long): Long

/** Use `Int.plus(other: Float)` to obtain `Float`. */
fun Int.plus(other: Float): Float

/** Adds the other value to this value. */
fun Int.plus(other: Double): Double

/** Use `Int.rangeTo(other: Byte)` to obtain `IntRange`. */
fun Int.rangeTo(other: Byte): IntRange

/** Use `Int.rangeTo(other: Short)` to obtain `IntRange`. */
fun Int.rangeTo(other: Short): IntRange

/** Use `Int.rangeTo(other: Int)` to obtain `IntRange`. */
fun Int.rangeTo(other: Int): IntRange

/** Creates a range from this value to the specified other value. */
fun Int.rangeTo(other: Long): LongRange

/** Use `Int.rangeUntil(other: Byte)` to obtain `IntRange`. */
fun Int.rangeUntil(other: Byte): IntRange

/** Use `Int.rangeUntil(other: Short)` to obtain `IntRange`. */
fun Int.rangeUntil(other: Short): IntRange

/** Use `Int.rangeUntil(other: Int)` to obtain `IntRange`. */
fun Int.rangeUntil(other: Int): IntRange

/** Creates a range from this value up to but excluding the specified other value. */
fun Int.rangeUntil(other: Long): LongRange

/** Use `Int.rem(other: Byte)` to obtain `Int`. */
fun Int.rem(other: Byte): Int

/** Use `Int.rem(other: Short)` to obtain `Int`. */
fun Int.rem(other: Short): Int

/** Use `Int.rem(other: Int)` to obtain `Int`. */
fun Int.rem(other: Int): Int

/** Use `Int.rem(other: Long)` to obtain `Long`. */
fun Int.rem(other: Long): Long

/** Use `Int.rem(other: Float)` to obtain `Float`. */
fun Int.rem(other: Float): Float

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun Int.rem(other: Double): Double

/** Shifts this value left by the bitCount number of bits. */
fun Int.shl(bitCount: Int): Int

/** Shifts this value right by the bitCount number of bits, filling the leftmost bits with copies of the sign bit. */
fun Int.shr(bitCount: Int): Int

/** Use `Int.times(other: Byte)` to obtain `Int`. */
fun Int.times(other: Byte): Int

/** Use `Int.times(other: Short)` to obtain `Int`. */
fun Int.times(other: Short): Int

/** Use `Int.times(other: Int)` to obtain `Int`. */
fun Int.times(other: Int): Int

/** Use `Int.times(other: Long)` to obtain `Long`. */
fun Int.times(other: Long): Long

/** Use `Int.times(other: Float)` to obtain `Float`. */
fun Int.times(other: Float): Float

/** Multiplies this value by the other value. */
fun Int.times(other: Double): Double

/** Converts this Int value to Byte. */
fun Int.toByte(): Byte

/** Converts this Int value to Char. */
fun Int.toChar(): Char

/** Converts this Int value to Double. */
fun Int.toDouble(): Double

/** Converts this Int value to Float. */
fun Int.toFloat(): Float

/** Returns this value. */
fun Int.toInt(): Int

/** Converts this Int value to Long. */
fun Int.toLong(): Long

/** Converts this Int value to Short. */
fun Int.toShort(): Short

/** Returns a string representation of the object. */
fun Int.toString(): String

/** Returns the negative of this value. */
fun Int.unaryMinus(): Int

/** Returns this value. */
fun Int.unaryPlus(): Int

/** Shifts this value right by the bitCount number of bits, filling the leftmost bits with zeros. */
fun Int.ushr(bitCount: Int): Int

/** Performs a bitwise XOR operation between the two values. */
fun Int.xor(other: Int): Int

/** Use `Int.mod(other: Byte)` to obtain `Byte`.
 * @see kotlin.mod */
fun Int.mod(other: Byte): Byte

/** Use `Int.mod(other: Short)` to obtain `Short`.
 * @see kotlin.mod */
fun Int.mod(other: Short): Short

/** Use `Int.mod(other: Int)` to obtain `Int`.
 * @see kotlin.mod */
fun Int.mod(other: Int): Int

/** Use `Int.mod(other: Long)` to obtain `Long`.
 * @see kotlin.mod */
fun Int.mod(other: Long): Long

/** Rotates the binary representation of this Int number left by the specified bitCount number of bits. The most significant bits pushed out from the left side reenter the number as the least significant bits on the right side.
 * @see kotlin.rotateLeft */
fun Int.rotateLeft(bitCount: Int): Int

/** Rotates the binary representation of this Int number right by the specified bitCount number of bits. The least significant bits pushed out from the right side reenter the number as the most significant bits on the left side.
 * @see kotlin.rotateRight */
fun Int.rotateRight(bitCount: Int): Int

/** Returns a number having a single bit set in the position of the most significant set bit of this Int number, or zero, if this number is zero.
 * @see kotlin.takeHighestOneBit */
fun Int.takeHighestOneBit(): Int

/** Returns a number having a single bit set in the position of the least significant set bit of this Int number, or zero, if this number is zero.
 * @see kotlin.takeLowestOneBit */
fun Int.takeLowestOneBit(): Int

/** Returns the value of this Int number as a BigDecimal.
 * @see kotlin.toBigDecimal */
fun Int.toBigDecimal(): BigDecimal

/** Returns the value of this Int number as a BigDecimal.
 * @see kotlin.toBigDecimal */
fun Int.toBigDecimal(mathContext: MathContext): BigDecimal

/** Returns the value of this Int number as a BigInteger.
 * @see kotlin.toBigInteger */
fun Int.toBigInteger(): BigInteger

/** Converts this Int value to UByte.
 * @see kotlin.toUByte */
fun Int.toUByte(): UByte

/** Converts this Int value to UInt.
 * @see kotlin.toUInt */
fun Int.toUInt(): UInt

/** Converts this Int value to ULong.
 * @see kotlin.toULong */
fun Int.toULong(): ULong

/** Converts this Int value to UShort.
 * @see kotlin.toUShort */
fun Int.toUShort(): UShort
