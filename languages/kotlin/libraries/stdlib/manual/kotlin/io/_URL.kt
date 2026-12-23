package kotlin.io

/** Reads the entire content of the URL as byte array.
 * @see kotlin.io.readBytes */
fun URL.readBytes(): ByteArray

/** Reads the entire content of this URL as a String using UTF-8 or the specified charset.
 * @see kotlin.io.readText */
fun URL.readText(charset: Charset = Charsets.UTF_8): String
