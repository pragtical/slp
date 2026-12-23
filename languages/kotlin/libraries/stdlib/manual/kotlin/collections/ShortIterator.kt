package kotlin.collections

/** An iterator over a sequence of values of type Short. */
class ShortIterator : Iterator<Short> {
}

/** Returns the next element in the iteration. */
fun ShortIterator.next(): Short

/** Returns the next element in the iteration without boxing conversion. */
fun ShortIterator.nextShort(): Short

/** Construct `ShortIterator` with `ShortIterator()`. */
class ShortIterator() {
}
