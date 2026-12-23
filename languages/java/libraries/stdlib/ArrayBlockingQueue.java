import java.util.concurrent.ArrayBlockingQueue;

/**
 * A bounded `blocking queue` backed by an array.
 */
public class ArrayBlockingQueue extends AbstractQueue, BlockingQueue, Serializable {

  /**
   * Creates an `ArrayBlockingQueue` with the given (fixed) capacity and default access policy.
   * @param capacity the capacity of this queue
   * @throws IllegalArgumentException if `capacity < 1`
   */
  public ArrayBlockingQueue(int capacity);

  /**
   * Creates an `ArrayBlockingQueue` with the given (fixed) capacity and the specified access policy.
   * @param capacity the capacity of this queue
   * @param fair if `true` then queue accesses for threads blocked on insertion or removal, are processed in FIFO order; if `false` the access order is unspecified.
   * @throws IllegalArgumentException if `capacity < 1`
   */
  public ArrayBlockingQueue(int capacity, boolean fair);

  /**
   * Creates an `ArrayBlockingQueue` with the given (fixed) capacity, the specified access policy and initially containing the elements of the given collection, added in traversal order of the collection's iterator.
   * @param capacity the capacity of this queue
   * @param fair if `true` then queue accesses for threads blocked on insertion or removal, are processed in FIFO order; if `false` the access order is unspecified.
   * @param c the collection of elements to initially contain
   * @throws IllegalArgumentException if `capacity` is less than `c.size()`, or less than 1.
   * @throws NullPointerException if the specified collection or any of its elements are null
   */
  public ArrayBlockingQueue(int capacity, boolean fair, Collection<? extends E> c);

  /**
   * Inserts the specified element at the tail of this queue if it is possible to do so immediately without exceeding the queue's capacity, returning `true` upon success and throwing an `IllegalStateException` if this queue is full.
   * @param e the element to add
   * @return `true` (as specified by `Collection#add`)
   * @throws IllegalStateException if this queue is full
   * @throws NullPointerException if the specified element is null
   */
  public boolean add(E e);

  /**
   * Inserts the specified element at the tail of this queue if it is possible to do so immediately without exceeding the queue's capacity, returning `true` upon success and `false` if this queue is full.
   * @throws NullPointerException if the specified element is null
   */
  public boolean offer(E e);

  /**
   * Inserts the specified element at the tail of this queue, waiting for space to become available if the queue is full.
   */
  public void put(E e);

  /**
   * Inserts the specified element at the tail of this queue, waiting up to the specified wait time for space to become available if the queue is full.
   */
  public boolean offer(E e, long timeout, TimeUnit unit);

  /**
   * Retrieves and removes the head of this queue, or returns `null` if this queue is empty.
   * @return the head of this queue, or `null` if this queue is empty
   */
  public E poll();

  /**
   * Retrieves and removes the head of this queue, waiting if necessary until an element becomes available.
   * @return the head of this queue
   * @throws InterruptedException if interrupted while waiting
   */
  public E take();

  /**
   * Retrieves and removes the head of this queue, waiting up to the specified wait time if necessary for an element to become available.
   * @param timeout how long to wait before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return the head of this queue, or `null` if the specified waiting time elapses before an element is available
   * @throws InterruptedException if interrupted while waiting
   */
  public E poll(long timeout, TimeUnit unit);

  /**
   * Retrieves, but does not remove, the head of this queue, or returns `null` if this queue is empty.
   * @return the head of this queue, or `null` if this queue is empty
   */
  public E peek();

  /**
   * Returns the number of elements in this queue.
   * @return the number of elements in this queue
   */
  public int size();

  /**
   * Returns the number of additional elements that this queue can ideally (in the absence of memory or resource constraints) accept without blocking.
   */
  public int remainingCapacity();

  /**
   * Removes a single instance of the specified element from this queue, if it is present.
   * @param o element to be removed from this queue, if present
   * @return `true` if this queue changed as a result of the call
   */
  public boolean remove(Object o);

  /**
   * Returns `true` if this queue contains the specified element.
   * @param o object to be checked for containment in this queue
   * @return `true` if this queue contains the specified element
   */
  public boolean contains(Object o);

  /**
   * Returns an array containing all of the elements in this queue, in proper sequence.
   * @return an array containing all of the elements in this queue
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this queue, in proper sequence; the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of the queue are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose
   * @return an array containing all of the elements in this queue
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this queue
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Returns a string representation of this collection.
   * @return a string representation of this collection
   */
  public String toString();

  /**
   * Atomically removes all of the elements from this queue.
   */
  public void clear();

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
   * Returns an iterator over the elements in this queue in proper sequence.
   * @return an iterator over the elements in this queue in proper sequence
   */
  public Iterator<E> iterator();

  /**
   * Returns a `Spliterator` over the elements in this queue.
   * @return a `Spliterator` over the elements in this queue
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
