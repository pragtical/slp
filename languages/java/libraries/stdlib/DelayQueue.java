import java.util.concurrent.DelayQueue;

/**
 * An unbounded `blocking queue` of `Delayed` elements, in which an element generally becomes eligible for removal when its delay has expired.
 */
public class DelayQueue extends AbstractQueue, BlockingQueue {

  /**
   * Creates a new `DelayQueue` that is initially empty.
   */
  public DelayQueue();

  /**
   * Creates a `DelayQueue` initially containing the elements of the given collection of `Delayed` instances.
   * @param c the collection of elements to initially contain
   * @throws NullPointerException if the specified collection or any of its elements are null
   */
  public DelayQueue(Collection<? extends E> c);

  /**
   * Inserts the specified element into this delay queue.
   * @param e the element to add
   * @return `true` (as specified by `Collection#add`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean add(E e);

  /**
   * Inserts the specified element into this delay queue.
   * @param e the element to add
   * @return `true`
   * @throws NullPointerException if the specified element is null
   */
  public boolean offer(E e);

  /**
   * Inserts the specified element into this delay queue.
   * @param e the element to add
   */
  public void put(E e);

  /**
   * Inserts the specified element into this delay queue.
   * @param e the element to add
   * @param timeout This parameter is ignored as the method never blocks
   * @param unit This parameter is ignored as the method never blocks
   * @return `true`
   */
  public boolean offer(E e, long timeout, TimeUnit unit);

  /**
   * Retrieves and removes the expired head of this queue, or returns `null` if this queue has no expired elements.
   * @return the expired head of this queue, or `null` if this queue has no elements with an expired delay
   */
  public E poll();

  /**
   * Retrieves and removes the expired head of this queue, waiting if necessary until an expired element is available on this queue.
   * @return the expired head of this queue
   */
  public E take();

  /**
   * Retrieves and removes the expired head of this queue, waiting if necessary until an expired element is available on this queue, or the specified wait time expires.
   * @return the expired head of this queue, or `null` if the specified waiting time elapses before an element with an expired delay becomes available
   */
  public E poll(long timeout, TimeUnit unit);

  /**
   * Retrieves and removes the expired head of this queue, or throws an exception if this queue has no expired elements.
   * @return the expired head of this queue
   * @throws NoSuchElementException if this queue has no elements with an expired delay
   */
  public E remove();

  /**
   * Retrieves, but does not remove, the head of this queue, or returns `null` if this queue is empty.
   * @return the head of this queue, or `null` if this queue is empty
   */
  public E peek();

  /**
   * Returns the number of elements in this collection.
   * @return the number of elements in this collection
   */
  public int size();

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
   * Atomically removes all of the elements from this delay queue.
   */
  public void clear();

  /**
   * Always returns `Integer.MAX_VALUE` because a `DelayQueue` is not capacity constrained.
   * @return `Integer.MAX_VALUE`
   */
  public int remainingCapacity();

  /**
   * Returns an array containing all of the elements in this queue.
   * @return an array containing all of the elements in this queue
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this queue; the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of the queue are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose
   * @return an array containing all of the elements in this queue
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this queue
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Removes a single instance of the specified element from this queue, if it is present, whether or not it has expired.
   */
  public boolean remove(Object o);

  /**
   * Returns an iterator over all the elements (both expired and unexpired) in this queue.
   * @return an iterator over the elements in this queue
   */
  public Iterator<E> iterator();
}
