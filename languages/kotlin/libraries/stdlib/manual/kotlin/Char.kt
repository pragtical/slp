package kotlin

/** Represents a 16-bit Unicode character. */
class Char : Comparable<Char> {
}

/** Construct `Char` with `Char(code: UShort)`. */
class Char(code: UShort) {
}

/** Use `Char.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-char/-companion/index.html). */
object Char.Companion {
}

/** Compares this value with the specified value for order. */
fun Char.compareTo(other: Char): Int

/** Returns this value decremented by one. */
fun Char.dec(): Char

/** Indicates whether some other object is "equal to" this one. */
fun Char.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Char.hashCode(): Int

/** Returns this value incremented by one. */
fun Char.inc(): Char

/** Subtracts the other Char value from this value resulting an Int. */
fun Char.minus(other: Char): Int

/** Subtracts the other Int value from this value resulting a Char. */
fun Char.minus(other: Int): Char

/** Adds the other Int value to this value resulting a Char. */
fun Char.plus(other: Int): Char

/** Creates a range from this value to the specified other value. */
fun Char.rangeTo(other: Char): CharRange

/** Creates a range from this value up to but excluding the specified other value. */
fun Char.rangeUntil(other: Char): CharRange

/** Warning since 1.5 */
fun Char.toByte(): Byte

/** Returns the value of this character as a Char. */
fun Char.toChar(): Char

/** Warning since 1.5 */
fun Char.toDouble(): Double

/** Warning since 1.5 */
fun Char.toFloat(): Float

/** Warning since 1.5 */
fun Char.toInt(): Int

/** Warning since 1.5 */
fun Char.toLong(): Long

/** Warning since 1.5 */
fun Char.toShort(): Short

/** Returns a string representation of the object. */
fun Char.toString(): String

/** Returns the code of this Char.
 * @see kotlin.code */
val Char.code: Int
