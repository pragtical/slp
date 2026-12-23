import java.util.concurrent.BlockingDeque;

/**
 * A `Deque` that additionally supports blocking operations that wait for the deque to become non-empty when retrieving an element, and wait for space to become available in the deque when storing an element.
 */
public interface BlockingDeque extends BlockingQueue, Deque {

  /**
   * Inserts the specified element at the front of this deque if it is possible to do so immediately without violating capacity restrictions, throwing an `IllegalStateException` if no space is currently available.
   * @param e the element to add
   * @throws NullPointerException if the specified element is null
   */
  public void addFirst(E e);

  /**
   * Inserts the specified element at the end of this deque if it is possible to do so immediately without violating capacity restrictions, throwing an `IllegalStateException` if no space is currently available.
   * @param e the element to add
   * @throws NullPointerException if the specified element is null
   */
  public void addLast(E e);

  /**
   * Inserts the specified element at the front of this deque if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and `false` if no space is currently available.
   * @param e the element to add
   * @throws NullPointerException if the specified element is null
   */
  public boolean offerFirst(E e);

  /**
   * Inserts the specified element at the end of this deque if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and `false` if no space is currently available.
   * @param e the element to add
   * @throws NullPointerException if the specified element is null
   */
  public boolean offerLast(E e);

  /**
   * Inserts the specified element at the front of this deque, waiting if necessary for space to become available.
   * @param e the element to add
   * @throws InterruptedException if interrupted while waiting
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public void putFirst(E e);

  /**
   * Inserts the specified element at the end of this deque, waiting if necessary for space to become available.
   * @param e the element to add
   * @throws InterruptedException if interrupted while waiting
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public void putLast(E e);

  /**
   * Inserts the specified element at the front of this deque, waiting up to the specified wait time if necessary for space to become available.
   * @param e the element to add
   * @param timeout how long to wait before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return `true` if successful, or `false` if the specified waiting time elapses before space is available
   * @throws InterruptedException if interrupted while waiting
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public boolean offerFirst(E e, long timeout, TimeUnit unit);

  /**
   * Inserts the specified element at the end of this deque, waiting up to the specified wait time if necessary for space to become available.
   * @param e the element to add
   * @param timeout how long to wait before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return `true` if successful, or `false` if the specified waiting time elapses before space is available
   * @throws InterruptedException if interrupted while waiting
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public boolean offerLast(E e, long timeout, TimeUnit unit);

  /**
   * Retrieves and removes the first element of this deque, waiting if necessary until an element becomes available.
   * @return the head of this deque
   * @throws InterruptedException if interrupted while waiting
   */
  public E takeFirst();

  /**
   * Retrieves and removes the last element of this deque, waiting if necessary until an element becomes available.
   * @return the tail of this deque
   * @throws InterruptedException if interrupted while waiting
   */
  public E takeLast();

  /**
   * Retrieves and removes the first element of this deque, waiting up to the specified wait time if necessary for an element to become available.
   * @param timeout how long to wait before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return the head of this deque, or `null` if the specified waiting time elapses before an element is available
   * @throws InterruptedException if interrupted while waiting
   */
  public E pollFirst(long timeout, TimeUnit unit);

  /**
   * Retrieves and removes the last element of this deque, waiting up to the specified wait time if necessary for an element to become available.
   * @param timeout how long to wait before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return the tail of this deque, or `null` if the specified waiting time elapses before an element is available
   * @throws InterruptedException if interrupted while waiting
   */
  public E pollLast(long timeout, TimeUnit unit);

  /**
   * Removes the first occurrence of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if an element was removed as a result of this call
   * @throws ClassCastException if the class of the specified element is incompatible with this deque (optional)
   * @throws NullPointerException if the specified element is null (optional)
   */
  public boolean removeFirstOccurrence(Object o);

  /**
   * Removes the last occurrence of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if an element was removed as a result of this call
   * @throws ClassCastException if the class of the specified element is incompatible with this deque (optional)
   * @throws NullPointerException if the specified element is null (optional)
   */
  public boolean removeLastOccurrence(Object o);

  /**
   * Inserts the specified element into the queue represented by this deque (in other words, at the tail of this deque) if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and throwing an `IllegalStateException` if no space is currently available.
   * @param e the element to add
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public boolean add(E e);

  /**
   * Inserts the specified element into the queue represented by this deque (in other words, at the tail of this deque) if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and `false` if no space is currently available.
   * @param e the element to add
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public boolean offer(E e);

  /**
   * Inserts the specified element into the queue represented by this deque (in other words, at the tail of this deque), waiting if necessary for space to become available.
   * @param e the element to add
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public void put(E e);

  /**
   * Inserts the specified element into the queue represented by this deque (in other words, at the tail of this deque), waiting up to the specified wait time if necessary for space to become available.
   * @param e the element to add
   * @return `true` if the element was added to this deque, else `false`
   * @throws ClassCastException if the class of the specified element prevents it from being added to this deque
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this deque
   */
  public boolean offer(E e, long timeout, TimeUnit unit);

  /**
   * Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque).
   * @return the head of the queue represented by this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E remove();

  /**
   * Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
   * @return the head of this deque, or `null` if this deque is empty
   */
  public E poll();

  /**
   * Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque), waiting if necessary until an element becomes available.
   * @return the head of this deque
   * @throws InterruptedException if interrupted while waiting
   */
  public E take();

  /**
   * Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque), waiting up to the specified wait time if necessary for an element to become available.
   * @return the head of this deque, or `null` if the specified waiting time elapses before an element is available
   * @throws InterruptedException if interrupted while waiting
   */
  public E poll(long timeout, TimeUnit unit);

  /**
   * Retrieves, but does not remove, the head of the queue represented by this deque (in other words, the first element of this deque).
   * @return the head of this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E element();

  /**
   * Retrieves, but does not remove, the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
   * @return the head of this deque, or `null` if this deque is empty
   */
  public E peek();

  /**
   * Removes the first occurrence of the specified element from this deque.
   * @param o element to be removed from this deque, if present
   * @return `true` if this deque changed as a result of the call
   * @throws ClassCastException if the class of the specified element is incompatible with this deque (optional)
   * @throws NullPointerException if the specified element is null (optional)
   */
  public boolean remove(Object o);

  /**
   * Returns `true` if this deque contains the specified element.
   * @param o object to be checked for containment in this deque
   * @return `true` if this deque contains the specified element
   * @throws ClassCastException if the class of the specified element is incompatible with this deque (optional)
   * @throws NullPointerException if the specified element is null (optional)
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
   * Pushes an element onto the stack represented by this deque (in other words, at the head of this deque) if it is possible to do so immediately without violating capacity restrictions, throwing an `IllegalStateException` if no space is currently available.
   * @throws NullPointerException if the specified element is null
   */
  public void push(E e);
}
