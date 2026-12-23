package kotlin.text.unicode

/** Creates a CodePoint from a single Char. */
fun CodePoint.Companion.fromChar(char: Char): CodePoint

/** Creates a CodePoint from a UTF-16 surrogate pair. */
fun CodePoint.Companion.fromSurrogatePair(high: Char, low: Char): CodePoint

/** Returns true if the supplied characters form a valid UTF-16 surrogate pair. */
fun CodePoint.Companion.isSurrogatePair(high: Char, low: Char): Boolean

/** The largest valid Unicode code point, U+10FFFF. */
val CodePoint.Companion.MAX_VALUE: CodePoint

/** The smallest valid Unicode code point, U+0000. */
val CodePoint.Companion.MIN_VALUE: CodePoint

/** Creates CodePointProgression within the specified bounds of a closed range. */
fun CodePointProgression.Companion.fromClosedRange(rangeStart: CodePoint, rangeEnd: CodePoint, step: Int): CodePointProgression

/** An empty range of values of type CodePoint. */
val CodePointRange.Companion.EMPTY: CodePointRange
