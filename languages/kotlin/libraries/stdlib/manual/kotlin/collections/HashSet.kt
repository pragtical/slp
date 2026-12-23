package kotlin.collections

/** A hash table implementation of MutableSet. */
class HashSet<E> : MutableSet<E> {
}

/** Adds the specified element to the set. */
fun HashSet.add(element: E): Boolean

/** Adds all of the elements of the specified collection to this collection. */
fun HashSet.addAll(elements: Collection<E>): Boolean

/** Removes all elements from this collection. */
fun HashSet.clear(): Unit

/** Checks if the specified element is contained in this collection. */
fun HashSet.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun HashSet.containsAll(elements: Collection<E>): Boolean

/** Warning since 1.9 */
fun HashSet.getElement(element: E): E?

/** Creates a new empty HashSet. */
class HashSet() {
}

/** Creates a new empty HashSet with the specified initial capacity. */
class HashSet(initialCapacity: Int) {
}

/** Creates a new empty HashSet with the specified initial capacity and load factor. */
class HashSet(initialCapacity: Int, loadFactor: Float) {
}

/** Creates a new HashSet filled with the elements of the specified collection. */
class HashSet(elements: Collection<E>) {
}

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun HashSet.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun HashSet.iterator(): MutableIterator<E>

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun HashSet.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun HashSet.removeAll(elements: Collection<E>): Boolean

/** Retains only the elements in this collection that are contained in the specified collection. */
fun HashSet.retainAll(elements: Collection<E>): Boolean

/** Returns the size of the collection. */
val HashSet.size: Int
