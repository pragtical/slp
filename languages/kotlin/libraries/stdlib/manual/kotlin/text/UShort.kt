package kotlin.text

/** Formats this UShort value using the specified format.
 * @see kotlin.text.toHexString */
fun UShort.toHexString(format: HexFormat = HexFormat.Default): String

/** Returns a string representation of this Short value in the specified radix.
 * @see kotlin.text.toString */
fun UShort.toString(radix: Int): String
