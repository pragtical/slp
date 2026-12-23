package kotlin.collections

/** An iterator over a sequence of values of type Int. */
class IntIterator : Iterator<Int> {
}

/** Construct `IntIterator` with `IntIterator()`. */
class IntIterator() {
}

/** Returns the next element in the iteration. */
fun IntIterator.next(): Int

/** Returns the next element in the iteration without boxing conversion. */
fun IntIterator.nextInt(): Int
