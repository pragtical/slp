package kotlin.text.unicode

/** Returns a CodePointSequence iterating through Unicode code points in this string.
 * @see kotlin.text.unicode.asCodePointSequence */
fun String.asCodePointSequence(): CodePointSequence

/** Returns the Unicode code point at the specified index of this string.
 * @see kotlin.text.unicode.codePointAt */
fun String.codePointAt(index: Int): CodePoint

/** Returns the Unicode code point preceding the specified index in this string.
 * @see kotlin.text.unicode.codePointBefore */
fun String.codePointBefore(index: Int): CodePoint

/** Counts the number of Unicode code points in the specified range of the string.
 * @see kotlin.text.unicode.codePointCount */
fun String.codePointCount(startIndex: Int = 0, endIndex: Int = this.length): Int

/** Counts the number of Unicode code points in the specified range of the string.
 * @see kotlin.text.unicode.codePointCount */
fun String.codePointCount(startIndex: Int, endIndex: Int): Int

/** Creates an iterator over the Unicode code points of the string starting at the specified char-based position index. The returned iterator allows traversal of code points in both forward and reverse directions.
 * @see kotlin.text.unicode.codePointIterator */
fun String.codePointIterator(index: Int = 0): CodePointIndexedIterator

/** Executes the given action on each Unicode code point of this string.
 * @see kotlin.text.unicode.forEachCodePoint */
fun String.forEachCodePoint(action: (CodePoint) -> Unit): Unit

/** Calculates the index of the character that is a specified number of Unicode code points away from the character at the given index in this string.
 * @see kotlin.text.unicode.offsetByCodePoints */
fun String.offsetByCodePoints(index: Int, codePointOffset: Int): Int
