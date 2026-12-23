package kotlin.collections

/** Provides a skeletal implementation of the MutableList interface. */
class AbstractMutableList<E> : MutableList<E> {
}

/** Construct `AbstractMutableList` with `AbstractMutableList()`. */
class AbstractMutableList() {
}

/** Adds the specified element to the end of this list. */
fun AbstractMutableList.add(element: E): Boolean

/** Inserts an element into the list at the specified index. */
fun AbstractMutableList.add(index: Int, element: E): Unit

/** Adds all of the elements of the specified collection to the end of this list. */
fun AbstractMutableList.addAll(elements: Collection<E>): Boolean

/** Inserts all of the elements of the specified collection elements into this list at the specified index. */
fun AbstractMutableList.addAll(index: Int, elements: Collection<E>): Boolean

/** Removes all elements from this collection. */
fun AbstractMutableList.clear(): Unit

/** Checks if the specified element is contained in this collection. */
fun AbstractMutableList.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun AbstractMutableList.containsAll(elements: Collection<E>): Boolean

/** Checks if the two specified lists are structurally equal to one another. */
fun AbstractMutableList.equals(other: Any?): Boolean

/** Returns the hash code value for this list. */
fun AbstractMutableList.hashCode(): Int

/** Returns the index of the first occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun AbstractMutableList.indexOf(element: E): Int

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun AbstractMutableList.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun AbstractMutableList.iterator(): MutableIterator<E>

/** Returns the index of the last occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun AbstractMutableList.lastIndexOf(element: E): Int

/** Returns a list iterator over the elements in this list (in proper sequence). */
fun AbstractMutableList.listIterator(): MutableListIterator<E>

/** Returns a list iterator over the elements in this list (in proper sequence), starting at the specified index. */
fun AbstractMutableList.listIterator(index: Int): MutableListIterator<E>

/** The number of times this list is structurally modified. */
var AbstractMutableList.modCount: Int

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun AbstractMutableList.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun AbstractMutableList.removeAll(elements: Collection<E>): Boolean

/** Removes an element at the specified index from the list. */
fun AbstractMutableList.removeAt(index: Int): E

/** Removes the range of elements from this list starting from fromIndex and ending with but not including toIndex. */
fun AbstractMutableList.removeRange(fromIndex: Int, toIndex: Int): Unit

/** Retains only the elements in this collection that are contained in the specified collection. */
fun AbstractMutableList.retainAll(elements: Collection<E>): Boolean

/** Replaces the element at the specified position in this list with the specified element. */
fun AbstractMutableList.set(index: Int, element: E): E

/** Returns a view of the portion of this list between the specified fromIndex (inclusive) and toIndex (exclusive). The returned list is backed by this list, so changes in the returned list are reflected in this list, and vice versa. */
fun AbstractMutableList.subList(fromIndex: Int, toIndex: Int): MutableList<E>
