import java.util.Deque;

/**
 * A linear collection that supports element insertion and removal at both ends.
 */
public interface Deque extends Queue, SequencedCollection {

  /**
   * Inserts the specified element at the front of this deque if it is possible to do so immediately without violating capacity restrictions, throwing an `IllegalStateException` if no space is currently available.
   * @param e the element to add
   * @throws IllegalStateException if the element cannot be added at this time due to capacity restrictions
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public void addFirst(E e);

  /**
   * Inserts the specified element at the end of this deque if it is possible to do so immediately without violating capacity restrictions, throwing an `IllegalStateException` if no space is currently available.
   * @param e the element to add
   * @throws IllegalStateException if the element cannot be added at this time due to capacity restrictions
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public void addLast(E e);

  /**
   * Inserts the specified element at the front of this deque unless it would violate capacity restrictions.
   * @param e the element to add
   * @return `true` if the element was added to this deque, else `false`
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public boolean offerFirst(E e);

  /**
   * Inserts the specified element at the end of this deque unless it would violate capacity restrictions.
   * @param e the element to add
   * @return `true` if the element was added to this deque, else `false`
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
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
   * Removes the first occurrence of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if an element was removed as a result of this call
   * @throws ClassCastException if the class of the specified element is incompatible with this deque (`optional`)
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements (`optional`)
   */
  public boolean removeFirstOccurrence(Object o);

  /**
   * Removes the last occurrence of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if an element was removed as a result of this call
   * @throws ClassCastException if the class of the specified element is incompatible with this deque (`optional`)
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements (`optional`)
   */
  public boolean removeLastOccurrence(Object o);

  /**
   * Inserts the specified element into the queue represented by this deque (in other words, at the tail of this deque) if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and throwing an `IllegalStateException` if no space is currently available.
   * @param e the element to add
   * @return `true` (as specified by `Collection#add`)
   * @throws IllegalStateException if the element cannot be added at this time due to capacity restrictions
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public boolean add(E e);

  /**
   * Inserts the specified element into the queue represented by this deque (in other words, at the tail of this deque) if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and `false` if no space is currently available.
   * @param e the element to add
   * @return `true` if the element was added to this deque, else `false`
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public boolean offer(E e);

  /**
   * Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque).
   * @return the head of the queue represented by this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E remove();

  /**
   * Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
   * @return the first element of this deque, or `null` if this deque is empty
   */
  public E poll();

  /**
   * Retrieves, but does not remove, the head of the queue represented by this deque (in other words, the first element of this deque).
   * @return the head of the queue represented by this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E element();

  /**
   * Retrieves, but does not remove, the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
   * @return the head of the queue represented by this deque, or `null` if this deque is empty
   */
  public E peek();

  /**
   * Adds all of the elements in the specified collection at the end of this deque, as if by calling `#addLast` on each one, in the order that they are returned by the collection's iterator.
   * @param c the elements to be inserted into this deque
   * @return `true` if this deque changed as a result of the call
   * @throws IllegalStateException if not all the elements can be added at this time due to insertion restrictions
   * @throws ClassCastException if the class of an element of the specified collection prevents it from being added to this deque
   * @throws NullPointerException if the specified collection contains a null element and this deque does not permit null elements, or if the specified collection is null
   * @throws IllegalArgumentException if some property of an element of the specified collection prevents it from being added to this deque
   */
  public boolean addAll(Collection<? extends E> c);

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
   * Pops an element from the stack represented by this deque.
   * @return the element at the front of this deque (which is the top of the stack represented by this deque)
   * @throws NoSuchElementException if this deque is empty
   */
  public E pop();

  /**
   * Removes the first occurrence of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if an element was removed as a result of this call
   * @throws ClassCastException if the class of the specified element is incompatible with this deque (`optional`)
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements (`optional`)
   */
  public boolean remove(Object o);

  /**
   * Returns `true` if this deque contains the specified element.
   * @param o element whose presence in this deque is to be tested
   * @return `true` if this deque contains the specified element
   * @throws ClassCastException if the class of the specified element is incompatible with this deque (`optional`)
   * @throws NullPointerException if the specified element is null and this deque does not permit null elements (`optional`)
   */
  public boolean contains(Object o);

  /**
   * Returns the number of elements in this deque.
   * @return the number of elements in this deque
   */
  public int size();

  /**
   * Returns an iterator over the elements in this deque in proper sequence.
   * @return an iterator over the elements in this deque in proper sequence
   */
  public Iterator<E> iterator();

  /**
   * Returns an iterator over the elements in this deque in reverse sequential order.
   * @return an iterator over the elements in this deque in reverse sequence
   */
  public Iterator<E> descendingIterator();

  /**
   * Returns a reverse-ordered view of this collection.
   * @return a reverse-ordered view of this collection
   */
  public Deque<E> reversed();
}
