package kotlin.io

/** Returns a BufferedWriter wrapping this Writer, or this Writer itself if it is already buffered.
 * @see kotlin.io.buffered */
fun Writer.buffered(bufferSize: Int = DEFAULT_BUFFER_SIZE): BufferedWriter
