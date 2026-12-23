package kotlin.collections

/** An iterator over a sequence of values of type Float. */
class FloatIterator : Iterator<Float> {
}

/** Construct `FloatIterator` with `FloatIterator()`. */
class FloatIterator() {
}

/** Returns the next element in the iteration. */
fun FloatIterator.next(): Float

/** Returns the next element in the iteration without boxing conversion. */
fun FloatIterator.nextFloat(): Float
