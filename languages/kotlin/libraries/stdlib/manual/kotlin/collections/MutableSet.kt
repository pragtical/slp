package kotlin.collections

/** A generic unordered collection of unique elements that supports adding and removing elements, iterating over them and checking if a collection contains a particular value. */
interface MutableSet<E> : Set<E> , MutableCollection<E> {
}

/** Adds the specified element to the set. */
fun MutableSet.add(element: E): Boolean

/** Adds all of the elements of the specified collection to this collection. */
fun MutableSet.addAll(elements: Collection<E>): Boolean

/** Returns a view with the JsSet methods to consume it in JavaScript as a regular Set. Structural changes in the base set are synchronized with the view, and vice versa. */
fun MutableSet.asJsSetView(): JsSet<E>

/** Removes all elements from this collection. */
fun MutableSet.clear(): Unit

/** Returns an iterator over the elements of this object. */
fun MutableSet.iterator(): MutableIterator<E>

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun MutableSet.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun MutableSet.removeAll(elements: Collection<E>): Boolean

/** Retains only the elements in this collection that are contained in the specified collection. */
fun MutableSet.retainAll(elements: Collection<E>): Boolean
