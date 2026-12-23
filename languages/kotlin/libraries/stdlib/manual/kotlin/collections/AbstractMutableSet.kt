package kotlin.collections

/** Provides a skeletal implementation of the MutableSet interface. */
class AbstractMutableSet<E> : MutableSet<E> {
}

/** Construct `AbstractMutableSet` with `AbstractMutableSet()`. */
class AbstractMutableSet() {
}

/** Adds the specified element to the set. */
fun AbstractMutableSet.add(element: E): Boolean

/** Adds all of the elements of the specified collection to this collection. */
fun AbstractMutableSet.addAll(elements: Collection<E>): Boolean

/** Removes all elements from this collection. */
fun AbstractMutableSet.clear(): Unit

/** Checks if the specified element is contained in this collection. */
fun AbstractMutableSet.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun AbstractMutableSet.containsAll(elements: Collection<E>): Boolean

/** Compares this set with another set instance with the unordered structural equality. */
fun AbstractMutableSet.equals(other: Any?): Boolean

/** Returns the hash code value for this set. */
fun AbstractMutableSet.hashCode(): Int

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun AbstractMutableSet.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun AbstractMutableSet.iterator(): MutableIterator<E>

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun AbstractMutableSet.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun AbstractMutableSet.removeAll(elements: Collection<E>): Boolean

/** Retains only the elements in this collection that are contained in the specified collection. */
fun AbstractMutableSet.retainAll(elements: Collection<E>): Boolean

/** Returns the size of the collection. */
val AbstractMutableSet.size: Int
