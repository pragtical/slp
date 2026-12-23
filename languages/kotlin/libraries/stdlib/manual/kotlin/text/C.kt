package kotlin.text

/** Returns this char sequence if it is not empty and doesn't consist solely of whitespace characters, or the result of calling defaultValue function otherwise.
 * @see kotlin.text.ifBlank */
fun <C : CharSequence, R, R> C.ifBlank(defaultValue: () -> R): R

/** Returns this char sequence if it's not empty or the result of calling defaultValue function if the char sequence is empty.
 * @see kotlin.text.ifEmpty */
fun <C : CharSequence, R, R> C.ifEmpty(defaultValue: () -> R): R
