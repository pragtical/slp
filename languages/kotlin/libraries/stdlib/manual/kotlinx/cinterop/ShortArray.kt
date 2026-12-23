package kotlinx.cinterop

/** Use `ShortArray.refTo(index: Int)` to obtain `CValuesRef<ShortVar>`.
 * @see kotlinx.cinterop.refTo */
fun ShortArray.refTo(index: Int): CValuesRef<ShortVar>

/** Use `ShortArray.toCValues()` to obtain `CValues<ShortVar>`.
 * @see kotlinx.cinterop.toCValues */
fun ShortArray.toCValues(): CValues<ShortVar>
