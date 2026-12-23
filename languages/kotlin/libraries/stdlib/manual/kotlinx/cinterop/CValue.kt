package kotlinx.cinterop

/** Use `CValue<T>.copy(modify: T.() -> Unit)` to obtain `CValue<T>`.
 * @see kotlinx.cinterop.copy */
fun <reified T : CStructVar> CValue<T>.copy(modify: T.() -> Unit): CValue<T>

/** The single immutable C value. It is self-contained and doesn't depend on native memory. */
class CValue<T : CVariable> : CVariable> : CValues<T> {
}

/** Construct `CValue` with `CValue()`. */
class CValue() {
}

/** Calls the block with temporary copy of this value as receiver.
 * @see kotlinx.cinterop.useContents */
fun <reified T : CStructVar, R> CValue<T>.useContents(block: T.() -> R): R

/** Use `CValue<T>.write(location: NativePtr)` for its side effects.
 * @see kotlinx.cinterop.write */
fun <T : CVariable> CValue<T>.write(location: NativePtr): Unit
