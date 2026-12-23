package kotlin

/** Represents a double-precision 64-bit IEEE 754 floating point number. */
class Double : Number, Comparable<Double> {
}

/** Use `Double.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-double/-companion/index.html). */
object Double.Companion {
}

/** Use `Double.compareTo(other: Byte)` to obtain `Int`. */
fun Double.compareTo(other: Byte): Int

/** Use `Double.compareTo(other: Short)` to obtain `Int`. */
fun Double.compareTo(other: Short): Int

/** Use `Double.compareTo(other: Int)` to obtain `Int`. */
fun Double.compareTo(other: Int): Int

/** Use `Double.compareTo(other: Long)` to obtain `Int`. */
fun Double.compareTo(other: Long): Int

/** Use `Double.compareTo(other: Float)` to obtain `Int`. */
fun Double.compareTo(other: Float): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun Double.compareTo(other: Double): Int

/** Returns this value decremented by one. */
fun Double.dec(): Double

/** Use `Double.div(other: Byte)` to obtain `Double`. */
fun Double.div(other: Byte): Double

/** Use `Double.div(other: Short)` to obtain `Double`. */
fun Double.div(other: Short): Double

/** Use `Double.div(other: Int)` to obtain `Double`. */
fun Double.div(other: Int): Double

/** Use `Double.div(other: Long)` to obtain `Double`. */
fun Double.div(other: Long): Double

/** Use `Double.div(other: Float)` to obtain `Double`. */
fun Double.div(other: Float): Double

/** Divides this value by the other value. */
fun Double.div(other: Double): Double

/** Indicates whether some other object is "equal to" this one. */
fun Double.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Double.hashCode(): Int

/** Returns this value incremented by one. */
fun Double.inc(): Double

/** Use `Double.minus(other: Byte)` to obtain `Double`. */
fun Double.minus(other: Byte): Double

/** Use `Double.minus(other: Short)` to obtain `Double`. */
fun Double.minus(other: Short): Double

/** Use `Double.minus(other: Int)` to obtain `Double`. */
fun Double.minus(other: Int): Double

/** Use `Double.minus(other: Long)` to obtain `Double`. */
fun Double.minus(other: Long): Double

/** Use `Double.minus(other: Float)` to obtain `Double`. */
fun Double.minus(other: Float): Double

/** Subtracts the other value from this value. */
fun Double.minus(other: Double): Double

/** Use `Double.plus(other: Byte)` to obtain `Double`. */
fun Double.plus(other: Byte): Double

/** Use `Double.plus(other: Short)` to obtain `Double`. */
fun Double.plus(other: Short): Double

/** Use `Double.plus(other: Int)` to obtain `Double`. */
fun Double.plus(other: Int): Double

/** Use `Double.plus(other: Long)` to obtain `Double`. */
fun Double.plus(other: Long): Double

/** Use `Double.plus(other: Float)` to obtain `Double`. */
fun Double.plus(other: Float): Double

/** Adds the other value to this value. */
fun Double.plus(other: Double): Double

/** Use `Double.rem(other: Byte)` to obtain `Double`. */
fun Double.rem(other: Byte): Double

/** Use `Double.rem(other: Short)` to obtain `Double`. */
fun Double.rem(other: Short): Double

/** Use `Double.rem(other: Int)` to obtain `Double`. */
fun Double.rem(other: Int): Double

/** Use `Double.rem(other: Long)` to obtain `Double`. */
fun Double.rem(other: Long): Double

/** Use `Double.rem(other: Float)` to obtain `Double`. */
fun Double.rem(other: Float): Double

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun Double.rem(other: Double): Double

/** Use `Double.times(other: Byte)` to obtain `Double`. */
fun Double.times(other: Byte): Double

/** Use `Double.times(other: Short)` to obtain `Double`. */
fun Double.times(other: Short): Double

/** Use `Double.times(other: Int)` to obtain `Double`. */
fun Double.times(other: Int): Double

/** Use `Double.times(other: Long)` to obtain `Double`. */
fun Double.times(other: Long): Double

/** Use `Double.times(other: Float)` to obtain `Double`. */
fun Double.times(other: Float): Double

/** Multiplies this value by the other value. */
fun Double.times(other: Double): Double

/** Warning since 1.3 */
fun Double.toByte(): Byte

/** Warning since 1.5 */
fun Double.toChar(): Char

/** Returns this value. */
fun Double.toDouble(): Double

/** Converts this Double value to Float. */
fun Double.toFloat(): Float

/** Converts this Double value to Int. */
fun Double.toInt(): Int

/** Converts this Double value to Long. */
fun Double.toLong(): Long

/** Warning since 1.3 */
fun Double.toShort(): Short

/** Returns a string representation of the object. */
fun Double.toString(): String

/** Returns the negative of this value. */
fun Double.unaryMinus(): Double

/** Returns this value. */
fun Double.unaryPlus(): Double

/** Use `Double.isFinite()` to obtain `Boolean`.
 * @see kotlin.isFinite */
fun Double.isFinite(): Boolean

/** Use `Double.isInfinite()` to obtain `Boolean`.
 * @see kotlin.isInfinite */
fun Double.isInfinite(): Boolean

/** Use `Double.isNaN()` to obtain `Boolean`.
 * @see kotlin.isNaN */
fun Double.isNaN(): Boolean

/** Use `Double.mod(other: Float)` to obtain `Double`.
 * @see kotlin.mod */
fun Double.mod(other: Float): Double

/** Calculates the remainder of flooring division of this value (dividend) by the other value (divisor).
 * @see kotlin.mod */
fun Double.mod(other: Double): Double

/** Returns the value of this Double number as a BigDecimal.
 * @see kotlin.toBigDecimal */
fun Double.toBigDecimal(): BigDecimal

/** Returns the value of this Double number as a BigDecimal.
 * @see kotlin.toBigDecimal */
fun Double.toBigDecimal(mathContext: MathContext): BigDecimal

/** Returns a bit representation of the specified floating-point value as Long according to the IEEE 754 floating-point "double format" bit layout.
 * @see kotlin.toBits */
fun Double.toBits(): Long

/** Returns a bit representation of the specified floating-point value as Long according to the IEEE 754 floating-point "double format" bit layout, preserving NaN values exact layout.
 * @see kotlin.toRawBits */
fun Double.toRawBits(): Long

/** Converts this Double value to UInt.
 * @see kotlin.toUInt */
fun Double.toUInt(): UInt

/** Converts this Double value to ULong.
 * @see kotlin.toULong */
fun Double.toULong(): ULong
