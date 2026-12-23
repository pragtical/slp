package kotlin.text

/** Formats this Byte value using the specified format.
 * @see kotlin.text.toHexString */
fun Byte.toHexString(format: HexFormat = HexFormat.Default): String

/** Returns a string representation of this Byte value in the specified radix.
 * @see kotlin.text.toString */
fun Byte.toString(radix: Int): String
