package kotlinx.cinterop

/** Use `IntArray.refTo(index: Int)` to obtain `CValuesRef<IntVar>`.
 * @see kotlinx.cinterop.refTo */
fun IntArray.refTo(index: Int): CValuesRef<IntVar>

/** Use `IntArray.toCValues()` to obtain `CValues<IntVar>`.
 * @see kotlinx.cinterop.toCValues */
fun IntArray.toCValues(): CValues<IntVar>
