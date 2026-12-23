package kotlin.collections

/** Provides a skeletal implementation of the read-only Collection interface. */
class AbstractCollection<out E> : Collection<E> {
}

/** the type of elements contained in the collection. The collection is covariant in its element type. */
class AbstractCollection() {
}

/** Checks if the specified element is contained in this collection. */
fun AbstractCollection.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun AbstractCollection.containsAll(elements: Collection<E>): Boolean

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun AbstractCollection.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun AbstractCollection.iterator(): Iterator<E>

/** Returns the size of the collection. */
val AbstractCollection.size: Int

/** Returns new array of type Array<Any?> with the elements of this collection. */
fun AbstractCollection.toArray(): Array<Any?>

/** Fills the provided array or creates new array of the same type and fills it with the elements of this collection. */
fun <T> AbstractCollection.toArray(array: Array<T>): Array<T>

/** Returns a string representation of the object. */
fun AbstractCollection.toString(): String
