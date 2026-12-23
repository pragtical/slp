package kotlinx.cinterop

/** Use `UIntArray.refTo(index: Int)` to obtain `CValuesRef<UIntVar>`.
 * @see kotlinx.cinterop.refTo */
fun UIntArray.refTo(index: Int): CValuesRef<UIntVar>

/** Use `UIntArray.toCValues()` to obtain `CValues<UIntVar>`.
 * @see kotlinx.cinterop.toCValues */
fun UIntArray.toCValues(): CValues<UIntVar>
