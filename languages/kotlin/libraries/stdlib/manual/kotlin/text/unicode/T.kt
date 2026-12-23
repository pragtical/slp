package kotlin.text.unicode

/** Appends the specified code point value to this Appendable and returns this instance.
 * @see kotlin.text.unicode.appendCodePoint */
fun <T : Appendable> T.appendCodePoint(value: CodePoint): T
