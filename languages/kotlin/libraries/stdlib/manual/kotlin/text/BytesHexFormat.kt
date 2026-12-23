package kotlin.text

/** The string that immediately precedes the two-digit hexadecimal representation of each byte. */
val HexFormat.BytesHexFormat.bytePrefix: String

/** The string used to separate adjacent bytes within a group. */
val HexFormat.BytesHexFormat.byteSeparator: String

/** The maximum number of bytes per group in a line, Int.MAX_VALUE by default. */
val HexFormat.BytesHexFormat.bytesPerGroup: Int

/** The maximum number of bytes per line, Int.MAX_VALUE by default. */
val HexFormat.BytesHexFormat.bytesPerLine: Int

/** The string that immediately follows the two-digit hexadecimal representation of each byte. */
val HexFormat.BytesHexFormat.byteSuffix: String

/** The string used to separate adjacent groups in a line, two space characters (" ") by default. */
val HexFormat.BytesHexFormat.groupSeparator: String

/** Returns a string representation of the object. */
fun HexFormat.BytesHexFormat.toString(): String
