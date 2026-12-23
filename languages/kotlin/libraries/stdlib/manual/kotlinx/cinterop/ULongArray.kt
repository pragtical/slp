package kotlinx.cinterop

/** Use `ULongArray.refTo(index: Int)` to obtain `CValuesRef<ULongVar>`.
 * @see kotlinx.cinterop.refTo */
fun ULongArray.refTo(index: Int): CValuesRef<ULongVar>

/** Use `ULongArray.toCValues()` to obtain `CValues<ULongVar>`.
 * @see kotlinx.cinterop.toCValues */
fun ULongArray.toCValues(): CValues<ULongVar>
