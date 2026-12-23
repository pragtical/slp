package kotlin.ranges

/** Use `LongProgression.first()` to obtain `Long`.
 * @see kotlin.ranges.first */
fun LongProgression.first(): Long

/** Use `LongProgression.firstOrNull()` to obtain `Long?`.
 * @see kotlin.ranges.firstOrNull */
fun LongProgression.firstOrNull(): Long?

/** Use `LongProgression.last()` to obtain `Long`.
 * @see kotlin.ranges.last */
fun LongProgression.last(): Long

/** Use `LongProgression.lastOrNull()` to obtain `Long?`.
 * @see kotlin.ranges.lastOrNull */
fun LongProgression.lastOrNull(): Long?

/** An iterable progression of values of type Long. */
class LongProgression : Iterable<Long> {
}

/** Use `LongProgression.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-long-progression/-companion/index.html). */
object LongProgression.Companion {
}

/** Checks if the progression is equal to the specified other. */
fun LongProgression.equals(other: Any?): Boolean

/** The first element in the progression. */
val LongProgression.first: Long

/** Returns a hash code value for the object. */
fun LongProgression.hashCode(): Int

/** Checks if the progression is empty. */
fun LongProgression.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun LongProgression.iterator(): LongIterator

/** The last element in the progression. */
val LongProgression.last: Long

/** The step of the progression. */
val LongProgression.step: Long

/** Returns a string representation of the object. */
fun LongProgression.toString(): String

/** Use `LongProgression.reversed()` to obtain `LongProgression`.
 * @see kotlin.ranges.reversed */
fun LongProgression.reversed(): LongProgression

/** Returns a progression that goes over the same range with the given step.
 * @see kotlin.ranges.step */
fun LongProgression.step(step: Long): LongProgression
