package kotlin.text

/** Formats this UByte value using the specified format.
 * @see kotlin.text.toHexString */
fun UByte.toHexString(format: HexFormat = HexFormat.Default): String

/** Returns a string representation of this Byte value in the specified radix.
 * @see kotlin.text.toString */
fun UByte.toString(radix: Int): String
