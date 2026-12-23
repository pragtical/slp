import java.util.concurrent.ConcurrentLinkedDeque;

/**
 * An unbounded concurrent `deque` based on linked nodes.
 */
public class ConcurrentLinkedDeque extends AbstractCollection, Deque, Serializable {

  /**
   * Constructs an empty deque.
   */
  public ConcurrentLinkedDeque();

  /**
   * Constructs a deque initially containing the elements of the given collection, added in traversal order of the collection's iterator.
   * @param c the collection of elements to initially contain
   * @throws NullPointerException if the specified collection or any of its elements are null
   */
  public ConcurrentLinkedDeque(Collection<? extends E> c);

  /**
   * Inserts the specified element at the front of this deque.
   * @throws NullPointerException if the specified element is null
   */
  public void addFirst(E e);

  /**
   * Inserts the specified element at the end of this deque.
   * @throws NullPointerException if the specified element is null
   */
  public void addLast(E e);

  /**
   * Inserts the specified element at the front of this deque.
   * @return `true` (as specified by `Deque#offerFirst`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean offerFirst(E e);

  /**
   * Inserts the specified element at the end of this deque.
   * @return `true` (as specified by `Deque#offerLast`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean offerLast(E e);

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
   * Inserts the specified element at the tail of this deque.
   * @return `true` (as specified by `Queue#offer`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean offer(E e);

  /**
   * Inserts the specified element at the tail of this deque.
   * @return `true` (as specified by `Collection#add`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean add(E e);

  /**
   * Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
   * @return the first element of this deque, or `null` if this deque is empty
   */
  public E poll();

  /**
   * Retrieves, but does not remove, the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
   * @return the head of the queue represented by this deque, or `null` if this deque is empty
   */
  public E peek();

  /**
   * Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque).
   * @return the head of the queue represented by this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E remove();

  /**
   * Pops an element from the stack represented by this deque.
   * @return the element at the front of this deque (which is the top of the stack represented by this deque)
   * @throws NoSuchElementException if this deque is empty
   */
  public E pop();

  /**
   * Retrieves, but does not remove, the head of the queue represented by this deque (in other words, the first element of this deque).
   * @return the head of the queue represented by this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E element();

  /**
   * Pushes an element onto the stack represented by this deque (in other words, at the head of this deque) if it is possible to do so immediately without violating capacity restrictions, throwing an `IllegalStateException` if no space is currently available.
   * @param e the element to push
   * @throws IllegalStateException if the element cannot be added at this time due to capacity restrictions
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public void push(E e);

  /**
   * Removes the first occurrence of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if the deque contained the specified element
   * @throws NullPointerException if the specified element is null
   */
  public boolean removeFirstOccurrence(Object o);

  /**
   * Removes the last occurrence of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if the deque contained the specified element
   * @throws NullPointerException if the specified element is null
   */
  public boolean removeLastOccurrence(Object o);

  /**
   * Returns `true` if this deque contains the specified element.
   * @param o element whose presence in this deque is to be tested
   * @return `true` if this deque contains the specified element
   */
  public boolean contains(Object o);

  /**
   * Returns `true` if this collection contains no elements.
   * @return `true` if this collection contains no elements
   */
  public boolean isEmpty();

  /**
   * Returns the number of elements in this deque.
   * @return the number of elements in this deque
   */
  public int size();

  /**
   * Removes the first occurrence of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if the deque contained the specified element
   * @throws NullPointerException if the specified element is null
   */
  public boolean remove(Object o);

  /**
   * Appends all of the elements in the specified collection to the end of this deque, in the order that they are returned by the specified collection's iterator.
   * @param c the elements to be inserted into this deque
   * @return `true` if this deque changed as a result of the call
   * @throws NullPointerException if the specified collection or any of its elements are null
   * @throws IllegalArgumentException if the collection is this deque
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Removes all of the elements from this deque.
   */
  public void clear();

  /**
   * Returns a string representation of this collection.
   * @return a string representation of this collection
   */
  public String toString();

  /**
   * Returns an array containing all of the elements in this deque, in proper sequence (from first to last element).
   * @return an array containing all of the elements in this deque
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this deque, in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of the deque are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose
   * @return an array containing all of the elements in this deque
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this deque
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Returns an iterator over the elements in this deque in proper sequence.
   * @return an iterator over the elements in this deque in proper sequence
   */
  public Iterator<E> iterator();

  /**
   * Returns an iterator over the elements in this deque in reverse sequential order.
   * @return an iterator over the elements in this deque in reverse order
   */
  public Iterator<E> descendingIterator();

  /**
   * Returns a `Spliterator` over the elements in this deque.
   * @return a `Spliterator` over the elements in this deque
   */
  public Spliterator<E> spliterator();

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
   * Apply `action` to each element in iteration order, when defined. An exception from the action stops traversal.
   */
  public void forEach(Consumer<? super E> action);
}
