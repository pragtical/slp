package kotlin

/** Counts the number of consecutive most significant bits that are zero in the binary representation of this Short number.
 * @see kotlin.countLeadingZeroBits */
fun Short.countLeadingZeroBits(): Int

/** Counts the number of set bits in the binary representation of this Short number.
 * @see kotlin.countOneBits */
fun Short.countOneBits(): Int

/** Counts the number of consecutive least significant bits that are zero in the binary representation of this Short number.
 * @see kotlin.countTrailingZeroBits */
fun Short.countTrailingZeroBits(): Int

/** Use `Short.floorDiv(other: Byte)` to obtain `Int`.
 * @see kotlin.floorDiv */
fun Short.floorDiv(other: Byte): Int

/** Use `Short.floorDiv(other: Short)` to obtain `Int`.
 * @see kotlin.floorDiv */
fun Short.floorDiv(other: Short): Int

/** Use `Short.floorDiv(other: Int)` to obtain `Int`.
 * @see kotlin.floorDiv */
fun Short.floorDiv(other: Int): Int

/** Use `Short.floorDiv(other: Long)` to obtain `Long`.
 * @see kotlin.floorDiv */
fun Short.floorDiv(other: Long): Long

/** Use `Short.mod(other: Byte)` to obtain `Byte`.
 * @see kotlin.mod */
fun Short.mod(other: Byte): Byte

/** Use `Short.mod(other: Short)` to obtain `Short`.
 * @see kotlin.mod */
fun Short.mod(other: Short): Short

/** Use `Short.mod(other: Int)` to obtain `Int`.
 * @see kotlin.mod */
fun Short.mod(other: Int): Int

/** Use `Short.mod(other: Long)` to obtain `Long`.
 * @see kotlin.mod */
fun Short.mod(other: Long): Long

/** Rotates the binary representation of this Short number left by the specified bitCount number of bits. The most significant bits pushed out from the left side reenter the number as the least significant bits on the right side.
 * @see kotlin.rotateLeft */
fun Short.rotateLeft(bitCount: Int): Short

/** Rotates the binary representation of this Short number right by the specified bitCount number of bits. The least significant bits pushed out from the right side reenter the number as the most significant bits on the left side.
 * @see kotlin.rotateRight */
fun Short.rotateRight(bitCount: Int): Short

/** Represents a 16-bit signed integer. */
class Short : Number, Comparable<Short> {
}

/** Use `Short.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-short/-companion/index.html). */
object Short.Companion {
}

/** Use `Short.compareTo(other: Byte)` to obtain `Int`. */
fun Short.compareTo(other: Byte): Int

/** Use `Short.compareTo(other: Short)` to obtain `Int`. */
fun Short.compareTo(other: Short): Int

/** Use `Short.compareTo(other: Int)` to obtain `Int`. */
fun Short.compareTo(other: Int): Int

/** Use `Short.compareTo(other: Long)` to obtain `Int`. */
fun Short.compareTo(other: Long): Int

/** Use `Short.compareTo(other: Float)` to obtain `Int`. */
fun Short.compareTo(other: Float): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun Short.compareTo(other: Double): Int

/** Returns this value decremented by one. */
fun Short.dec(): Short

/** Use `Short.div(other: Byte)` to obtain `Int`. */
fun Short.div(other: Byte): Int

/** Use `Short.div(other: Short)` to obtain `Int`. */
fun Short.div(other: Short): Int

/** Use `Short.div(other: Int)` to obtain `Int`. */
fun Short.div(other: Int): Int

/** Divides this value by the other value, truncating the result to an integer that is closer to zero. */
fun Short.div(other: Long): Long

/** Use `Short.div(other: Float)` to obtain `Float`. */
fun Short.div(other: Float): Float

/** Divides this value by the other value. */
fun Short.div(other: Double): Double

/** Indicates whether some other object is "equal to" this one. */
fun Short.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Short.hashCode(): Int

/** Returns this value incremented by one. */
fun Short.inc(): Short

/** Use `Short.minus(other: Byte)` to obtain `Int`. */
fun Short.minus(other: Byte): Int

/** Use `Short.minus(other: Short)` to obtain `Int`. */
fun Short.minus(other: Short): Int

/** Use `Short.minus(other: Int)` to obtain `Int`. */
fun Short.minus(other: Int): Int

/** Use `Short.minus(other: Long)` to obtain `Long`. */
fun Short.minus(other: Long): Long

/** Use `Short.minus(other: Float)` to obtain `Float`. */
fun Short.minus(other: Float): Float

