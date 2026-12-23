package kotlin.ranges

/** Use `UIntProgression.first()` to obtain `UInt`.
 * @see kotlin.ranges.first */
fun UIntProgression.first(): UInt

/** Use `UIntProgression.firstOrNull()` to obtain `UInt?`.
 * @see kotlin.ranges.firstOrNull */
fun UIntProgression.firstOrNull(): UInt?

/** Use `UIntProgression.last()` to obtain `UInt`.
 * @see kotlin.ranges.last */
fun UIntProgression.last(): UInt

/** Use `UIntProgression.lastOrNull()` to obtain `UInt?`.
 * @see kotlin.ranges.lastOrNull */
fun UIntProgression.lastOrNull(): UInt?

/** Use `UIntProgression.reversed()` to obtain `UIntProgression`.
 * @see kotlin.ranges.reversed */
fun UIntProgression.reversed(): UIntProgression

/** Returns a progression that goes over the same range with the given step.
 * @see kotlin.ranges.step */
fun UIntProgression.step(step: Int): UIntProgression

/** An iterable progression of values of type UInt. */
class UIntProgression : Iterable<UInt> {
}

/** Use `UIntProgression.Companion` from `kotlin.ranges`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.ranges/-u-int-progression/-companion/index.html). */
object UIntProgression.Companion {
}

/** Checks if the progression is equal to the specified other. */
fun UIntProgression.equals(other: Any?): Boolean

/** The first element in the progression. */
val UIntProgression.first: UInt

/** Returns a hash code value for the object. */
fun UIntProgression.hashCode(): Int

/** Checks if the progression is empty. */
fun UIntProgression.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun UIntProgression.iterator(): Iterator<UInt>

/** The last element in the progression. */
val UIntProgression.last: UInt

/** The step of the progression. */
val UIntProgression.step: Int

/** Returns a string representation of the object. */
fun UIntProgression.toString(): String
