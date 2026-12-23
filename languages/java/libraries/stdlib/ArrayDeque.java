import java.util.ArrayDeque;

/**
 * Resizable-array implementation of the `Deque` interface.
 */
public class ArrayDeque extends AbstractCollection, Deque, Cloneable, Serializable {

  /**
   * Constructs an empty array deque with an initial capacity sufficient to hold 16 elements.
   */
  public ArrayDeque();

  /**
   * Constructs an empty array deque with an initial capacity sufficient to hold the specified number of elements.
   * @param numElements lower bound on initial capacity of the deque
   */
  public ArrayDeque(int numElements);

  /**
   * Constructs a deque containing the elements of the specified collection, in the order they are returned by the collection's iterator.
   * @param c the collection whose elements are to be placed into the deque
   * @throws NullPointerException if the specified collection is null
   */
  public ArrayDeque(Collection<? extends E> c);

  /**
   * Inserts the specified element at the front of this deque.
   * @param e the element to add
   * @throws NullPointerException if the specified element is null
   */
  public void addFirst(E e);

  /**
   * Inserts the specified element at the end of this deque.
   * @param e the element to add
   * @throws NullPointerException if the specified element is null
   */
  public void addLast(E e);

  /**
   * Adds all of the elements in the specified collection at the end of this deque, as if by calling `#addLast` on each one, in the order that they are returned by the collection's iterator.
   * @param c the elements to be inserted into this deque
   * @return `true` if this deque changed as a result of the call
   * @throws NullPointerException if the specified collection or any of its elements are null
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Inserts the specified element at the front of this deque.
   * @param e the element to add
   * @return `true` (as specified by `Deque#offerFirst`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean offerFirst(E e);

  /**
   * Inserts the specified element at the end of this deque.
   * @param e the element to add
   * @return `true` (as specified by `Deque#offerLast`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean offerLast(E e);

  /**
   * Retrieves and removes the first element of this deque.
   * @return the head of this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E removeFirst();

  /**
   * Retrieves and removes the last element of this deque.
   * @return the tail of this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E removeLast();

  /**
   * Retrieves and removes the first element of this deque, or returns `null` if this deque is empty.
   * @return the head of this deque, or `null` if this deque is empty
   */
  public E pollFirst();

  /**
   * Retrieves and removes the last element of this deque, or returns `null` if this deque is empty.
   * @return the tail of this deque, or `null` if this deque is empty
   */
  public E pollLast();

  /**
   * Retrieves, but does not remove, the first element of this deque.
   * @return the head of this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E getFirst();

  /**
   * Retrieves, but does not remove, the last element of this deque.
   * @return the tail of this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E getLast();

  /**
   * Retrieves, but does not remove, the first element of this deque, or returns `null` if this deque is empty.
   * @return the head of this deque, or `null` if this deque is empty
   */
  public E peekFirst();

  /**
   * Retrieves, but does not remove, the last element of this deque, or returns `null` if this deque is empty.
   * @return the tail of this deque, or `null` if this deque is empty
   */
  public E peekLast();

  /**
   * Removes the first occurrence of the specified element in this deque (when traversing the deque from head to tail).
   * @param o element to be removed from this deque, if present
   * @return `true` if the deque contained the specified element
   */
  public boolean removeFirstOccurrence(Object o);

  /**
   * Removes the last occurrence of the specified element in this deque (when traversing the deque from head to tail).
   * @param o element to be removed from this deque, if present
   * @return `true` if the deque contained the specified element
   */
  public boolean removeLastOccurrence(Object o);

  /**
   * Inserts the specified element at the end of this deque.
   * @param e the element to add
   * @return `true` (as specified by `Collection#add`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean add(E e);

  /**
   * Inserts the specified element at the end of this deque.
   * @param e the element to add
   * @return `true` (as specified by `Queue#offer`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean offer(E e);

  /**
   * Retrieves and removes the head of the queue represented by this deque.
   * @return the head of the queue represented by this deque
   */
  public E remove();

