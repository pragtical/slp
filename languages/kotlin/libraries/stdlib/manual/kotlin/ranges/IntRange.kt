package kotlin.ranges

/** Use `IntRange.contains(element: Int?)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun IntRange.contains(element: Int?): Boolean

/** Use `IntRange.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun IntRange.contains(value: Byte): Boolean

/** Use `IntRange.contains(value: Long)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun IntRange.contains(value: Long): Boolean

/** Use `IntRange.contains(value: Short)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun IntRange.contains(value: Short): Boolean

/** An iterable range of values of type Int. */
class IntRange {
}

/** Use `IntRange.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-int-range/-companion/index.html). */
object IntRange.Companion {
}

/** Checks whether the specified value belongs to the range. */
fun IntRange.contains(value: Int): Boolean

/** Can throw an exception when it's impossible to represent the value with Int type, for example, when the range includes MAX_VALUE. It's recommended to use 'endInclusive' property that doesn't throw. */
val IntRange.endExclusive: Int

/** The maximum value in the range (inclusive). */
val IntRange.endInclusive: Int

/** Checks if this range is equal to the specified other value. */
fun IntRange.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun IntRange.hashCode(): Int

/** Construct `IntRange` with `IntRange(start: Int, endInclusive: Int)`. */
class IntRange(start: Int, endInclusive: Int) {
}

/** Checks whether the range is empty. */
fun IntRange.isEmpty(): Boolean

/** The minimum value in the range. */
val IntRange.start: Int

/** Returns a string representation of the object. */
fun IntRange.toString(): String

/** Use `IntRange.random()` to obtain `Int`.
 * @see kotlin.ranges.random */
fun IntRange.random(): Int

/** Use `IntRange.random(random: Random)` to obtain `Int`.
 * @see kotlin.ranges.random */
fun IntRange.random(random: Random): Int

/** Use `IntRange.randomOrNull()` to obtain `Int?`.
 * @see kotlin.ranges.randomOrNull */
fun IntRange.randomOrNull(): Int?

/** Use `IntRange.randomOrNull(random: Random)` to obtain `Int?`.
 * @see kotlin.ranges.randomOrNull */
fun IntRange.randomOrNull(random: Random): Int?
