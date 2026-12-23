package kotlinx.cinterop

/** Use `UByteArray.refTo(index: Int)` to obtain `CValuesRef<UByteVar>`.
 * @see kotlinx.cinterop.refTo */
fun UByteArray.refTo(index: Int): CValuesRef<UByteVar>

/** Use `UByteArray.toCValues()` to obtain `CValues<UByteVar>`.
 * @see kotlinx.cinterop.toCValues */
fun UByteArray.toCValues(): CValues<UByteVar>
