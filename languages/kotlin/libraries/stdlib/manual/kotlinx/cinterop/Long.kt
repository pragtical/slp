package kotlinx.cinterop

/** Use `Long.convert()` to obtain `R`.
 * @see kotlinx.cinterop.convert */
fun <reified R : Any> Long.convert(): R

/** Use `Long.toCPointer()` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.toCPointer */
fun <T : CPointed> Long.toCPointer(): CPointer<T>?
