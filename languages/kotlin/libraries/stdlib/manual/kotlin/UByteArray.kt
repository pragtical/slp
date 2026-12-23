package kotlin

/** Use `UByteArray` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-u-byte-array/index.html). */
class UByteArray : Collection<UByte> {
}

/** Checks if the specified element is contained in this collection. */
fun UByteArray.contains(element: UByte): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun UByteArray.containsAll(elements: Collection<UByte>): Boolean

/** Returns the array element at the given index. This method can be called using the index operator. */
fun UByteArray.get(index: Int): UByte

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun UByteArray.isEmpty(): Boolean

/** Creates an iterator over the elements of the array. */
fun UByteArray.iterator(): Iterator<UByte>

/** Sets the element at the given index to the given value. This method can be called using the index operator. */
fun UByteArray.set(index: Int, value: UByte): Unit

/** Returns the number of elements in the array. */
val UByteArray.size: Int

/** Creates a new array of the specified size, with all elements initialized to zero. */
class UByteArray(size: Int) {
}