  /**
   * Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
   * @return the head of the queue represented by this deque, or `null` if this deque is empty
   */
  public E poll();

  /**
   * Retrieves, but does not remove, the head of the queue represented by this deque.
   * @return the head of the queue represented by this deque
   */
  public E element();

  /**
   * Retrieves, but does not remove, the head of the queue represented by this deque, or returns `null` if this deque is empty.
   * @return the head of the queue represented by this deque, or `null` if this deque is empty
   */
  public E peek();

  /**
   * Pushes an element onto the stack represented by this deque.
   * @param e the element to push
   * @throws NullPointerException if the specified element is null
   */
  public void push(E e);

  /**
   * Pops an element from the stack represented by this deque.
   * @return the element at the front of this deque (which is the top of the stack represented by this deque)
   */
  public E pop();

  /**
   * Returns the number of elements in this deque.
   * @return the number of elements in this deque
   */
  public int size();

  /**
   * Returns `true` if this deque contains no elements.
   * @return `true` if this deque contains no elements
   */
  public boolean isEmpty();

  /**
   * Returns an iterator over the elements in this deque.
   * @return an iterator over the elements in this deque
   */
  public Iterator<E> iterator();

  /**
   * Returns an iterator over the elements in this deque in reverse sequential order.
   * @return an iterator over the elements in this deque in reverse sequence
   */
  public Iterator<E> descendingIterator();

  /**
   * Creates a late-binding and fail-fast `Spliterator` over the elements in this deque.
   * @return a `Spliterator` over the elements in this deque
   */
  public Spliterator<E> spliterator();

  /**
   * Apply `action` to each element in iteration order, when defined. An exception from the action stops traversal.
   */
  public void forEach(Consumer<? super E> action);

  /**
   * Removes all of the elements of this collection that satisfy the given predicate (optional operation).
   * @param filter a predicate which returns `true` for elements to be removed
   * @return `true` if any elements were removed
   * @throws NullPointerException if the specified filter is null
   * @throws UnsupportedOperationException if the `removeIf` operation is not supported by this collection
   */
  public boolean removeIf(Predicate<? super E> filter);

  /**
   * Removes all of this collection's elements that are also contained in the specified collection (optional operation).
   * @param c collection containing elements to be removed from this collection
   * @return `true` if this collection changed as a result of the call
   * @throws UnsupportedOperationException if the `removeAll` operation is not supported by this collection
   * @throws ClassCastException if the types of one or more elements in this collection are incompatible with the specified collection (`optional`)
   * @throws NullPointerException if this collection contains one or more null elements and the specified collection does not support null elements (`optional`) or if the specified collection is null
   */
  public boolean removeAll(Collection<?> c);

  /**
   * Retains only the elements in this collection that are contained in the specified collection (optional operation).
   * @param c collection containing elements to be retained in this collection
   * @return `true` if this collection changed as a result of the call
   * @throws UnsupportedOperationException if the `retainAll` operation is not supported by this collection
   * @throws ClassCastException if the types of one or more elements in this collection are incompatible with the specified collection (`optional`)
   * @throws NullPointerException if this collection contains one or more null elements and the specified collection does not permit null elements (`optional`) or if the specified collection is null
   */
  public boolean retainAll(Collection<?> c);

  /**
   * Returns `true` if this deque contains the specified element.
   * @param o object to be checked for containment in this deque
   * @return `true` if this deque contains the specified element
   */
  public boolean contains(Object o);

  /**
   * Removes a single instance of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if this deque contained the specified element
   */
  public boolean remove(Object o);

  /**
   * Removes all of the elements from this deque.
   */
  public void clear();

  /**
   * Returns an array containing all of the elements in this deque in proper sequence (from first to last element).
   * @return an array containing all of the elements in this deque
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this deque in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of the deque are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose
   * @return an array containing all of the elements in this deque
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this deque
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Returns a copy of this deque.
   * @return a copy of this deque
   */
  public ArrayDeque<E> clone();
}
