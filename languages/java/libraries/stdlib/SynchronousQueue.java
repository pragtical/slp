import java.util.concurrent.SynchronousQueue;

/**
 * A `blocking queue` in which each insert operation must wait for a corresponding remove operation by another thread, and vice versa.
 */
public class SynchronousQueue extends AbstractQueue, BlockingQueue, Serializable {

  /**
   * Creates a `SynchronousQueue` with nonfair access policy.
   */
  public SynchronousQueue();

  /**
   * Creates a `SynchronousQueue` with the specified fairness policy.
   * @param fair if true, waiting threads contend in FIFO order for access; otherwise the order is unspecified.
   */
  public SynchronousQueue(boolean fair);

  /**
   * Adds the specified element to this queue, waiting if necessary for another thread to receive it.
   */
  public void put(E e);

  /**
   * Inserts the specified element into this queue, waiting if necessary up to the specified wait time for another thread to receive it.
   * @return `true` if successful, or `false` if the specified waiting time elapses before a consumer appears
   */
  public boolean offer(E e, long timeout, TimeUnit unit);

  /**
   * Inserts the specified element into this queue, if another thread is waiting to receive it.
   * @param e the element to add
   * @return `true` if the element was added to this queue, else `false`
   * @throws NullPointerException if the specified element is null
   */
  public boolean offer(E e);

  /**
   * Retrieves and removes the head of this queue, waiting if necessary for another thread to insert it.
   * @return the head of this queue
   */
  public E take();

  /**
   * Retrieves and removes the head of this queue, waiting if necessary up to the specified wait time, for another thread to insert it.
   * @return the head of this queue, or `null` if the specified waiting time elapses before an element is present
   */
  public E poll(long timeout, TimeUnit unit);

  /**
   * Retrieves and removes the head of this queue, if another thread is currently making an element available.
   * @return the head of this queue, or `null` if no element is available
   */
  public E poll();

  /**
   * Always returns `true`.
   * @return `true`
   */
  public boolean isEmpty();

  /**
   * Always returns zero.
   * @return zero
   */
  public int size();

  /**
   * Always returns zero.
   * @return zero
   */
  public int remainingCapacity();

  /**
   * Does nothing.
   */
  public void clear();

  /**
   * Always returns `false`.
   * @param o the element
   * @return `false`
   */
  public boolean contains(Object o);

  /**
   * Always returns `false`.
   * @param o the element to remove
   * @return `false`
   */
  public boolean remove(Object o);

  /**
   * Returns `false` unless the given collection is empty.
   * @param c the collection
   * @return `false` unless given collection is empty
   */
  public boolean containsAll(Collection<?> c);

  /**
   * Always returns `false`.
   * @param c the collection
   * @return `false`
   */
  public boolean removeAll(Collection<?> c);

  /**
   * Always returns `false`.
   * @param c the collection
   * @return `false`
   */
  public boolean retainAll(Collection<?> c);

  /**
   * Always returns `null`.
   * @return `null`
   */
  public E peek();

  /**
   * Returns an empty iterator in which `hasNext` always returns `false`.
   * @return an empty iterator
   */
  public Iterator<E> iterator();

  /**
   * Returns an empty spliterator in which calls to `trySplit` always return `null`.
   * @return an empty spliterator
   */
  public Spliterator<E> spliterator();

  /**
   * Returns a zero-length array.
   */
  public Object[] toArray();

  /**
   * Sets the zeroth element of the specified array to `null` (if the array has non-zero length) and returns it.
   * @param a the array
   * @return the specified array
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Always returns `"[]"`.
   * @return `"[]"`
   */
  public String toString();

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
}
