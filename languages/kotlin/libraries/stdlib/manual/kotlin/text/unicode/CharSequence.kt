package kotlin.text.unicode

/** Returns a CodePointSequence iterating through Unicode code points in this char sequence.
 * @see kotlin.text.unicode.asCodePointSequence */
fun CharSequence.asCodePointSequence(): CodePointSequence

/** Returns the Unicode code point at the specified index of this char sequence.
 * @see kotlin.text.unicode.codePointAt */
fun CharSequence.codePointAt(index: Int): CodePoint

/** Returns the Unicode code point preceding the specified index in this char sequence.
 * @see kotlin.text.unicode.codePointBefore */
fun CharSequence.codePointBefore(index: Int): CodePoint

/** Counts the number of Unicode code points in the specified range of the char sequence.
 * @see kotlin.text.unicode.codePointCount */
fun CharSequence.codePointCount(startIndex: Int = 0, endIndex: Int = this.length): Int

/** Counts the number of Unicode code points in the specified range of the char sequence.
 * @see kotlin.text.unicode.codePointCount */
fun CharSequence.codePointCount(startIndex: Int, endIndex: Int): Int

/** Creates an iterator over the Unicode code points of the char sequence starting at the specified char-based position index. The returned iterator allows traversal of code points in both forward and reverse directions.
 * @see kotlin.text.unicode.codePointIterator */
fun CharSequence.codePointIterator(index: Int = 0): CodePointIndexedIterator

/** Executes the given action on each Unicode code point of this char sequence.
 * @see kotlin.text.unicode.forEachCodePoint */
fun CharSequence.forEachCodePoint(action: (CodePoint) -> Unit): Unit

/** Calculates the index of the character that is a specified number of Unicode code points away from the character at the given index in this char sequence.
 * @see kotlin.text.unicode.offsetByCodePoints */
fun CharSequence.offsetByCodePoints(index: Int, codePointOffset: Int): Int
