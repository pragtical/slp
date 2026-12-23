package kotlin.collections

/** A dynamic array implementation of MutableList. */
class ArrayList<E> {
}

/** Adds the specified element to the end of this list. */
fun ArrayList.add(element: E): Boolean

/** Inserts an element into the list at the specified index. */
fun ArrayList.add(index: Int, element: E): Unit

/** Adds all of the elements of the specified collection to the end of this list. */
fun ArrayList.addAll(elements: Collection<E>): Boolean

/** Inserts all of the elements of the specified collection elements into this list at the specified index. */
fun ArrayList.addAll(index: Int, elements: Collection<E>): Boolean

/** Creates a new empty ArrayList. */
class ArrayList() {
}

/** Creates a new empty ArrayList with the specified initial capacity. */
class ArrayList(initialCapacity: Int) {
}

/** Creates a new ArrayList filled with the elements of the specified collection. */
class ArrayList(elements: Collection<E>) {
}

/** Returns a view with the JsArray methods to consume it in JavaScript as a regular array. Structural changes in the base list are synchronized with the view, and vice versa. */
fun ArrayList.asJsArrayView(): JsArray<E>

/** Removes all elements from this collection. */
fun ArrayList.clear(): Unit

/** Checks if the specified element is contained in this collection. */
fun ArrayList.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun ArrayList.containsAll(elements: Collection<E>): Boolean

/** Ensures that the capacity of this list is at least equal to the specified minCapacity. */
fun ArrayList.ensureCapacity(minCapacity: Int): Unit

/** Indicates whether some other object is "equal to" this one. */
fun ArrayList.equals(other: Any?): Boolean

/** Returns the element at the specified index in the list. */
fun ArrayList.get(index: Int): E

/** Returns a hash code value for the object. */
fun ArrayList.hashCode(): Int

/** Returns the index of the first occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun ArrayList.indexOf(element: E): Int

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun ArrayList.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun ArrayList.iterator(): MutableIterator<E>

/** Returns the index of the last occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun ArrayList.lastIndexOf(element: E): Int

/** Returns a list iterator over the elements in this list (in proper sequence). */
fun ArrayList.listIterator(): MutableListIterator<E>

/** Returns a list iterator over the elements in this list (in proper sequence), starting at the specified index. */
fun ArrayList.listIterator(index: Int): MutableListIterator<E>

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun ArrayList.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun ArrayList.removeAll(elements: Collection<E>): Boolean

/** Removes an element at the specified index from the list. */
fun ArrayList.removeAt(index: Int): E

/** Removes the range of elements from this list starting from fromIndex and ending with but not including toIndex. */
fun ArrayList.removeRange(fromIndex: Int, toIndex: Int): Unit

/** Retains only the elements in this collection that are contained in the specified collection. */
fun ArrayList.retainAll(elements: Collection<E>): Boolean

/** Replaces the element at the specified position in this list with the specified element. */
fun ArrayList.set(index: Int, element: E): E

/** Returns the size of the collection. */
val ArrayList.size: Int

/** Returns a view of the portion of this list between the specified fromIndex (inclusive) and toIndex (exclusive). The returned list is backed by this list, so changes in the returned list are reflected in this list, and vice versa. */
fun ArrayList.subList(fromIndex: Int, toIndex: Int): MutableList<E>

/** Fills the provided array or creates new array of the same type and fills it with the elements of this collection. */
fun <T> ArrayList.toArray(array: Array<T>): Array<T>

/** Returns new array of type Array<Any?> with the elements of this collection. */
fun ArrayList.toArray(): Array<Any?>

/** Returns a string representation of the object. */
fun ArrayList.toString(): String

/** Attempts to reduce the storage used for this list. */
fun ArrayList.trimToSize(): Unit
