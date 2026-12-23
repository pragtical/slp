package kotlinx.cinterop

/** the value of zero-terminated UTF-8-encoded C string constructed from given kotlin.String.
 * @see kotlinx.cinterop.cstr */
val String.cstr: CValues<ByteVar>

/** Use `String.refTo(index: Int)` to obtain `CValuesRef<COpaque>`.
 * @see kotlinx.cinterop.refTo */
fun String.refTo(index: Int): CValuesRef<COpaque>

/** the value of zero-terminated UTF-16-encoded C string constructed from given kotlin.String.
 * @see kotlinx.cinterop.utf16 */
val String.utf16: CValues<UShortVar>

/** the value of zero-terminated UTF-32-encoded C string constructed from given kotlin.String.
 * @see kotlinx.cinterop.utf32 */
val String.utf32: CValues<IntVar>

/** the value of zero-terminated UTF-8-encoded C string constructed from given kotlin.String.
 * @see kotlinx.cinterop.utf8 */
val String.utf8: CValues<ByteVar>

/** the value of zero-terminated UTF-16-encoded C string constructed from given kotlin.String.
 * @see kotlinx.cinterop.wcstr */
val String.wcstr: CValues<UShortVar>
