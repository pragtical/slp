package kotlin.text.unicode

/** An iterable range of values of type CodePoint. */
class CodePointRange {
}

/** Construct `CodePointRange` with `CodePointRange(start: CodePoint, endInclusive: CodePoint)`. */
class CodePointRange(start: CodePoint, endInclusive: CodePoint) {
}

/** Use `CodePointRange.Companion` from `kotlin.text.unicode`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.text.unicode/-code-point-range/-companion/index.html). */
object CodePointRange.Companion {
}

/** Checks whether the specified value belongs to the range. */
fun CodePointRange.contains(value: CodePoint): Boolean

/** Can throw an exception when it's impossible to represent the value with UInt type, for example, when the range includes MAX_VALUE. It's recommended to use 'endInclusive' property that doesn't throw. */
val CodePointRange.endExclusive: CodePoint

/** The maximum value in the range (inclusive). */
val CodePointRange.endInclusive: CodePoint

/** Checks if this range is equal to the specified other value. */
fun CodePointRange.equals(other: Any?): Boolean

/** Checks if the range is empty. */
fun CodePointRange.isEmpty(): Boolean

/** The minimum value in the range. */
val CodePointRange.start: CodePoint

/** Returns a string representation of the object. */
fun CodePointRange.toString(): String

/** Checks if the specified value belongs to this range.
 * @see kotlin.text.unicode.contains */
fun CodePointRange.contains(value: Char): Boolean

/** Returns true if this range contains the specified element.
 * @see kotlin.text.unicode.contains */
fun CodePointRange.contains(element: CodePoint?): Boolean

/** Returns a random element from this range.
 * @see kotlin.text.unicode.random */
fun CodePointRange.random(): CodePoint

/** Returns a random element from this range using the specified source of randomness.
 * @see kotlin.text.unicode.random */
fun CodePointRange.random(random: Random): CodePoint

/** Returns a random element from this range, or null if this range is empty.
 * @see kotlin.text.unicode.randomOrNull */
fun CodePointRange.randomOrNull(): CodePoint?

/** Returns a random element from this range using the specified source of randomness, or null if this range is empty.
 * @see kotlin.text.unicode.randomOrNull */
fun CodePointRange.randomOrNull(random: Random): CodePoint?
