package kotlinx.cinterop

/** Use `ByteArray.refTo(index: Int)` to obtain `CValuesRef<ByteVar>`.
 * @see kotlinx.cinterop.refTo */
fun ByteArray.refTo(index: Int): CValuesRef<ByteVar>

/** Use `ByteArray.toCValues()` to obtain `CValues<ByteVar>`.
 * @see kotlinx.cinterop.toCValues */
fun ByteArray.toCValues(): CValues<ByteVar>

/** Decodes a string from the bytes in UTF-8 encoding in this array. Bytes following the first occurrence of 0 byte, if it occurs, are not decoded.
 * @see kotlinx.cinterop.toKString */
fun ByteArray.toKString(): String

/** Decodes a string from the bytes in UTF-8 encoding in this array or its subrange. Bytes following the first occurrence of 0 byte, if it occurs, are not decoded.
 * @see kotlinx.cinterop.toKString */
fun ByteArray.toKString(startIndex: Int = 0, endIndex: Int = this.size, throwOnInvalidSequence: Boolean = false): String
