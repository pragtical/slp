package kotlin.collections

/** A hash table implementation of MutableSet that maintains insertion order. */
class LinkedHashSet<E> : MutableSet<E> {
}

/** Adds the specified element to the set. */
fun LinkedHashSet.add(element: E): Boolean

/** Adds all of the elements of the specified collection to this collection. */
fun LinkedHashSet.addAll(elements: Collection<E>): Boolean

/** Removes all elements from this collection. */
fun LinkedHashSet.clear(): Unit

/** Checks if the specified element is contained in this collection. */
fun LinkedHashSet.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun LinkedHashSet.containsAll(elements: Collection<E>): Boolean

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun LinkedHashSet.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun LinkedHashSet.iterator(): MutableIterator<E>

/** Creates a new empty LinkedHashSet. */
class LinkedHashSet() {
}

/** Creates a new empty LinkedHashSet with the specified initial capacity. */
class LinkedHashSet(initialCapacity: Int) {
}

/** Creates a new empty LinkedHashSet with the specified initial capacity and load factor. */
class LinkedHashSet(initialCapacity: Int, loadFactor: Float) {
}

/** Creates a new LinkedHashSet filled with the elements of the specified collection. */
class LinkedHashSet(elements: Collection<E>) {
}

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun LinkedHashSet.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun LinkedHashSet.removeAll(elements: Collection<E>): Boolean

/** Retains only the elements in this collection that are contained in the specified collection. */
fun LinkedHashSet.retainAll(elements: Collection<E>): Boolean

/** Returns the size of the collection. */
val LinkedHashSet.size: Int
