package kotlin

/** Use `UIntArray` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-int-array/index.html). */
class UIntArray : Collection<UInt> {
}

/** Checks if the specified element is contained in this collection. */
fun UIntArray.contains(element: UInt): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun UIntArray.containsAll(elements: Collection<UInt>): Boolean

/** Returns the array element at the given index. This method can be called using the index operator. */
fun UIntArray.get(index: Int): UInt

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun UIntArray.isEmpty(): Boolean

/** Creates an iterator over the elements of the array. */
fun UIntArray.iterator(): Iterator<UInt>

/** Sets the element at the given index to the given value. This method can be called using the index operator. */
fun UIntArray.set(index: Int, value: UInt): Unit

/** Returns the number of elements in the array. */
val UIntArray.size: Int

/** Creates a new array of the specified size, with all elements initialized to zero. */
class UIntArray(size: Int) {
}
