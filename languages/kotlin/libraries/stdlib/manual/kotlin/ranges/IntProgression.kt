package kotlin.ranges

/** Use `IntProgression.first()` to obtain `Int`.
 * @see kotlin.ranges.first */
fun IntProgression.first(): Int

/** Use `IntProgression.firstOrNull()` to obtain `Int?`.
 * @see kotlin.ranges.firstOrNull */
fun IntProgression.firstOrNull(): Int?

/** An iterable progression of values of type Int. */
class IntProgression : Iterable<Int> {
}

/** Use `IntProgression.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-int-progression/-companion/index.html). */
object IntProgression.Companion {
}

/** Checks if the progression is equal to the specified other. */
fun IntProgression.equals(other: Any?): Boolean

/** The first element in the progression. */
val IntProgression.first: Int

/** Returns a hash code value for the object. */
fun IntProgression.hashCode(): Int

/** Checks if the progression is empty. */
fun IntProgression.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun IntProgression.iterator(): IntIterator

/** The last element in the progression. */
val IntProgression.last: Int

/** The step of the progression. */
val IntProgression.step: Int

/** Returns a string representation of the object. */
fun IntProgression.toString(): String

/** Use `IntProgression.last()` to obtain `Int`.
 * @see kotlin.ranges.last */
fun IntProgression.last(): Int

/** Use `IntProgression.lastOrNull()` to obtain `Int?`.
 * @see kotlin.ranges.lastOrNull */
fun IntProgression.lastOrNull(): Int?

/** Use `IntProgression.reversed()` to obtain `IntProgression`.
 * @see kotlin.ranges.reversed */
fun IntProgression.reversed(): IntProgression

/** Returns a progression that goes over the same range with the given step.
 * @see kotlin.ranges.step */
fun IntProgression.step(step: Int): IntProgression
