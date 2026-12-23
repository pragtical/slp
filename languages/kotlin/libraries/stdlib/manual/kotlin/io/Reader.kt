package kotlin.io

/** Returns a BufferedReader wrapping this Reader, or this Reader itself if it is already buffered.
 * @see kotlin.io.buffered */
fun Reader.buffered(bufferSize: Int = DEFAULT_BUFFER_SIZE): BufferedReader

/** Copies this reader to the given out writer, returning the number of characters copied.
 * @see kotlin.io.copyTo */
fun Reader.copyTo(out: Writer, bufferSize: Int = DEFAULT_BUFFER_SIZE): Long

/** Iterates through each line of this reader, calls action for each line read and closes the Reader when it's completed.
 * @see kotlin.io.forEachLine */
fun Reader.forEachLine(action: (String) -> Unit): Unit

/** Reads this reader content as a list of lines.
 * @see kotlin.io.readLines */
fun Reader.readLines(): List<String>

/** Reads this reader completely as a String.
 * @see kotlin.io.readText */
fun Reader.readText(): String

/** Calls the block callback giving it a sequence of all the lines in this file and closes the reader once the processing is complete.
 * @see kotlin.io.useLines */
fun <T> Reader.useLines(block: (Sequence<String>) -> T): T
