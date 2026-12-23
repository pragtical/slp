package kotlin.ranges

/** Use `UIntRange.contains(element: UInt?)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun UIntRange.contains(element: UInt?): Boolean

/** Use `UIntRange.contains(value: UByte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun UIntRange.contains(value: UByte): Boolean

/** Use `UIntRange.contains(value: ULong)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun UIntRange.contains(value: ULong): Boolean

/** Use `UIntRange.contains(value: UShort)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun UIntRange.contains(value: UShort): Boolean

/** Use `UIntRange.random()` to obtain `UInt`.
 * @see kotlin.ranges.random */
fun UIntRange.random(): UInt

/** Use `UIntRange.random(random: Random)` to obtain `UInt`.
 * @see kotlin.ranges.random */
fun UIntRange.random(random: Random): UInt

/** Use `UIntRange.randomOrNull()` to obtain `UInt?`.
 * @see kotlin.ranges.randomOrNull */
fun UIntRange.randomOrNull(): UInt?

/** Use `UIntRange.randomOrNull(random: Random)` to obtain `UInt?`.
 * @see kotlin.ranges.randomOrNull */
fun UIntRange.randomOrNull(random: Random): UInt?

/** An iterable range of values of type UInt. */
class UIntRange {
}

/** Use `UIntRange.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-u-int-range/-companion/index.html). */
object UIntRange.Companion {
}

/** Checks whether the specified value belongs to the range. */
fun UIntRange.contains(value: UInt): Boolean

/** Can throw an exception when it's impossible to represent the value with UInt type, for example, when the range includes MAX_VALUE. It's recommended to use 'endInclusive' property that doesn't throw. */
val UIntRange.endExclusive: UInt

/** The maximum value in the range (inclusive). */
val UIntRange.endInclusive: UInt

/** Checks if this range is equal to the specified other value. */
fun UIntRange.equals(other: Any?): Boolean

/** Checks if the range is empty. */
fun UIntRange.isEmpty(): Boolean

/** The minimum value in the range. */
val UIntRange.start: UInt

/** Returns a string representation of the object. */
fun UIntRange.toString(): String

/** Construct `UIntRange` with `UIntRange(start: UInt, endInclusive: UInt)`. */
class UIntRange(start: UInt, endInclusive: UInt) {
}
