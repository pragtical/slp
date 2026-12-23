package kotlin.ranges

/** An iterable range of values of type Char. */
class CharRange {
}

/** Construct `CharRange` with `CharRange(start: Char, endInclusive: Char)`. */
class CharRange(start: Char, endInclusive: Char) {
}

/** Use `CharRange.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-char-range/-companion/index.html). */
object CharRange.Companion {
}

/** Checks whether the specified value belongs to the range. */
fun CharRange.contains(value: Char): Boolean

/** Can throw an exception when it's impossible to represent the value with Char type, for example, when the range includes MAX_VALUE. It's recommended to use 'endInclusive' property that doesn't throw. */
val CharRange.endExclusive: Char

/** The maximum value in the range (inclusive). */
val CharRange.endInclusive: Char

/** Checks if this range is equal to the specified other value. */
fun CharRange.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun CharRange.hashCode(): Int

/** Checks whether the range is empty. */
fun CharRange.isEmpty(): Boolean

/** The minimum value in the range. */
val CharRange.start: Char

/** Returns a string representation of the object. */
fun CharRange.toString(): String

/** Returns true if this range contains the specified element.
 * @see kotlin.ranges.contains */
fun CharRange.contains(element: Char?): Boolean

/** Returns a random element from this range.
 * @see kotlin.ranges.random */
fun CharRange.random(): Char

/** Returns a random element from this range using the specified source of randomness.
 * @see kotlin.ranges.random */
fun CharRange.random(random: Random): Char

/** Returns a random element from this range, or null if this range is empty.
 * @see kotlin.ranges.randomOrNull */
fun CharRange.randomOrNull(): Char?

/** Returns a random element from this range using the specified source of randomness, or null if this range is empty.
 * @see kotlin.ranges.randomOrNull */
fun CharRange.randomOrNull(random: Random): Char?
