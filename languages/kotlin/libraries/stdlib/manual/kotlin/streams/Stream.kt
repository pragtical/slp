package kotlin.streams

/** Creates a Sequence instance that wraps the original stream iterating through its elements.
 * @see kotlin.streams.asSequence */
fun <T> Stream<T>.asSequence(): Sequence<T>

/** Returns a List containing all elements produced by this stream.
 * @see kotlin.streams.toList */
fun <T> Stream<T>.toList(): List<T>