/** Subtracts the other value from this value. */
fun Short.minus(other: Double): Double

/** Use `Short.plus(other: Byte)` to obtain `Int`. */
fun Short.plus(other: Byte): Int

/** Use `Short.plus(other: Short)` to obtain `Int`. */
fun Short.plus(other: Short): Int

/** Use `Short.plus(other: Int)` to obtain `Int`. */
fun Short.plus(other: Int): Int

/** Use `Short.plus(other: Long)` to obtain `Long`. */
fun Short.plus(other: Long): Long

/** Use `Short.plus(other: Float)` to obtain `Float`. */
fun Short.plus(other: Float): Float

/** Adds the other value to this value. */
fun Short.plus(other: Double): Double

/** Use `Short.rangeTo(other: Byte)` to obtain `IntRange`. */
fun Short.rangeTo(other: Byte): IntRange

/** Use `Short.rangeTo(other: Short)` to obtain `IntRange`. */
fun Short.rangeTo(other: Short): IntRange

/** Use `Short.rangeTo(other: Int)` to obtain `IntRange`. */
fun Short.rangeTo(other: Int): IntRange

/** Creates a range from this value to the specified other value. */
fun Short.rangeTo(other: Long): LongRange

/** Use `Short.rangeUntil(other: Byte)` to obtain `IntRange`. */
fun Short.rangeUntil(other: Byte): IntRange

/** Use `Short.rangeUntil(other: Short)` to obtain `IntRange`. */
fun Short.rangeUntil(other: Short): IntRange

/** Use `Short.rangeUntil(other: Int)` to obtain `IntRange`. */
fun Short.rangeUntil(other: Int): IntRange

/** Creates a range from this value up to but excluding the specified other value. */
fun Short.rangeUntil(other: Long): LongRange

/** Use `Short.rem(other: Byte)` to obtain `Int`. */
fun Short.rem(other: Byte): Int

/** Use `Short.rem(other: Short)` to obtain `Int`. */
fun Short.rem(other: Short): Int

/** Use `Short.rem(other: Int)` to obtain `Int`. */
fun Short.rem(other: Int): Int

/** Use `Short.rem(other: Long)` to obtain `Long`. */
fun Short.rem(other: Long): Long

/** Use `Short.rem(other: Float)` to obtain `Float`. */
fun Short.rem(other: Float): Float

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun Short.rem(other: Double): Double

/** Use `Short.times(other: Byte)` to obtain `Int`. */
fun Short.times(other: Byte): Int

/** Use `Short.times(other: Short)` to obtain `Int`. */
fun Short.times(other: Short): Int

/** Use `Short.times(other: Int)` to obtain `Int`. */
fun Short.times(other: Int): Int

/** Use `Short.times(other: Long)` to obtain `Long`. */
fun Short.times(other: Long): Long

/** Use `Short.times(other: Float)` to obtain `Float`. */
fun Short.times(other: Float): Float

/** Multiplies this value by the other value. */
fun Short.times(other: Double): Double

/** Converts this Short value to Byte. */
fun Short.toByte(): Byte

/** Warning since 1.5 */
fun Short.toChar(): Char

/** Converts this Short value to Double. */
fun Short.toDouble(): Double

/** Converts this Short value to Float. */
fun Short.toFloat(): Float

/** Converts this Short value to Int. */
fun Short.toInt(): Int

/** Converts this Short value to Long. */
fun Short.toLong(): Long

/** Returns this value. */
fun Short.toShort(): Short

/** Returns a string representation of the object. */
fun Short.toString(): String

/** Returns the negative of this value. */
fun Short.unaryMinus(): Int

/** Returns this value. */
fun Short.unaryPlus(): Int

/** Returns a number having a single bit set in the position of the most significant set bit of this Short number, or zero, if this number is zero.
 * @see kotlin.takeHighestOneBit */
fun Short.takeHighestOneBit(): Short

/** Returns a number having a single bit set in the position of the least significant set bit of this Short number, or zero, if this number is zero.
 * @see kotlin.takeLowestOneBit */
fun Short.takeLowestOneBit(): Short

/** Converts this Short value to UByte.
 * @see kotlin.toUByte */
fun Short.toUByte(): UByte

/** Converts this Short value to UInt.
 * @see kotlin.toUInt */
fun Short.toUInt(): UInt

/** Converts this Short value to ULong.
 * @see kotlin.toULong */
fun Short.toULong(): ULong

/** Converts this Short value to UShort.
 * @see kotlin.toUShort */
fun Short.toUShort(): UShort
