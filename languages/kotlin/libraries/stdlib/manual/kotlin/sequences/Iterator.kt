package kotlin.sequences

/** Creates a sequence that returns all elements from this iterator. The sequence is constrained to be iterated only once.
 * @see kotlin.sequences.asSequence */
fun <T> Iterator<T>.asSequence(): Sequence<T>
