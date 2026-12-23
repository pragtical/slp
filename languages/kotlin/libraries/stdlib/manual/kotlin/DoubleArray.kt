package kotlin

/** An array of doubles. When targeting the JVM, instances of this class are represented as double[]. */
class DoubleArray {
}

/** Construct `DoubleArray` with `DoubleArray(size: Int)`. */
class DoubleArray(size: Int) {
}

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
class DoubleArray(size: Int, init: (Int) -> Double) {
}

/** Returns the array element at the given index. */
fun DoubleArray.get(index: Int): Double

/** Creates a specialized DoubleIterator for iterating over the elements of the array. */
fun DoubleArray.iterator(): DoubleIterator

/** Sets the array element at the given index to the given value. */
fun DoubleArray.set(index: Int, value: Double): Unit

/** Returns the number of elements in the array. */
val DoubleArray.size: Int
