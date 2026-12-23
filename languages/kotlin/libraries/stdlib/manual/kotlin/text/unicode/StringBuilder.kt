package kotlin.text.unicode

/** Removes the CodePoint at the specified index from this StringBuilder and returns this instance.
 * @see kotlin.text.unicode.deleteCodePointAt */
fun StringBuilder.deleteCodePointAt(index: Int): StringBuilder

/** Inserts the specified code point value into this StringBuilder at the specified index and returns this instance.
 * @see kotlin.text.unicode.insertCodePointAt */
fun StringBuilder.insertCodePointAt(index: Int, value: CodePoint): StringBuilder

/** Replaces the code point at the specified index in this StringBuilder with the specified value and returns this instance.
 * @see kotlin.text.unicode.setCodePointAt */
fun StringBuilder.setCodePointAt(index: Int, value: CodePoint): StringBuilder
