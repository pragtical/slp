package kotlinx.cinterop

/** Use `Byte.convert()` to obtain `R`.
 * @see kotlinx.cinterop.convert */
fun <reified R : Any> Byte.convert(): R

/** Use `Byte.toBoolean()` to obtain `Boolean`.
 * @see kotlinx.cinterop.toBoolean */
fun Byte.toBoolean(): Boolean
