package kotlin

/** A constant holding the maximum value an instance of Byte can have. */
val Byte.Companion.MAX_VALUE: Byte

/** A constant holding the minimum value an instance of Byte can have. */
val Byte.Companion.MIN_VALUE: Byte

/** The number of bits used to represent an instance of Byte in a binary form. */
val Byte.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of Byte in a binary form. */
val Byte.Companion.SIZE_BYTES: Int

/** The maximum value of a Unicode code point. */
val Char.Companion.MAX_CODE_POINT: Int

/** The maximum value of a Unicode high-surrogate code unit. */
val Char.Companion.MAX_HIGH_SURROGATE: Char

/** The maximum value of a Unicode low-surrogate code unit. */
val Char.Companion.MAX_LOW_SURROGATE: Char

/** Warning since 1.9 */
val Char.Companion.MAX_RADIX: Int

/** The maximum value of a Unicode surrogate code unit. */
val Char.Companion.MAX_SURROGATE: Char

/** The maximum value of a character code unit. */
val Char.Companion.MAX_VALUE: Char

/** The minimum value of a Unicode code point. */
val Char.Companion.MIN_CODE_POINT: Int

/** The minimum value of a Unicode high-surrogate code unit. */
val Char.Companion.MIN_HIGH_SURROGATE: Char

/** The minimum value of a Unicode low-surrogate code unit. */
val Char.Companion.MIN_LOW_SURROGATE: Char

/** Warning since 1.9 */
val Char.Companion.MIN_RADIX: Int

/** The minimum value of a supplementary code point, \u0x10000. */
val Char.Companion.MIN_SUPPLEMENTARY_CODE_POINT: Int

/** The minimum value of a Unicode surrogate code unit. */
val Char.Companion.MIN_SURROGATE: Char

/** The minimum value of a character code unit. */
val Char.Companion.MIN_VALUE: Char

/** The number of bits used to represent a Char in a binary form. */
val Char.Companion.SIZE_BITS: Int

/** The number of bytes used to represent a Char in a binary form. */
val Char.Companion.SIZE_BYTES: Int

/** A constant holding the largest positive finite value of Double. */
val Double.Companion.MAX_VALUE: Double

/** A constant holding the smallest positive nonzero value of Double. */
val Double.Companion.MIN_VALUE: Double

/** A constant holding the "not a number" value of Double. */
val Double.Companion.NaN: Double

/** A constant holding the negative infinity value of Double. */
val Double.Companion.NEGATIVE_INFINITY: Double

/** A constant holding the positive infinity value of Double. */
val Double.Companion.POSITIVE_INFINITY: Double

/** The number of bits used to represent an instance of Double in a binary form. */
val Double.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of Double in a binary form. */
val Double.Companion.SIZE_BYTES: Int

/** A constant holding the largest positive finite value of Float. */
val Float.Companion.MAX_VALUE: Float

/** A constant holding the smallest positive nonzero value of Float. */
val Float.Companion.MIN_VALUE: Float

/** A constant holding the "not a number" value of Float. */
val Float.Companion.NaN: Float

/** A constant holding the negative infinity value of Float. */
val Float.Companion.NEGATIVE_INFINITY: Float

/** A constant holding the positive infinity value of Float. */
val Float.Companion.POSITIVE_INFINITY: Float

/** The number of bits used to represent an instance of Float in a binary form. */
val Float.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of Float in a binary form. */
val Float.Companion.SIZE_BYTES: Int

/** Returns the Double value corresponding to a given bit representation.
 * @see kotlin.fromBits */
fun Double.Companion.fromBits(bits: Long): Double

/** Returns the Float value corresponding to a given bit representation.
 * @see kotlin.fromBits */
fun Float.Companion.fromBits(bits: Int): Float

/** A constant holding the maximum value an instance of Int can have. */
val Int.Companion.MAX_VALUE: Int

/** A constant holding the minimum value an instance of Int can have. */
val Int.Companion.MIN_VALUE: Int

/** The number of bits used to represent an instance of Int in a binary form. */
val Int.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of Int in a binary form. */
val Int.Companion.SIZE_BYTES: Int

/** Returns the current version of the Kotlin standard library. */
val KotlinVersion.Companion.CURRENT: KotlinVersion

/** Maximum value a version component can have, a constant value 255. */
val KotlinVersion.Companion.MAX_COMPONENT_VALUE: Int

/** A constant holding the maximum value an instance of Long can have. */
val Long.Companion.MAX_VALUE: Long

/** A constant holding the minimum value an instance of Long can have. */
val Long.Companion.MIN_VALUE: Long

/** The number of bits used to represent an instance of Long in a binary form. */
val Long.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of Long in a binary form. */
val Long.Companion.SIZE_BYTES: Int

/** Returns an instance that encapsulates the given Throwable as failure. */
fun <T> Result.Companion.failure(exception: Throwable): Result<T>

/** Returns an instance that encapsulates the given value as successful value. */
fun <T> Result.Companion.success(value: T): Result<T>

/** A constant holding the maximum value an instance of Short can have. */
val Short.Companion.MAX_VALUE: Short

/** A constant holding the minimum value an instance of Short can have. */
val Short.Companion.MIN_VALUE: Short

/** The number of bits used to represent an instance of Short in a binary form. */
val Short.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of Short in a binary form. */
val Short.Companion.SIZE_BYTES: Int

/** A constant holding the maximum value an instance of UByte can have. */
val UByte.Companion.MAX_VALUE: UByte

/** A constant holding the minimum value an instance of UByte can have. */
val UByte.Companion.MIN_VALUE: UByte

/** The number of bits used to represent an instance of UByte in a binary form. */
val UByte.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of UByte in a binary form. */
val UByte.Companion.SIZE_BYTES: Int

/** A constant holding the maximum value an instance of UInt can have. */
val UInt.Companion.MAX_VALUE: UInt

/** A constant holding the minimum value an instance of UInt can have. */
val UInt.Companion.MIN_VALUE: UInt

/** The number of bits used to represent an instance of UInt in a binary form. */
val UInt.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of UInt in a binary form. */
val UInt.Companion.SIZE_BYTES: Int

/** A constant holding the maximum value an instance of ULong can have. */
val ULong.Companion.MAX_VALUE: ULong

/** A constant holding the minimum value an instance of ULong can have. */
val ULong.Companion.MIN_VALUE: ULong

/** The number of bits used to represent an instance of ULong in a binary form. */
val ULong.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of ULong in a binary form. */
val ULong.Companion.SIZE_BYTES: Int

/** A constant holding the maximum value an instance of UShort can have. */
val UShort.Companion.MAX_VALUE: UShort

/** A constant holding the minimum value an instance of UShort can have. */
val UShort.Companion.MIN_VALUE: UShort

/** The number of bits used to represent an instance of UShort in a binary form. */
val UShort.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of UShort in a binary form. */
val UShort.Companion.SIZE_BYTES: Int
