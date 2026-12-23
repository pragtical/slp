package kotlin.io

/** Creates an input stream for reading data from this byte array.
 * @see kotlin.io.inputStream */
fun ByteArray.inputStream(): ByteArrayInputStream

/** Creates an input stream for reading data from the specified portion of this byte array.
 * @see kotlin.io.inputStream */
fun ByteArray.inputStream(offset: Int, length: Int): ByteArrayInputStream
