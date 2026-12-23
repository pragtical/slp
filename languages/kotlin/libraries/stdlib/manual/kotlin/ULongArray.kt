package kotlin

/** Use `ULongArray` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-long-array/index.html). */
class ULongArray : Collection<ULong> {
}

/** Checks if the specified element is contained in this collection. */
fun ULongArray.contains(element: ULong): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun ULongArray.containsAll(elements: Collection<ULong>): Boolean

/** Returns the array element at the given index. This method can be called using the index operator. */
fun ULongArray.get(index: Int): ULong

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun ULongArray.isEmpty(): Boolean

/** Creates an iterator over the elements of the array. */
fun ULongArray.iterator(): Iterator<ULong>

/** Sets the element at the given index to the given value. This method can be called using the index operator. */
fun ULongArray.set(index: Int, value: ULong): Unit

/** Returns the number of elements in the array. */
val ULongArray.size: Int

/** Creates a new array of the specified size, with all elements initialized to zero. */
class ULongArray(size: Int) {
}
