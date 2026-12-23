package kotlin

/** Represents a readable sequence of Char values. */
interface CharSequence {
}

/** Returns the character at the specified index in this character sequence. */
fun CharSequence.get(index: Int): Char

/** Returns the length of this character sequence. */
val CharSequence.length: Int

/** Returns a new character sequence that is a subsequence of this character sequence, starting at the specified startIndex and ending right before the specified endIndex. */
fun CharSequence.subSequence(startIndex: Int, endIndex: Int): CharSequence
