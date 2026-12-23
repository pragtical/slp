package kotlin.sequences

/** Returns an empty sequence. */
fun <T> emptySequence(): Sequence<T>

/** Returns a sequence which invokes the function to calculate the next value on each iteration until the function returns null. */
fun <T : Any> generateSequence(nextFunction: () -> T?): Sequence<T>

/** Returns a sequence defined by the starting value seed and the function nextFunction, which is invoked to calculate the next value based on the previous one on each iteration. */
fun <T : Any> generateSequence(seed: T?, nextFunction: (T) -> T?): Sequence<T>

/** Returns a sequence defined by the function seedFunction, which is invoked to produce the starting value, and the nextFunction, which is invoked to calculate the next value based on the previous one on each iteration. */
fun <T : Any> generateSequence(seedFunction: () -> T?, nextFunction: (T) -> T?): Sequence<T>

/** Builds an Iterator lazily yielding values one by one. */
fun <T> iterator(block: suspend SequenceScope<T>.() -> Unit): Iterator<T>

/** Builds a Sequence lazily yielding values one by one. */
fun <T> sequence(block: suspend SequenceScope<T>.() -> Unit): Sequence<T>

/** Given an iterator function constructs a Sequence that returns values through the Iterator provided by that function. The values are evaluated lazily, and the sequence is potentially infinite. */
fun <T> Sequence(crossinline iterator: () -> Iterator<T>): Sequence<T>

/** Creates a sequence that returns the specified values. */
fun <T> sequenceOf(vararg elements: T): Sequence<T>

/** Creates a Sequence that contains a single given element. */
fun <T> sequenceOf(element: T): Sequence<T>

/** Creates an empty Sequence. */
fun <T> sequenceOf(): Sequence<T>
