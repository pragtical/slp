package kotlin

/** An array of booleans. When targeting the JVM, instances of this class are represented as boolean[]. */
class BooleanArray {
}

/** Construct `BooleanArray` with `BooleanArray(size: Int)`. */
class BooleanArray(size: Int) {
}

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
class BooleanArray(size: Int, init: (Int) -> Boolean) {
}

/** Returns the array element at the given index. */
fun BooleanArray.get(index: Int): Boolean

/** Creates a specialized BooleanIterator for iterating over the elements of the array. */
fun BooleanArray.iterator(): BooleanIterator

/** Sets the array element at the given index to the given value. */
fun BooleanArray.set(index: Int, value: Boolean): Unit

/** Returns the number of elements in the array. */
val BooleanArray.size: Int
