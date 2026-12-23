package kotlin.collections

/** An iterator over a sequence of values of type Boolean. */
class BooleanIterator : Iterator<Boolean> {
}

/** Construct `BooleanIterator` with `BooleanIterator()`. */
class BooleanIterator() {
}

/** Returns the next element in the iteration. */
fun BooleanIterator.next(): Boolean

/** Returns the next element in the iteration without boxing conversion. */
fun BooleanIterator.nextBoolean(): Boolean
