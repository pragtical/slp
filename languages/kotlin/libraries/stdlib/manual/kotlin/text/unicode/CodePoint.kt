package kotlin.text.unicode

/** Returns the Unicode general category of the Unicode character corresponding to this code point.
 * @see kotlin.text.unicode.category */
val CodePoint.category: CharCategory

/** Represents a Unicode code point, which is a numerical value that uniquely identifies a character in the Unicode standard. */
class CodePoint {
}

/** Use `CodePoint.code` to obtain `Int`. */
val CodePoint.code: Int

/** Returns a CodePoint with the specified code value. */
class CodePoint(code: Int) {
}

/** Use `CodePoint.Companion` from `kotlin.text.unicode`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.text.unicode/-code-point/-companion/index.html). */
object CodePoint.Companion {
}

/** Compares this code point with the specified other code point for order. */
fun CodePoint.compareTo(other: CodePoint): Int

/** Returns the previous code point by decrementing this code point's value by 1. */
fun CodePoint.dec(): CodePoint

/** Returns the next code point by incrementing this code point's value by 1. */
fun CodePoint.inc(): CodePoint

/** Returns true if this is a basic (BMP) code point that can be represented by a single Char. */
val CodePoint.isBasic: Boolean

/** Returns true if this is a supplementary code point that can be represented by a surrogate pair of two Char values. */
val CodePoint.isSupplementary: Boolean

/** Subtracts the other code point from this code point and returns the difference as an Int. */
fun CodePoint.minus(other: CodePoint): Int

/** Subtracts the specified integer other value from this code point. */
fun CodePoint.minus(other: Int): CodePoint

/** Adds the specified integer other value to this code point. */
fun CodePoint.plus(other: Int): CodePoint

/** Creates a range from this value to the specified other value. */
fun CodePoint.rangeTo(other: CodePoint): CodePointRange

/** Creates a range from this value up to but excluding the specified other value. */
fun CodePoint.rangeUntil(other: CodePoint): CodePointRange

/** The number of Char values needed to represent this code point. */
val CodePoint.size: Int

/** Converts this code point to a CharArray. */
fun CodePoint.toCharArray(): CharArray

/** Converts this basic (BMP) code point to a single Char. */
fun CodePoint.toSingleChar(): Char

/** Returns a string representation of this code point. */
fun CodePoint.toString(): String

/** Converts this supplementary code point to a surrogate pair. */
fun CodePoint.toSurrogatePair(): Pair<Char, Char>

/** Converts this supplementary code point to a surrogate pair and applies the given action to its components. */
fun <T> CodePoint.toSurrogatePair(action: (high: Char, low: Char) -> T): T

/** Use `CodePoint.directionality` to obtain `CharDirectionality`.
 * @see kotlin.text.unicode.directionality */
val CodePoint.directionality: CharDirectionality

/** Returns a progression from this value down to and including the specified to value with the step -1.
 * @see kotlin.text.unicode.downTo */
fun CodePoint.downTo(to: CodePoint): CodePointProgression

/** Returns true if the Unicode character corresponding to this code point is defined in Unicode.
 * @see kotlin.text.unicode.isDefined */
fun CodePoint.isDefined(): Boolean

/** Returns true if the Unicode character corresponding to this code point is a digit.
 * @see kotlin.text.unicode.isDigit */
fun CodePoint.isDigit(): Boolean

/** Returns true if the Unicode character corresponding to this code point is an ISO control character.
 * @see kotlin.text.unicode.isISOControl */
fun CodePoint.isISOControl(): Boolean

/** Returns true if the Unicode character corresponding to this code point is a letter.
 * @see kotlin.text.unicode.isLetter */
fun CodePoint.isLetter(): Boolean

/** Returns true if the Unicode character corresponding to this code point is a letter or digit.
 * @see kotlin.text.unicode.isLetterOrDigit */
fun CodePoint.isLetterOrDigit(): Boolean

/** Returns true if the Unicode character corresponding to this code point is lower case.
 * @see kotlin.text.unicode.isLowerCase */
fun CodePoint.isLowerCase(): Boolean

/** Returns true if the Unicode character corresponding to this code point is a title case letter.
 * @see kotlin.text.unicode.isTitleCase */
fun CodePoint.isTitleCase(): Boolean

/** Returns true if the Unicode character corresponding to this code point is upper case.
 * @see kotlin.text.unicode.isUpperCase */
fun CodePoint.isUpperCase(): Boolean

/** Determines whether the Unicode character corresponding to this code point is whitespace.
 * @see kotlin.text.unicode.isWhitespace */
fun CodePoint.isWhitespace(): Boolean

/** Converts this code point to lower case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.unicode.lowercase */
fun CodePoint.lowercase(): String

/** Converts this code point to lower case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.unicode.lowercaseCodePoint */
fun CodePoint.lowercaseCodePoint(): CodePoint

/** Converts this code point to title case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.unicode.titlecase */
fun CodePoint.titlecase(): String

/** Converts this code point to title case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.unicode.titlecaseCodePoint */
fun CodePoint.titlecaseCodePoint(): CodePoint

/** Returns a range from this value up to but excluding the specified other value.
 * @see kotlin.text.unicode.until */
fun CodePoint.until(to: CodePoint): CodePointRange

/** Converts this code point to upper case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.unicode.uppercase */
fun CodePoint.uppercase(): String

/** Converts this code point to upper case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.unicode.uppercaseCodePoint */
fun CodePoint.uppercaseCodePoint(): CodePoint
