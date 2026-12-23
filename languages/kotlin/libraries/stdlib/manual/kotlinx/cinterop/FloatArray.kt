package kotlinx.cinterop

/** Use `FloatArray.refTo(index: Int)` to obtain `CValuesRef<FloatVar>`.
 * @see kotlinx.cinterop.refTo */
fun FloatArray.refTo(index: Int): CValuesRef<FloatVar>

/** Use `FloatArray.toCValues()` to obtain `CValues<FloatVar>`.
 * @see kotlinx.cinterop.toCValues */
fun FloatArray.toCValues(): CValues<FloatVar>
