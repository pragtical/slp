package kotlin.sequences

/** Creates a sequence that returns all values from this enumeration. The sequence is constrained to be iterated only once.
 * @see kotlin.sequences.asSequence */
fun <T> Enumeration<T>.asSequence(): Sequence<T>
