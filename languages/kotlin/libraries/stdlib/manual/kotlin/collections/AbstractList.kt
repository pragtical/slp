package kotlin.collections

/** Provides a skeletal implementation of the read-only List interface. */
class AbstractList<out E> : AbstractCollection<E> , List<E> {
}

/** the type of elements contained in the list. The list is covariant in its element type. */
class AbstractList() {
}

/** Checks if the two specified lists are structurally equal to one another. */
fun AbstractList.equals(other: Any?): Boolean

/** Returns the element at the specified index in the list. */
fun AbstractList.get(index: Int): E

/** Returns the hash code value for this list. */
fun AbstractList.hashCode(): Int

/** Returns the index of the first occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun AbstractList.indexOf(element: E): Int

/** Returns an iterator over the elements of this object. */
fun AbstractList.iterator(): Iterator<E>

/** Returns the index of the last occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun AbstractList.lastIndexOf(element: E): Int

/** Returns a list iterator over the elements in this list (in proper sequence). */
fun AbstractList.listIterator(): ListIterator<E>

/** Returns a list iterator over the elements in this list (in proper sequence), starting at the specified index. */
fun AbstractList.listIterator(index: Int): ListIterator<E>

/** Returns the size of the collection. */
val AbstractList.size: Int

/** Returns a view of the portion of this list between the specified fromIndex (inclusive) and toIndex (exclusive). The returned list is backed by this list, so non-structural changes in the returned list are reflected in this list, and vice versa. */
fun AbstractList.subList(fromIndex: Int, toIndex: Int): List<E>
