package kotlin.text

/** Formats this Short value using the specified format.
 * @see kotlin.text.toHexString */
fun Short.toHexString(format: HexFormat = HexFormat.Default): String

/** Returns a string representation of this Short value in the specified radix.
 * @see kotlin.text.toString */
fun Short.toString(radix: Int): String
