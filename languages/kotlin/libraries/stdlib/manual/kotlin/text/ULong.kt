package kotlin.text

/** Formats this ULong value using the specified format.
 * @see kotlin.text.toHexString */
fun ULong.toHexString(format: HexFormat = HexFormat.Default): String

/** Returns a string representation of this Long value in the specified radix.
 * @see kotlin.text.toString */
fun ULong.toString(radix: Int): String
