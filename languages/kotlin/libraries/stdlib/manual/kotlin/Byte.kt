package kotlin

/** Represents a 8-bit signed integer. */
class Byte : Number, Comparable<Byte> {
}

/** Use `Byte.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-byte/-companion/index.html). */
object Byte.Companion {
}

/** Use `Byte.compareTo(other: Byte)` to obtain `Int`. */
fun Byte.compareTo(other: Byte): Int

/** Use `Byte.compareTo(other: Short)` to obtain `Int`. */
fun Byte.compareTo(other: Short): Int

/** Use `Byte.compareTo(other: Int)` to obtain `Int`. */
fun Byte.compareTo(other: Int): Int

/** Use `Byte.compareTo(other: Long)` to obtain `Int`. */
fun Byte.compareTo(other: Long): Int

/** Use `Byte.compareTo(other: Float)` to obtain `Int`. */
fun Byte.compareTo(other: Float): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun Byte.compareTo(other: Double): Int

/** Returns this value decremented by one. */
fun Byte.dec(): Byte

/** Use `Byte.div(other: Byte)` to obtain `Int`. */
fun Byte.div(other: Byte): Int

/** Use `Byte.div(other: Short)` to obtain `Int`. */
fun Byte.div(other: Short): Int

/** Use `Byte.div(other: Int)` to obtain `Int`. */
fun Byte.div(other: Int): Int

/** Divides this value by the other value, truncating the result to an integer that is closer to zero. */
fun Byte.div(other: Long): Long

/** Use `Byte.div(other: Float)` to obtain `Float`. */
fun Byte.div(other: Float): Float

/** Divides this value by the other value. */
fun Byte.div(other: Double): Double

/** Indicates whether some other object is "equal to" this one. */
fun Byte.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Byte.hashCode(): Int

/** Returns this value incremented by one. */
fun Byte.inc(): Byte

/** Use `Byte.minus(other: Byte)` to obtain `Int`. */
fun Byte.minus(other: Byte): Int

/** Use `Byte.minus(other: Short)` to obtain `Int`. */
fun Byte.minus(other: Short): Int

/** Use `Byte.minus(other: Int)` to obtain `Int`. */
fun Byte.minus(other: Int): Int

/** Use `Byte.minus(other: Long)` to obtain `Long`. */
fun Byte.minus(other: Long): Long

/** Use `Byte.minus(other: Float)` to obtain `Float`. */
fun Byte.minus(other: Float): Float

/** Subtracts the other value from this value. */
fun Byte.minus(other: Double): Double

/** Use `Byte.plus(other: Byte)` to obtain `Int`. */
fun Byte.plus(other: Byte): Int

/** Use `Byte.plus(other: Short)` to obtain `Int`. */
fun Byte.plus(other: Short): Int

/** Use `Byte.plus(other: Int)` to obtain `Int`. */
fun Byte.plus(other: Int): Int

/** Use `Byte.plus(other: Long)` to obtain `Long`. */
fun Byte.plus(other: Long): Long

/** Use `Byte.plus(other: Float)` to obtain `Float`. */
fun Byte.plus(other: Float): Float

/** Adds the other value to this value. */
fun Byte.plus(other: Double): Double

/** Use `Byte.rangeTo(other: Byte)` to obtain `IntRange`. */
fun Byte.rangeTo(other: Byte): IntRange

/** Use `Byte.rangeTo(other: Short)` to obtain `IntRange`. */
fun Byte.rangeTo(other: Short): IntRange

/** Use `Byte.rangeTo(other: Int)` to obtain `IntRange`. */
fun Byte.rangeTo(other: Int): IntRange

/** Creates a range from this value to the specified other value. */
fun Byte.rangeTo(other: Long): LongRange

/** Use `Byte.rangeUntil(other: Byte)` to obtain `IntRange`. */
fun Byte.rangeUntil(other: Byte): IntRange

/** Use `Byte.rangeUntil(other: Short)` to obtain `IntRange`. */
fun Byte.rangeUntil(other: Short): IntRange

/** Use `Byte.rangeUntil(other: Int)` to obtain `IntRange`. */
fun Byte.rangeUntil(other: Int): IntRange

/** Creates a range from this value up to but excluding the specified other value. */
fun Byte.rangeUntil(other: Long): LongRange

/** Use `Byte.rem(other: Byte)` to obtain `Int`. */
fun Byte.rem(other: Byte): Int

/** Use `Byte.rem(other: Short)` to obtain `Int`. */
fun Byte.rem(other: Short): Int

/** Use `Byte.rem(other: Int)` to obtain `Int`. */
fun Byte.rem(other: Int): Int

/** Use `Byte.rem(other: Long)` to obtain `Long`. */
fun Byte.rem(other: Long): Long

