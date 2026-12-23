package kotlin.collections

/** Provides a skeletal implementation of the MutableCollection interface. */
class AbstractMutableCollection<E> : MutableCollection<E> {
}

/** Construct `AbstractMutableCollection` with `AbstractMutableCollection()`. */
class AbstractMutableCollection() {
}

/** Adds the specified element to the collection. */
fun AbstractMutableCollection.add(element: E): Boolean

/** Adds all of the elements of the specified collection to this collection. */
fun AbstractMutableCollection.addAll(elements: Collection<E>): Boolean

/** Removes all elements from this collection. */
fun AbstractMutableCollection.clear(): Unit

/** Checks if the specified element is contained in this collection. */
fun AbstractMutableCollection.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun AbstractMutableCollection.containsAll(elements: Collection<E>): Boolean

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun AbstractMutableCollection.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun AbstractMutableCollection.iterator(): MutableIterator<E>

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun AbstractMutableCollection.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun AbstractMutableCollection.removeAll(elements: Collection<E>): Boolean

/** Retains only the elements in this collection that are contained in the specified collection. */
fun AbstractMutableCollection.retainAll(elements: Collection<E>): Boolean

/** Returns the size of the collection. */
val AbstractMutableCollection.size: Int
