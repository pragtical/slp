package kotlin

/** An array of ints. When targeting the JVM, instances of this class are represented as int[]. */
class IntArray {
}

/** Returns the array element at the given index. */
fun IntArray.get(index: Int): Int

/** Construct `IntArray` with `IntArray(size: Int)`. */
class IntArray(size: Int) {
}

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
class IntArray(size: Int, init: (Int) -> Int) {
}

/** Creates a specialized IntIterator for iterating over the elements of the array. */
fun IntArray.iterator(): IntIterator

/** Sets the array element at the given index to the given value. */
fun IntArray.set(index: Int, value: Int): Unit

/** Returns the number of elements in the array. */
val IntArray.size: Int
