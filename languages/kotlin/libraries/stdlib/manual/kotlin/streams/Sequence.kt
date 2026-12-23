package kotlin.streams

/** Creates a sequential Stream instance that produces elements from the original sequence.
 * @see kotlin.streams.asStream */
fun <T> Sequence<T>.asStream(): Stream<T>
