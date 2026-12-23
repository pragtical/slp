package kotlin.text

/** Builds new string by populating newly created StringBuilder using provided builderAction and then converting it to String. */
fun buildString(builderAction: StringBuilder.() -> Unit): String

/** Builds new string by populating newly created StringBuilder initialized with the given capacity using provided builderAction and then converting it to String. */
fun buildString(capacity: Int, builderAction: StringBuilder.() -> Unit): String

/** Returns a named charset with the given charsetName name. */
fun charset(charsetName: String): Charset

/** Builds a new HexFormat by configuring its format options using the specified builderAction, and returns the resulting format. */
fun HexFormat(builderAction: HexFormat.Builder.() -> Unit): HexFormat

/** Warning since 1.4 */
fun String(chars: CharArray): String

/** Warning since 1.4 */
fun String(chars: CharArray, offset: Int, length: Int): String

/** Converts the data from a portion of the specified array of bytes to characters using the specified character set and returns the conversion result as a string. */
fun String(bytes: ByteArray, offset: Int, length: Int, charset: Charset): String

/** Converts the data from the specified array of bytes to characters using the specified character set and returns the conversion result as a string. */
fun String(bytes: ByteArray, charset: Charset): String

/** Converts the data from a portion of the specified array of bytes to characters using the UTF-8 character set and returns the conversion result as a string. */
fun String(bytes: ByteArray, offset: Int, length: Int): String

/** Converts the data from the specified array of bytes to characters using the UTF-8 character set and returns the conversion result as a string. */
fun String(bytes: ByteArray): String

/** Converts the code points from a portion of the specified Unicode code point array to a string. */
fun String(codePoints: IntArray, offset: Int, length: Int): String

/** Converts the contents of the specified StringBuffer to a string. */
fun String(stringBuffer: StringBuffer): String

/** Converts the contents of the specified StringBuilder to a string. */
fun String(stringBuilder: StringBuilder): String
