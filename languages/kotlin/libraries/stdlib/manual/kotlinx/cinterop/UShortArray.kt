package kotlinx.cinterop

/** Use `UShortArray.refTo(index: Int)` to obtain `CValuesRef<UShortVar>`.
 * @see kotlinx.cinterop.refTo */
fun UShortArray.refTo(index: Int): CValuesRef<UShortVar>

/** Use `UShortArray.toCValues()` to obtain `CValues<UShortVar>`.
 * @see kotlinx.cinterop.toCValues */
fun UShortArray.toCValues(): CValues<UShortVar>
