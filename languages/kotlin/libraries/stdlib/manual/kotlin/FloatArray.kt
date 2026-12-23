package kotlin

/** An array of floats. When targeting the JVM, instances of this class are represented as float[]. */
class FloatArray {
}

/** Construct `FloatArray` with `FloatArray(size: Int)`. */
class FloatArray(size: Int) {
}

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
class FloatArray(size: Int, init: (Int) -> Float) {
}

/** Returns the array element at the given index. */
fun FloatArray.get(index: Int): Float

/** Creates a specialized FloatIterator for iterating over the elements of the array. */
fun FloatArray.iterator(): FloatIterator

/** Sets the array element at the given index to the given value. */
fun FloatArray.set(index: Int, value: Float): Unit

/** Returns the number of elements in the array. */
val FloatArray.size: Int
