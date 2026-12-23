package kotlin.collections

/** An iterator over a sequence of values of type Long. */
class LongIterator : Iterator<Long> {
}

/** Construct `LongIterator` with `LongIterator()`. */
class LongIterator() {
}

/** Returns the next element in the iteration. */
fun LongIterator.next(): Long

/** Returns the next element in the iteration without boxing conversion. */
fun LongIterator.nextLong(): Long
