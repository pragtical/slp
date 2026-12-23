package kotlinx.cinterop

/** C data or code. */
class CPointed {
}

/** Construct `CPointed` with `CPointed(rawPtr: NativePtr)`. */
class CPointed(rawPtr: NativePtr) {
}

/** Use `CPointed.readValue(size: Long, align: Int)` to obtain `CValue<T>`.
 * @see kotlinx.cinterop.readValue */
fun <T : CVariable> CPointed.readValue(size: Long, align: Int): CValue<T>

/** Use `CPointed.readValues(size: Int, align: Int)` to obtain `CValues<T>`.
 * @see kotlinx.cinterop.readValues */
fun <T : CVariable> CPointed.readValues(size: Int, align: Int): CValues<T>
