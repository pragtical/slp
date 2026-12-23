package kotlin.text.unicode

/** An iterator for traversing Unicode code points bidirectionally within a text. */
interface CodePointIndexedIterator : CodePointIterator {
}

/** Advances the iterator by the specified number of Unicode code points, either forward or backward. */
fun CodePointIndexedIterator.advanceByCodePoints(codePointOffset: Int): Unit

/** Returns true if the iterator can return more code points when iterating in forward direction. */
fun CodePointIndexedIterator.hasNext(): Boolean

/** Returns true if the iterator can return more code points when iterating in reverse direction. */
fun CodePointIndexedIterator.hasPrevious(): Boolean

/** Returns the next code point in the iteration and advances the iteration position forward by one code point. */
fun CodePointIndexedIterator.next(): CodePoint

/** Returns the char-based position of the next Unicode code point in the iteration that would be returned by a subsequent call to next, or the end index if the iteration has reached the end. */
fun CodePointIndexedIterator.nextIndex(): Int

/** Returns the previous code point in the iteration and moves the iteration position backward by one code point. */
fun CodePointIndexedIterator.previous(): CodePoint

/** Returns the char-based position of the previous Unicode code point in the iteration that would be returned by a subsequent call to previous, or -1 if the iteration has reached the beginning. */
fun CodePointIndexedIterator.previousIndex(): Int
