package kotlinx.cinterop

/** Use `UInt.convert()` to obtain `R`.
 * @see kotlinx.cinterop.convert */
fun <reified R : Any> UInt.convert(): R
