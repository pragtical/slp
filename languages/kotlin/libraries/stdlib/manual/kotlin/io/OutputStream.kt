package kotlin.io

/** Creates a BufferedOutputStream wrapping this stream.
 * @see kotlin.io.buffered */
fun OutputStream.buffered(bufferSize: Int = DEFAULT_BUFFER_SIZE): BufferedOutputStream

/** Creates a BufferedWriter on this output stream using UTF-8 or the specified charset.
 * @see kotlin.io.bufferedWriter */
fun OutputStream.bufferedWriter(charset: Charset = Charsets.UTF_8): BufferedWriter

/** Creates a writer on this output stream using UTF-8 or the specified charset.
 * @see kotlin.io.writer */
fun OutputStream.writer(charset: Charset = Charsets.UTF_8): OutputStreamWriter
