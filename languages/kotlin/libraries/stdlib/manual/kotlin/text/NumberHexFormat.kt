package kotlin.text

/** Specifies the minimum number of hexadecimal digits to be used in the representation of a numeric value, 1 by default. */
val HexFormat.NumberHexFormat.minLength: Int

/** The string that immediately precedes the hexadecimal representation of a numeric value, empty string by default. */
val HexFormat.NumberHexFormat.prefix: String

/** Specifies whether to remove leading zeros in the hexadecimal representation of a numeric value, false by default. */
val HexFormat.NumberHexFormat.removeLeadingZeros: Boolean

/** The string that immediately succeeds the hexadecimal representation of a numeric value, empty string by default. */
val HexFormat.NumberHexFormat.suffix: String

/** Returns a string representation of the object. */
fun HexFormat.NumberHexFormat.toString(): String
