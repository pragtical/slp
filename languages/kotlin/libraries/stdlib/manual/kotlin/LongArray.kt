package kotlin

/** An array of longs. When targeting the JVM, instances of this class are represented as long[]. */
class LongArray {
}

/** Returns the array element at the given index. */
fun LongArray.get(index: Int): Long

/** Creates a specialized LongIterator for iterating over the elements of the array. */
fun LongArray.iterator(): LongIterator

/** Construct `LongArray` with `LongArray(size: Int)`. */
class LongArray(size: Int) {
}

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
class LongArray(size: Int, init: (Int) -> Long) {
}

/** Sets the array element at the given index to the given value. */
fun LongArray.set(index: Int, value: Long): Unit

/** Returns the number of elements in the array. */
val LongArray.size: Int
