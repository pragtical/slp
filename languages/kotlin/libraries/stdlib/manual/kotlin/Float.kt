package kotlin

/** Represents a single-precision 32-bit IEEE 754 floating point number. */
class Float : Number, Comparable<Float> {
}

/** Use `Float.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-float/-companion/index.html). */
object Float.Companion {
}

/** Use `Float.compareTo(other: Byte)` to obtain `Int`. */
fun Float.compareTo(other: Byte): Int

/** Use `Float.compareTo(other: Short)` to obtain `Int`. */
fun Float.compareTo(other: Short): Int

/** Use `Float.compareTo(other: Int)` to obtain `Int`. */
fun Float.compareTo(other: Int): Int

/** Use `Float.compareTo(other: Long)` to obtain `Int`. */
fun Float.compareTo(other: Long): Int

/** Use `Float.compareTo(other: Float)` to obtain `Int`. */
fun Float.compareTo(other: Float): Int

/** Compares this value with the specified value for order. Returns zero if this value is equal to the specified other value, a negative number if it's less than other, or a positive number if it's greater than other. */
fun Float.compareTo(other: Double): Int

/** Returns this value decremented by one. */
fun Float.dec(): Float

/** Use `Float.div(other: Byte)` to obtain `Float`. */
fun Float.div(other: Byte): Float

/** Use `Float.div(other: Short)` to obtain `Float`. */
fun Float.div(other: Short): Float

/** Use `Float.div(other: Int)` to obtain `Float`. */
fun Float.div(other: Int): Float

/** Use `Float.div(other: Long)` to obtain `Float`. */
fun Float.div(other: Long): Float

/** Use `Float.div(other: Float)` to obtain `Float`. */
fun Float.div(other: Float): Float

/** Divides this value by the other value. */
fun Float.div(other: Double): Double

/** Indicates whether some other object is "equal to" this one. */
fun Float.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Float.hashCode(): Int

/** Returns this value incremented by one. */
fun Float.inc(): Float

/** Use `Float.minus(other: Byte)` to obtain `Float`. */
fun Float.minus(other: Byte): Float

/** Use `Float.minus(other: Short)` to obtain `Float`. */
fun Float.minus(other: Short): Float

/** Use `Float.minus(other: Int)` to obtain `Float`. */
fun Float.minus(other: Int): Float

/** Use `Float.minus(other: Long)` to obtain `Float`. */
fun Float.minus(other: Long): Float

/** Use `Float.minus(other: Float)` to obtain `Float`. */
fun Float.minus(other: Float): Float

/** Subtracts the other value from this value. */
fun Float.minus(other: Double): Double

/** Use `Float.plus(other: Byte)` to obtain `Float`. */
fun Float.plus(other: Byte): Float

/** Use `Float.plus(other: Short)` to obtain `Float`. */
fun Float.plus(other: Short): Float

/** Use `Float.plus(other: Int)` to obtain `Float`. */
fun Float.plus(other: Int): Float

/** Use `Float.plus(other: Long)` to obtain `Float`. */
fun Float.plus(other: Long): Float

/** Use `Float.plus(other: Float)` to obtain `Float`. */
fun Float.plus(other: Float): Float

/** Adds the other value to this value. */
fun Float.plus(other: Double): Double

/** Use `Float.rem(other: Byte)` to obtain `Float`. */
fun Float.rem(other: Byte): Float

/** Use `Float.rem(other: Short)` to obtain `Float`. */
fun Float.rem(other: Short): Float

/** Use `Float.rem(other: Int)` to obtain `Float`. */
fun Float.rem(other: Int): Float

/** Use `Float.rem(other: Long)` to obtain `Float`. */
fun Float.rem(other: Long): Float

/** Use `Float.rem(other: Float)` to obtain `Float`. */
fun Float.rem(other: Float): Float

/** Calculates the remainder of truncating division of this value (dividend) by the other value (divisor). */
fun Float.rem(other: Double): Double

/** Use `Float.times(other: Byte)` to obtain `Float`. */
fun Float.times(other: Byte): Float

/** Use `Float.times(other: Short)` to obtain `Float`. */
fun Float.times(other: Short): Float

/** Use `Float.times(other: Int)` to obtain `Float`. */
fun Float.times(other: Int): Float

/** Use `Float.times(other: Long)` to obtain `Float`. */
fun Float.times(other: Long): Float

/** Use `Float.times(other: Float)` to obtain `Float`. */
fun Float.times(other: Float): Float

/** Multiplies this value by the other value. */
fun Float.times(other: Double): Double

/** Warning since 1.3 */
fun Float.toByte(): Byte

/** Warning since 1.5 */
fun Float.toChar(): Char

/** Converts this Float value to Double. */
fun Float.toDouble(): Double

/** Returns this value. */
fun Float.toFloat(): Float

/** Converts this Float value to Int. */
fun Float.toInt(): Int

/** Converts this Float value to Long. */
fun Float.toLong(): Long

/** Warning since 1.3 */
fun Float.toShort(): Short

/** Returns a string representation of the object. */
fun Float.toString(): String

/** Returns the negative of this value. */
fun Float.unaryMinus(): Float

/** Returns this value. */
fun Float.unaryPlus(): Float

/** Returns true if the argument is a finite floating-point value; returns false otherwise (for NaN and infinity arguments).
 * @see kotlin.isFinite */
fun Float.isFinite(): Boolean

/** Returns true if this value is infinitely large in magnitude.
 * @see kotlin.isInfinite */
fun Float.isInfinite(): Boolean

/** Returns true if the specified number is a Not-a-Number (NaN) value, false otherwise.
 * @see kotlin.isNaN */
fun Float.isNaN(): Boolean

/** Use `Float.mod(other: Float)` to obtain `Float`.
 * @see kotlin.mod */
fun Float.mod(other: Float): Float

/** Use `Float.mod(other: Double)` to obtain `Double`.
 * @see kotlin.mod */
fun Float.mod(other: Double): Double

/** Returns the value of this Float number as a BigDecimal.
 * @see kotlin.toBigDecimal */
fun Float.toBigDecimal(): BigDecimal

/** Returns the value of this Float number as a BigDecimal.
 * @see kotlin.toBigDecimal */
fun Float.toBigDecimal(mathContext: MathContext): BigDecimal

/** Returns a bit representation of the specified floating-point value as Int according to the IEEE 754 floating-point "single format" bit layout.
 * @see kotlin.toBits */
fun Float.toBits(): Int

/** Returns a bit representation of the specified floating-point value as Int according to the IEEE 754 floating-point "single format" bit layout, preserving NaN values exact layout.
 * @see kotlin.toRawBits */
fun Float.toRawBits(): Int

/** Converts this Float value to UInt.
 * @see kotlin.toUInt */
fun Float.toUInt(): UInt

/** Converts this Float value to ULong.
 * @see kotlin.toULong */
fun Float.toULong(): ULong
