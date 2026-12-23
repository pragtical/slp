package kotlin.collections

/** An iterator over a sequence of values of type Char. */
class CharIterator : Iterator<Char> {
}

/** Construct `CharIterator` with `CharIterator()`. */
class CharIterator() {
}

/** Returns the next element in the iteration. */
fun CharIterator.next(): Char

/** Returns the next element in the iteration without boxing conversion. */
fun CharIterator.nextChar(): Char
