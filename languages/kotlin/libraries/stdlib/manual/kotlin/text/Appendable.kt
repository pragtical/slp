package kotlin.text

/** An object to which char sequences and values can be appended. */
interface Appendable {
}

/** Appends the specified character value to this Appendable and returns this instance. */
fun Appendable.append(value: Char): Appendable

/** Appends the specified character sequence value to this Appendable and returns this instance. */
fun Appendable.append(value: CharSequence?): Appendable

/** Appends a subsequence of the specified character sequence value to this Appendable and returns this instance. */
fun Appendable.append(value: CharSequence?, startIndex: Int, endIndex: Int): Appendable

/** Appends a line feed character (\n) to this Appendable.
 * @see kotlin.text.appendLine */
fun Appendable.appendLine(): Appendable

/** Use `Appendable.appendLine(value: CharSequence?)` to obtain `Appendable`.
 * @see kotlin.text.appendLine */
fun Appendable.appendLine(value: CharSequence?): Appendable

/** Appends value to the given Appendable and a line feed character (\n) after it.
 * @see kotlin.text.appendLine */
fun Appendable.appendLine(value: Char): Appendable

/** Warning since 1.4
 * @see kotlin.text.appendln */
fun Appendable.appendln(): Appendable

/** Use `Appendable.appendln(value: CharSequence?)` to obtain `Appendable`.
 * @see kotlin.text.appendln */
fun Appendable.appendln(value: CharSequence?): Appendable

/** Warning since 1.4
 * @see kotlin.text.appendln */
fun Appendable.appendln(value: Char): Appendable
