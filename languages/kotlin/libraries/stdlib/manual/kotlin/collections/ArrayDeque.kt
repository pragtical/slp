package kotlin.collections

/** Resizable-array implementation of the deque data structure. */
class ArrayDeque<E> : AbstractMutableList<E> {
}

/** Adds the specified element to the end of this list. */
fun ArrayDeque.add(element: E): Boolean

/** Inserts an element into the list at the specified index. */
fun ArrayDeque.add(index: Int, element: E): Unit

/** Adds all of the elements of the specified collection to the end of this list. */
fun ArrayDeque.addAll(elements: Collection<E>): Boolean

/** Inserts all of the elements of the specified collection elements into this list at the specified index. */
fun ArrayDeque.addAll(index: Int, elements: Collection<E>): Boolean

/** Prepends the specified element to this deque. */
fun ArrayDeque.addFirst(element: E): Unit

/** Appends the specified element to this deque. */
fun ArrayDeque.addLast(element: E): Unit

/** Constructs an empty deque with specified initialCapacity, or throws IllegalArgumentException if initialCapacity is negative. */
class ArrayDeque(initialCapacity: Int) {
}

/** Constructs an empty deque. */
class ArrayDeque() {
}

/** Constructs a deque that contains the same elements as the specified elements collection in the same order. */
class ArrayDeque(elements: Collection<E>) {
}

/** Removes all elements from this collection. */
fun ArrayDeque.clear(): Unit

/** Checks if the specified element is contained in this collection. */
fun ArrayDeque.contains(element: E): Boolean

/** Returns the first element, or throws NoSuchElementException if this deque is empty. */
fun ArrayDeque.first(): E

/** Returns the first element, or null if this deque is empty. */
fun ArrayDeque.firstOrNull(): E?

/** Returns the element at the specified index in the list. */
fun ArrayDeque.get(index: Int): E

/** Returns the index of the first occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun ArrayDeque.indexOf(element: E): Int

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun ArrayDeque.isEmpty(): Boolean

/** Returns the last element, or throws NoSuchElementException if this deque is empty. */
fun ArrayDeque.last(): E

/** Returns the index of the last occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun ArrayDeque.lastIndexOf(element: E): Int

/** Returns the last element, or null if this deque is empty. */
fun ArrayDeque.lastOrNull(): E?

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun ArrayDeque.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun ArrayDeque.removeAll(elements: Collection<E>): Boolean

/** Removes an element at the specified index from the list. */
fun ArrayDeque.removeAt(index: Int): E

/** Removes the first element from this deque and returns that removed element, or throws NoSuchElementException if this deque is empty. */
fun ArrayDeque.removeFirst(): E

/** Removes the first element from this deque and returns that removed element, or returns null if this deque is empty. */
fun ArrayDeque.removeFirstOrNull(): E?

/** Removes the last element from this deque and returns that removed element, or throws NoSuchElementException if this deque is empty. */
fun ArrayDeque.removeLast(): E

/** Removes the last element from this deque and returns that removed element, or returns null if this deque is empty. */
fun ArrayDeque.removeLastOrNull(): E?

/** Removes the range of elements from this list starting from fromIndex and ending with but not including toIndex. */
fun ArrayDeque.removeRange(fromIndex: Int, toIndex: Int): Unit

/** Retains only the elements in this collection that are contained in the specified collection. */
fun ArrayDeque.retainAll(elements: Collection<E>): Boolean

/** Replaces the element at the specified position in this list with the specified element. */
fun ArrayDeque.set(index: Int, element: E): E

/** Returns the size of the collection. */
var ArrayDeque.size: Int

/** Use `ArrayDeque.toArray(array: Array<T>)` to obtain `Array<T>`. */
fun <T> ArrayDeque.toArray(array: Array<T>): Array<T>

/** Use `ArrayDeque.toArray()` to obtain `Array<Any?>`. */
fun ArrayDeque.toArray(): Array<Any?>
