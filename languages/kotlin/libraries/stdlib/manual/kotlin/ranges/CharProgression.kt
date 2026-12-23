package kotlin.ranges

/** An iterable progression of values of type Char. */
class CharProgression : Iterable<Char> {
}

/** Use `CharProgression.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-char-progression/-companion/index.html). */
object CharProgression.Companion {
}

/** Checks if the progression is equal to the specified other. */
fun CharProgression.equals(other: Any?): Boolean

/** The first element in the progression. */
val CharProgression.first: Char

/** Returns a hash code value for the object. */
fun CharProgression.hashCode(): Int

/** Checks if the progression is empty. */
fun CharProgression.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun CharProgression.iterator(): CharIterator

/** The last element in the progression. */
val CharProgression.last: Char

/** The step of the progression. */
val CharProgression.step: Int

/** Returns a string representation of the object. */
fun CharProgression.toString(): String

/** Use `CharProgression.first()` to obtain `Char`.
 * @see kotlin.ranges.first */
fun CharProgression.first(): Char

/** Use `CharProgression.firstOrNull()` to obtain `Char?`.
 * @see kotlin.ranges.firstOrNull */
fun CharProgression.firstOrNull(): Char?

/** Use `CharProgression.last()` to obtain `Char`.
 * @see kotlin.ranges.last */
fun CharProgression.last(): Char

/** Use `CharProgression.lastOrNull()` to obtain `Char?`.
 * @see kotlin.ranges.lastOrNull */
fun CharProgression.lastOrNull(): Char?

/** Returns a progression that goes over the same range in the opposite direction with the same step.
 * @see kotlin.ranges.reversed */
fun CharProgression.reversed(): CharProgression

/** Returns a progression that goes over the same range with the given step.
 * @see kotlin.ranges.step */
fun CharProgression.step(step: Int): CharProgression
