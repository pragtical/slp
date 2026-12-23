package kotlin.ranges

/** Returns true if this range contains the specified element.
 * @see kotlin.ranges.contains */
fun ULongRange.contains(element: ULong?): Boolean

/** Use `ULongRange.contains(value: UByte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ULongRange.contains(value: UByte): Boolean

/** Use `ULongRange.contains(value: UInt)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ULongRange.contains(value: UInt): Boolean

/** Checks if the specified value belongs to this range.
 * @see kotlin.ranges.contains */
fun ULongRange.contains(value: UShort): Boolean

/** Returns a random element from this range.
 * @see kotlin.ranges.random */
fun ULongRange.random(): ULong

/** Returns a random element from this range using the specified source of randomness.
 * @see kotlin.ranges.random */
fun ULongRange.random(random: Random): ULong

/** Returns a random element from this range, or null if this range is empty.
 * @see kotlin.ranges.randomOrNull */
fun ULongRange.randomOrNull(): ULong?

/** Returns a random element from this range using the specified source of randomness, or null if this range is empty.
 * @see kotlin.ranges.randomOrNull */
fun ULongRange.randomOrNull(random: Random): ULong?

/** An iterable range of values of type ULong. */
class ULongRange {
}

/** Use `ULongRange.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-u-long-range/-companion/index.html). */
object ULongRange.Companion {
}

/** Checks whether the specified value belongs to the range. */
fun ULongRange.contains(value: ULong): Boolean

/** Can throw an exception when it's impossible to represent the value with ULong type, for example, when the range includes MAX_VALUE. It's recommended to use 'endInclusive' property that doesn't throw. */
val ULongRange.endExclusive: ULong

/** The maximum value in the range (inclusive). */
val ULongRange.endInclusive: ULong

/** Checks if this range is equal to the specified other value. */
fun ULongRange.equals(other: Any?): Boolean

/** Checks if the range is empty. */
fun ULongRange.isEmpty(): Boolean

/** The minimum value in the range. */
val ULongRange.start: ULong

/** Returns a string representation of the object. */
fun ULongRange.toString(): String

/** Construct `ULongRange` with `ULongRange(start: ULong, endInclusive: ULong)`. */
class ULongRange(start: ULong, endInclusive: ULong) {
}
