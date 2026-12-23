package kotlin.text

/** Returns the Char that represents this decimal digit. Throws an exception if this value is not in the range 0..9.
 * @see kotlin.text.digitToChar */
fun Int.digitToChar(): Char

/** Returns the Char that represents this numeric digit value in the specified radix. Throws an exception if the radix is not in the range 2..36 or if this value is not in the range 0 until radix.
 * @see kotlin.text.digitToChar */
fun Int.digitToChar(radix: Int): Char

/** Formats this Int value using the specified format.
 * @see kotlin.text.toHexString */
fun Int.toHexString(format: HexFormat = HexFormat.Default): String

/** Returns a string representation of this Int value in the specified radix.
 * @see kotlin.text.toString */
fun Int.toString(radix: Int): String
