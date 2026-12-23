package kotlin

/** An array of shorts. When targeting the JVM, instances of this class are represented as short[]. */
class ShortArray {
}

/** Returns the array element at the given index. */
fun ShortArray.get(index: Int): Short

/** Creates a specialized ShortIterator for iterating over the elements of the array. */
fun ShortArray.iterator(): ShortIterator

/** Sets the array element at the given index to the given value. */
fun ShortArray.set(index: Int, value: Short): Unit

/** Construct `ShortArray` with `ShortArray(size: Int)`. */
class ShortArray(size: Int) {
}

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
class ShortArray(size: Int, init: (Int) -> Short) {
}

/** Returns the number of elements in the array. */
val ShortArray.size: Int
