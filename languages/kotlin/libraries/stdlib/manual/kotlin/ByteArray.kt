package kotlin

/** An array of bytes. When targeting the JVM, instances of this class are represented as byte[]. */
class ByteArray {
}

/** Construct `ByteArray` with `ByteArray(size: Int)`. */
class ByteArray(size: Int) {
}

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
class ByteArray(size: Int, init: (Int) -> Byte) {
}

/** Returns the array element at the given index. */
fun ByteArray.get(index: Int): Byte

/** Creates a specialized ByteIterator for iterating over the elements of the array. */
fun ByteArray.iterator(): ByteIterator

/** Sets the array element at the given index to the given value. */
fun ByteArray.set(index: Int, value: Byte): Unit

/** Returns the number of elements in the array. */
val ByteArray.size: Int
