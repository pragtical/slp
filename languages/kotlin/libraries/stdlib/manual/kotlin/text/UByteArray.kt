package kotlin.text

/** Formats bytes in this array using the specified format.
 * @see kotlin.text.toHexString */
fun UByteArray.toHexString(format: HexFormat = HexFormat.Default): String

/** Formats bytes in this array using the specified format.
 * @see kotlin.text.toHexString */
fun UByteArray.toHexString(startIndex: Int = 0, endIndex: Int = size, format: HexFormat = HexFormat.Default): String
