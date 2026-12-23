package kotlin

/** A generic array of objects. When targeting the JVM, instances of this class are represented as T[]. Array instances can be created using the arrayOf, arrayOfNulls and emptyArray standard library functions. */
class Array<T> {
}

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
class Array(size: Int, init: (Int) -> T) {
}

/** Returns the array element at the given index. */
fun Array.get(index: Int): T

/** Creates an Iterator for iterating over the elements of the array. */
fun Array.iterator(): Iterator<T>

/** Sets the array element at the given index to the given value. */
fun Array.set(index: Int, value: T): Unit

/** Returns the number of elements in the array. */
val Array.size: Int
