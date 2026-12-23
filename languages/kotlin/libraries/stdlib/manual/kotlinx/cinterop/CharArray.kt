package kotlinx.cinterop

/** Use `CharArray.refTo(index: Int)` to obtain `CValuesRef<COpaque>`.
 * @see kotlinx.cinterop.refTo */
fun CharArray.refTo(index: Int): CValuesRef<COpaque>
