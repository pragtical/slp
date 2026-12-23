package kotlin.io

/** Creates a new byte input stream for the string.
 * @see kotlin.io.byteInputStream */
fun String.byteInputStream(charset: Charset = Charsets.UTF_8): ByteArrayInputStream

/** Creates a new reader for the string.
 * @see kotlin.io.reader */
fun String.reader(): StringReader
