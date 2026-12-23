package kotlin.ranges

/** Returns the first element.
 * @see kotlin.ranges.first */
fun ULongProgression.first(): ULong

/** Returns the first element, or null if the progression is empty.
 * @see kotlin.ranges.firstOrNull */
fun ULongProgression.firstOrNull(): ULong?

/** Returns the last element.
 * @see kotlin.ranges.last */
fun ULongProgression.last(): ULong

/** Returns the last element, or null if the progression is empty.
 * @see kotlin.ranges.lastOrNull */
fun ULongProgression.lastOrNull(): ULong?

/** Returns a progression that goes over the same range in the opposite direction with the same step.
 * @see kotlin.ranges.reversed */
fun ULongProgression.reversed(): ULongProgression

/** Returns a progression that goes over the same range with the given step.
 * @see kotlin.ranges.step */
fun ULongProgression.step(step: Long): ULongProgression

/** An iterable progression of values of type ULong. */
class ULongProgression : Iterable<ULong> {
}

/** Use `ULongProgression.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-u-long-progression/-companion/index.html). */
object ULongProgression.Companion {
}

/** Checks if the progression is equal to the specified other. */
fun ULongProgression.equals(other: Any?): Boolean

/** The first element in the progression. */
val ULongProgression.first: ULong

/** Returns a hash code value for the object. */
fun ULongProgression.hashCode(): Int

/** Checks if the progression is empty. */
fun ULongProgression.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun ULongProgression.iterator(): Iterator<ULong>

/** The last element in the progression. */
val ULongProgression.last: ULong

/** The step of the progression. */
val ULongProgression.step: Long

/** Returns a string representation of the object. */
fun ULongProgression.toString(): String
