package kotlin.streams

/** Creates a Sequence instance that wraps the original stream iterating through its elements.
 * @see kotlin.streams.asSequence */
fun DoubleStream.asSequence(): Sequence<Double>

/** Returns a List containing all elements produced by this stream.
 * @see kotlin.streams.toList */
fun DoubleStream.toList(): List<Double>
