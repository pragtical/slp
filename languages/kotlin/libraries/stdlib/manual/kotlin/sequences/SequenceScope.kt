package kotlin.sequences

/** The scope for yielding values of a Sequence or an Iterator, provides yield and yieldAll suspension functions. */
class SequenceScope<in T> {
}

/** Yields a value to the Iterator being built and suspends until the next value is requested. */
fun SequenceScope.yield(value: T): Unit

/** Yields all values from the iterator to the Iterator being built and suspends until all these values are iterated and the next one is requested. */
fun SequenceScope.yieldAll(iterator: Iterator<T>): Unit

/** Yields a collections of values to the Iterator being built and suspends until all these values are iterated and the next one is requested. */
fun SequenceScope.yieldAll(elements: Iterable<T>): Unit

/** Yields potentially infinite sequence of values to the Iterator being built and suspends until all these values are iterated and the next one is requested. */
fun SequenceScope.yieldAll(sequence: Sequence<T>): Unit
