package kotlin.text.unicode

/** An iterable progression of values of type CodePoint. */
class CodePointProgression : Iterable<CodePoint> {
}

/** Use `CodePointProgression.Companion` from `kotlin.text.unicode`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.text.unicode/-code-point-progression/-companion/index.html). */
object CodePointProgression.Companion {
}

/** Checks if the progression is equal to the specified other. */
fun CodePointProgression.equals(other: Any?): Boolean

/** The first element in the progression. */
val CodePointProgression.first: CodePoint

/** Returns a hash code value for the object. */
fun CodePointProgression.hashCode(): Int

/** Checks if the progression is empty. */
fun CodePointProgression.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun CodePointProgression.iterator(): CodePointIterator

/** The last element in the progression. */
val CodePointProgression.last: CodePoint

/** The step of the progression. */
val CodePointProgression.step: Int

/** Returns a string representation of the object. */
fun CodePointProgression.toString(): String

/** Returns a progression that goes over the same range with the given step.
 * @see kotlin.text.unicode.step */
fun CodePointProgression.step(step: Int): CodePointProgression
