package kotlinx.cinterop

/** Use `ULong.convert()` to obtain `R`.
 * @see kotlinx.cinterop.convert */
fun <reified R : Any> ULong.convert(): R
