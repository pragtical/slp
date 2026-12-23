package kotlin.text

/** Formats this Long value using the specified format.
 * @see kotlin.text.toHexString */
fun Long.toHexString(format: HexFormat = HexFormat.Default): String

/** Returns a string representation of this Long value in the specified radix.
 * @see kotlin.text.toString */
fun Long.toString(radix: Int): String
