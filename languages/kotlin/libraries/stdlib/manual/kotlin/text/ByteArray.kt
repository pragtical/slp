package kotlin.text

/** Decodes a string from the bytes in UTF-8 encoding in this array.
 * @see kotlin.text.decodeToString */
fun ByteArray.decodeToString(): String

/** Decodes a string from the bytes in UTF-8 encoding in this array or its subrange.
 * @see kotlin.text.decodeToString */
fun ByteArray.decodeToString(startIndex: Int = 0, endIndex: Int = this.size, throwOnInvalidSequence: Boolean = false): String

/** Use `ByteArray.toHexString(format: HexFormat = HexFormat.Default)` to obtain `String`.
 * @see kotlin.text.toHexString */
fun ByteArray.toHexString(format: HexFormat = HexFormat.Default): String

/** Use `ByteArray.toHexString(startIndex: Int = 0, endIndex: Int = size, format: HexFormat = HexFormat.Default)` to obtain `String`.
 * @see kotlin.text.toHexString */
fun ByteArray.toHexString(startIndex: Int = 0, endIndex: Int = size, format: HexFormat = HexFormat.Default): String
