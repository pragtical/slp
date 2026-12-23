import java.util.concurrent.LinkedBlockingDeque;

/**
 * An optionally-bounded `blocking deque` based on linked nodes.
 */
public class LinkedBlockingDeque extends AbstractQueue, BlockingDeque, Serializable {

  /**
   * Creates a `LinkedBlockingDeque` with a capacity of `Integer#MAX_VALUE`.
   */
  public LinkedBlockingDeque();

  /**
   * Creates a `LinkedBlockingDeque` with the given (fixed) capacity.
   * @param capacity the capacity of this deque
   * @throws IllegalArgumentException if `capacity` is less than 1
   */
  public LinkedBlockingDeque(int capacity);

  /**
   * Creates a `LinkedBlockingDeque` with a capacity of `Integer#MAX_VALUE`, initially containing the elements of the given collection, added in traversal order of the collection's iterator.
   * @param c the collection of elements to initially contain
   * @throws NullPointerException if the specified collection or any of its elements are null
   */
  public LinkedBlockingDeque(Collection<? extends E> c);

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
   * Inserts the specified element at the end of this deque unless it would violate capacity restrictions.
   * @throws IllegalStateException if this deque is full
   * @throws NullPointerException if the specified element is null
   */
  public boolean add(E e);

  /**
   * {@inheritDoc BlockingDeque}
   * @throws NullPointerException if the specified element is null
   * @return {@inheritDoc BlockingDeque}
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
   * Retrieves and removes the head of the queue represented by this deque.
   * @return the head of the queue represented by this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E remove();

  /**
   * {@inheritDoc BlockingDeque}
   * @return {@inheritDoc BlockingDeque}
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
   * Retrieves, but does not remove, the head of the queue represented by this deque.
   * @return the head of the queue represented by this deque
   * @throws NoSuchElementException if this deque is empty
   */
  public E element();

  /**
   * {@inheritDoc BlockingDeque}
   * @return {@inheritDoc BlockingDeque}
   */
  public E peek();

  /**
   * Returns the number of additional elements that this deque can ideally (in the absence of memory or resource constraints) accept without blocking.
   */
  public int remainingCapacity();

  /**
   * Removes all available elements from this queue and adds them to the given collection.
   * @param c the collection to transfer elements into
   * @return the number of elements transferred
   * @throws UnsupportedOperationException if addition of elements is not supported by the specified collection
   * @throws ClassCastException if the class of an element of this queue prevents it from being added to the specified collection
   * @throws NullPointerException if the specified collection is null
   * @throws IllegalArgumentException if the specified collection is this queue, or some property of an element of this queue prevents it from being added to the specified collection
   */
  public int drainTo(Collection<? super E> c);

  /**
   * Removes at most the given number of available elements from this queue and adds them to the given collection.
   * @param c the collection to transfer elements into
   * @param maxElements the maximum number of elements to transfer
   * @return the number of elements transferred
   * @throws UnsupportedOperationException if addition of elements is not supported by the specified collection
   * @throws ClassCastException if the class of an element of this queue prevents it from being added to the specified collection
   * @throws NullPointerException if the specified collection is null
   * @throws IllegalArgumentException if the specified collection is this queue, or some property of an element of this queue prevents it from being added to the specified collection
   */
  public int drainTo(Collection<? super E> c, int maxElements);

  /**
   * Pushes an element onto the stack represented by this deque (in other words, at the head of this deque) if it is possible to do so immediately without violating capacity restrictions, throwing an `IllegalStateException` if no space is currently available.
   * @throws NullPointerException if the specified element is null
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
   * @return `true` if this deque changed as a result of the call
   */
  public boolean remove(Object o);

  /**
   * Returns the number of elements in this deque.
   * @return the number of elements in this deque
   */
  public int size();

  /**
   * Returns `true` if this deque contains the specified element.
   * @param o object to be checked for containment in this deque
   * @return `true` if this deque contains the specified element
   */
  public boolean contains(Object o);

  /**
   * Appends all of the elements in the specified collection to the end of this deque, in the order that they are returned by the specified collection's iterator.
   * @param c the elements to be inserted into this deque
   * @return `true` if this deque changed as a result of the call
   * @throws NullPointerException if the specified collection or any of its elements are null
   * @throws IllegalArgumentException if the collection is this deque
   * @throws IllegalStateException if this deque is full
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Returns an array containing all of the elements in this deque, in proper sequence (from first to last element).
   * @return an array containing all of the elements in this deque
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this deque, in proper sequence; the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of the deque are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose
   * @return an array containing all of the elements in this deque
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this deque
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Returns a string representation of this collection.
   * @return a string representation of this collection
   */
  public String toString();

  /**
   * Atomically removes all of the elements from this deque.
   */
  public void clear();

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
}
