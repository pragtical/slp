package kotlin.ranges

/** Use `LongRange.contains(element: Long?)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun LongRange.contains(element: Long?): Boolean

/** Use `LongRange.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun LongRange.contains(value: Byte): Boolean

/** Use `LongRange.contains(value: Int)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun LongRange.contains(value: Int): Boolean

/** Checks if the specified value belongs to this range.
 * @see kotlin.ranges.contains */
fun LongRange.contains(value: Short): Boolean

/** An iterable range of values of type Long. */
class LongRange {
}

/** Use `LongRange.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-long-range/-companion/index.html). */
object LongRange.Companion {
}

/** Checks whether the specified value belongs to the range. */
fun LongRange.contains(value: Long): Boolean

/** Can throw an exception when it's impossible to represent the value with Long type, for example, when the range includes MAX_VALUE. It's recommended to use 'endInclusive' property that doesn't throw. */
val LongRange.endExclusive: Long

/** The maximum value in the range (inclusive). */
val LongRange.endInclusive: Long

/** Checks if this range is equal to the specified other value. */
fun LongRange.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun LongRange.hashCode(): Int

/** Checks whether the range is empty. */
fun LongRange.isEmpty(): Boolean

/** Construct `LongRange` with `LongRange(start: Long, endInclusive: Long)`. */
class LongRange(start: Long, endInclusive: Long) {
}

/** The minimum value in the range. */
val LongRange.start: Long

/** Returns a string representation of the object. */
fun LongRange.toString(): String

/** Use `LongRange.random()` to obtain `Long`.
 * @see kotlin.ranges.random */
fun LongRange.random(): Long

/** Use `LongRange.random(random: Random)` to obtain `Long`.
 * @see kotlin.ranges.random */
fun LongRange.random(random: Random): Long

/** Use `LongRange.randomOrNull()` to obtain `Long?`.
 * @see kotlin.ranges.randomOrNull */
fun LongRange.randomOrNull(): Long?

/** Use `LongRange.randomOrNull(random: Random)` to obtain `Long?`.
 * @see kotlin.ranges.randomOrNull */
fun LongRange.randomOrNull(random: Random): Long?