/** Use `Byte.rem(other: Float)` to obtain `Float`. */
fun Byte.rem(other: Float): Float

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun Byte.rem(other: Double): Double

/** Use `Byte.times(other: Byte)` to obtain `Int`. */
fun Byte.times(other: Byte): Int

/** Use `Byte.times(other: Short)` to obtain `Int`. */
fun Byte.times(other: Short): Int

/** Use `Byte.times(other: Int)` to obtain `Int`. */
fun Byte.times(other: Int): Int

/** Use `Byte.times(other: Long)` to obtain `Long`. */
fun Byte.times(other: Long): Long

/** Use `Byte.times(other: Float)` to obtain `Float`. */
fun Byte.times(other: Float): Float

/** Multiplies this value by the other value. */
fun Byte.times(other: Double): Double

/** Returns this value. */
fun Byte.toByte(): Byte

/** Warning since 1.5 */
fun Byte.toChar(): Char

/** Converts this Byte value to Double. */
fun Byte.toDouble(): Double

/** Converts this Byte value to Float. */
fun Byte.toFloat(): Float

/** Converts this Byte value to Int. */
fun Byte.toInt(): Int

/** Converts this Byte value to Long. */
fun Byte.toLong(): Long

/** Converts this Byte value to Short. */
fun Byte.toShort(): Short

/** Returns a string representation of the object. */
fun Byte.toString(): String

/** Returns the negative of this value. */
fun Byte.unaryMinus(): Int

/** Returns this value. */
fun Byte.unaryPlus(): Int

/** Counts the number of consecutive most significant bits that are zero in the binary representation of this Byte number.
 * @see kotlin.countLeadingZeroBits */
fun Byte.countLeadingZeroBits(): Int

/** Counts the number of set bits in the binary representation of this Byte number.
 * @see kotlin.countOneBits */
fun Byte.countOneBits(): Int

/** Counts the number of consecutive least significant bits that are zero in the binary representation of this Byte number.
 * @see kotlin.countTrailingZeroBits */
fun Byte.countTrailingZeroBits(): Int

/** Use `Byte.floorDiv(other: Byte)` to obtain `Int`.
 * @see kotlin.floorDiv */
fun Byte.floorDiv(other: Byte): Int

/** Use `Byte.floorDiv(other: Short)` to obtain `Int`.
 * @see kotlin.floorDiv */
fun Byte.floorDiv(other: Short): Int

/** Use `Byte.floorDiv(other: Int)` to obtain `Int`.
 * @see kotlin.floorDiv */
fun Byte.floorDiv(other: Int): Int

/** Use `Byte.floorDiv(other: Long)` to obtain `Long`.
 * @see kotlin.floorDiv */
fun Byte.floorDiv(other: Long): Long

/** Use `Byte.mod(other: Byte)` to obtain `Byte`.
 * @see kotlin.mod */
fun Byte.mod(other: Byte): Byte

/** Use `Byte.mod(other: Short)` to obtain `Short`.
 * @see kotlin.mod */
fun Byte.mod(other: Short): Short

/** Use `Byte.mod(other: Int)` to obtain `Int`.
 * @see kotlin.mod */
fun Byte.mod(other: Int): Int

/** Use `Byte.mod(other: Long)` to obtain `Long`.
 * @see kotlin.mod */
fun Byte.mod(other: Long): Long

/** Rotates the binary representation of this Byte number left by the specified bitCount number of bits. The most significant bits pushed out from the left side reenter the number as the least significant bits on the right side.
 * @see kotlin.rotateLeft */
fun Byte.rotateLeft(bitCount: Int): Byte

/** Rotates the binary representation of this Byte number right by the specified bitCount number of bits. The least significant bits pushed out from the right side reenter the number as the most significant bits on the left side.
 * @see kotlin.rotateRight */
fun Byte.rotateRight(bitCount: Int): Byte

/** Returns a number having a single bit set in the position of the most significant set bit of this Byte number, or zero, if this number is zero.
 * @see kotlin.takeHighestOneBit */
fun Byte.takeHighestOneBit(): Byte

/** Returns a number having a single bit set in the position of the least significant set bit of this Byte number, or zero, if this number is zero.
 * @see kotlin.takeLowestOneBit */
fun Byte.takeLowestOneBit(): Byte

/** Converts this Byte value to UByte.
 * @see kotlin.toUByte */
fun Byte.toUByte(): UByte

/** Converts this Byte value to UInt.
 * @see kotlin.toUInt */
fun Byte.toUInt(): UInt

/** Converts this Byte value to ULong.
 * @see kotlin.toULong */
fun Byte.toULong(): ULong

/** Converts this Byte value to UShort.
 * @see kotlin.toUShort */
fun Byte.toUShort(): UShort
