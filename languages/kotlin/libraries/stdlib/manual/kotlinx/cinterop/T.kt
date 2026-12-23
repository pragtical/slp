package kotlinx.cinterop

/** Add @OverrideInit to constructor to make it override Objective-C initializer
 * @see kotlinx.cinterop.initBy */
fun <T : ObjCObjectBase> T.initBy(constructorCall: T): T

/** Use `T.pin()` to obtain `Pinned<T>`.
 * @see kotlinx.cinterop.pin */
fun <T : Any> T.pin(): Pinned<T>

/** Returns the pointer to this data or code.
 * @see kotlinx.cinterop.ptr */
val <T : CPointed> T.ptr: CPointer<T>

/** Use `T.readValue()` to obtain `CValue<T>`.
 * @see kotlinx.cinterop.readValue */
fun <reified T : CStructVar> T.readValue(): CValue<T>

/** Use `T.readValues(count: Int)` to obtain `CValues<T>`.
 * @see kotlinx.cinterop.readValues */
fun <reified T : CVariable> T.readValues(count: Int): CValues<T>

/** Use `T.usePinned(block: (Pinned<T>) -> R)` to obtain `R`.
 * @see kotlinx.cinterop.usePinned */
fun <T : Any, R> T.usePinned(block: (Pinned<T>) -> R): R
