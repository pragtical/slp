package kotlin.text

/** Formats this UInt value using the specified format.
 * @see kotlin.text.toHexString */
fun UInt.toHexString(format: HexFormat = HexFormat.Default): String

/** Returns a string representation of this Int value in the specified radix.
 * @see kotlin.text.toString */
fun UInt.toString(radix: Int): String
