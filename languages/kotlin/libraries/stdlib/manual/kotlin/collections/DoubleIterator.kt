package kotlin.collections

/** An iterator over a sequence of values of type Double. */
class DoubleIterator : Iterator<Double> {
}

/** Construct `DoubleIterator` with `DoubleIterator()`. */
class DoubleIterator() {
}

/** Returns the next element in the iteration. */
fun DoubleIterator.next(): Double

/** Returns the next element in the iteration without boxing conversion. */
fun DoubleIterator.nextDouble(): Double
