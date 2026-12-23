package kotlin

/** Use `UShortArray` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-short-array/index.html). */
class UShortArray : Collection<UShort> {
}

/** Checks if the specified element is contained in this collection. */
fun UShortArray.contains(element: UShort): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun UShortArray.containsAll(elements: Collection<UShort>): Boolean

/** Returns the array element at the given index. This method can be called using the index operator. */
fun UShortArray.get(index: Int): UShort

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun UShortArray.isEmpty(): Boolean

/** Creates an iterator over the elements of the array. */
fun UShortArray.iterator(): Iterator<UShort>

/** Sets the element at the given index to the given value. This method can be called using the index operator. */
fun UShortArray.set(index: Int, value: UShort): Unit

/** Returns the number of elements in the array. */
val UShortArray.size: Int

/** Creates a new array of the specified size, with all elements initialized to zero. */
class UShortArray(size: Int) {
}
