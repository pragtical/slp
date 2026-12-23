package kotlin

/** An array of chars. When targeting the JVM, instances of this class are represented as char[]. */
class CharArray {
}

/** Construct `CharArray` with `CharArray(size: Int)`. */
class CharArray(size: Int) {
}

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
class CharArray(size: Int, init: (Int) -> Char) {
}

/** Returns the array element at the given index. */
fun CharArray.get(index: Int): Char

/** Creates a specialized CharIterator for iterating over the elements of the array. */
fun CharArray.iterator(): CharIterator

/** Sets the array element at the given index to the given value. */
fun CharArray.set(index: Int, value: Char): Unit

/** Returns the number of elements in the array. */
val CharArray.size: Int
