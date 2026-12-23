package kotlinx.cinterop

/** Use `DoubleArray.refTo(index: Int)` to obtain `CValuesRef<DoubleVar>`.
 * @see kotlinx.cinterop.refTo */
fun DoubleArray.refTo(index: Int): CValuesRef<DoubleVar>

/** Use `DoubleArray.toCValues()` to obtain `CValues<DoubleVar>`.
 * @see kotlinx.cinterop.toCValues */
fun DoubleArray.toCValues(): CValues<DoubleVar>
