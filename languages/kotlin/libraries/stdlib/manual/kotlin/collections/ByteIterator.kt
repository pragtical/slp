package kotlin.collections

/** An iterator over a sequence of values of type Byte. */
class ByteIterator : Iterator<Byte> {
}

/** Construct `ByteIterator` with `ByteIterator()`. */
class ByteIterator() {
}

/** Returns the next element in the iteration. */
fun ByteIterator.next(): Byte

/** Returns the next element in the iteration without boxing conversion. */
fun ByteIterator.nextByte(): Byte
