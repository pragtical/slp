package kotlinx.cinterop

/** Use `Int.convert()` to obtain `R`.
 * @see kotlinx.cinterop.convert */
fun <reified R : Any> Int.convert(): R
