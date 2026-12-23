package kotlinx.cinterop

/** Use `LongArray.refTo(index: Int)` to obtain `CValuesRef<LongVar>`.
 * @see kotlinx.cinterop.refTo */
fun LongArray.refTo(index: Int): CValuesRef<LongVar>

/** Use `LongArray.toCValues()` to obtain `CValues<LongVar>`.
 * @see kotlinx.cinterop.toCValues */
fun LongArray.toCValues(): CValues<LongVar>
