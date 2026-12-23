package kotlin.io

/** Creates a BufferedInputStream wrapping this stream.
 * @see kotlin.io.buffered */
fun InputStream.buffered(bufferSize: Int = DEFAULT_BUFFER_SIZE): BufferedInputStream

/** Creates a BufferedReader on this input stream using UTF-8 or the specified charset.
 * @see kotlin.io.bufferedReader */
fun InputStream.bufferedReader(charset: Charset = Charsets.UTF_8): BufferedReader

/** Copies this stream to the given output stream, returning the number of bytes copied
 * @see kotlin.io.copyTo */
fun InputStream.copyTo(out: OutputStream, bufferSize: Int = DEFAULT_BUFFER_SIZE): Long

/** Reads this stream completely into a byte array.
 * @see kotlin.io.readBytes */
fun InputStream.readBytes(): ByteArray

/** Warning since 1.3
 * @see kotlin.io.readBytes */
fun InputStream.readBytes(estimatedSize: Int = DEFAULT_BUFFER_SIZE): ByteArray

/** Creates a reader on this input stream using UTF-8 or the specified charset.
 * @see kotlin.io.reader */
fun InputStream.reader(charset: Charset = Charsets.UTF_8): InputStreamReader
