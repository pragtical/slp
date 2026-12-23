package kotlin.text.unicode

/** Returns a CodePointSequence iterating through Unicode code points in the specified range of this char array.
 * @see kotlin.text.unicode.asCodePointSequence */
fun CharArray.asCodePointSequence(startIndex: Int = 0, endIndex: Int = size): CodePointSequence

/** Returns the Unicode code point at the specified index of this char array.
 * @see kotlin.text.unicode.codePointAt */
fun CharArray.codePointAt(index: Int): CodePoint

/** Returns the Unicode code point at the specified index of this char array.
 * @see kotlin.text.unicode.codePointAt */
fun CharArray.codePointAt(index: Int, endIndex: Int): CodePoint

/** Returns the Unicode code point preceding the specified index in this char array.
 * @see kotlin.text.unicode.codePointBefore */
fun CharArray.codePointBefore(index: Int): CodePoint

/** Returns the Unicode code point preceding the specified index in this char array.
 * @see kotlin.text.unicode.codePointBefore */
fun CharArray.codePointBefore(index: Int, startIndex: Int): CodePoint

/** Counts the number of Unicode code points in the specified range of the char array.
 * @see kotlin.text.unicode.codePointCount */
fun CharArray.codePointCount(startIndex: Int = 0, endIndex: Int = this.size): Int

/** Counts the number of Unicode code points in the specified range of the char array.
 * @see kotlin.text.unicode.codePointCount */
fun CharArray.codePointCount(startIndex: Int, endIndex: Int): Int

/** Creates an iterator over the Unicode code points of this char array at the specified char-based position index. The returned iterator allows traversal of code points in both forward and reverse directions.
 * @see kotlin.text.unicode.codePointIterator */
fun CharArray.codePointIterator(index: Int = 0): CodePointIndexedIterator

/** Creates an iterator over the Unicode code points of the specified range of this char array. The returned iterator allows traversal of code points in both forward and reverse directions.
 * @see kotlin.text.unicode.codePointIterator */
fun CharArray.codePointIterator(startIndex: Int = 0, endIndex: Int = size): CodePointIndexedIterator

/** Creates an iterator over the Unicode code points of the specified range of this char array at the specified char-based position index. The returned iterator allows traversal of code points in both forward and reverse directions.
 * @see kotlin.text.unicode.codePointIterator */
fun CharArray.codePointIterator(index: Int, startIndex: Int = 0, endIndex: Int = size): CodePointIndexedIterator

/** Executes the given action on each Unicode code point in the specified range of this char array.
 * @see kotlin.text.unicode.forEachCodePoint */
fun CharArray.forEachCodePoint(startIndex: Int = 0, endIndex: Int = size, action: (CodePoint) -> Unit): Unit

/** Calculates the index of the character that is a specified number of Unicode code points away from the character at the given index in the specified range of this array.
 * @see kotlin.text.unicode.offsetByCodePoints */
fun CharArray.offsetByCodePoints(index: Int, codePointOffset: Int, startIndex: Int = 0, endIndex: Int = this.size): Int

/** Calculates the index of the character that is a specified number of Unicode code points away from the character at the given index in the specified range of this array.
 * @see kotlin.text.unicode.offsetByCodePoints */
fun CharArray.offsetByCodePoints(index: Int, codePointOffset: Int, startIndex: Int, endIndex: Int): Int
