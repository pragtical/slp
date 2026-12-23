package kotlin.text

/** Appends all arguments to the given Appendable.
 * @see kotlin.text.append */
fun <T : Appendable> T.append(vararg value: CharSequence?): T

/** Appends a subsequence of the specified character sequence value to this Appendable and returns this instance.
 * @see kotlin.text.appendRange */
fun <T : Appendable> T.appendRange(value: CharSequence, startIndex: Int, endIndex: Int): T
