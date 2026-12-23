import java.util.concurrent.BlockingQueue;

/**
 * A `Queue` that additionally supports operations that wait for the queue to become non-empty when retrieving an element, and wait for space to become available in the queue when storing an element.
 */
public interface BlockingQueue extends Queue {

  /**
   * Inserts the specified element into this queue if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and throwing an `IllegalStateException` if no space is currently available.
   * @param e the element to add
   * @return `true` (as specified by `Collection#add`)
   * @throws IllegalStateException if the element cannot be added at this time due to capacity restrictions
   * @throws ClassCastException if the class of the specified element prevents it from being added to this queue
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this queue
   */
  public boolean add(E e);

  /**
   * Inserts the specified element into this queue if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and `false` if no space is currently available.
   * @param e the element to add
   * @return `true` if the element was added to this queue, else `false`
   * @throws ClassCastException if the class of the specified element prevents it from being added to this queue
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this queue
   */
  public boolean offer(E e);

  /**
   * Inserts the specified element into this queue, waiting if necessary for space to become available.
   * @param e the element to add
   * @throws InterruptedException if interrupted while waiting
   * @throws ClassCastException if the class of the specified element prevents it from being added to this queue
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this queue
   */
  public void put(E e);

  /**
   * Inserts the specified element into this queue, waiting up to the specified wait time if necessary for space to become available.
   * @param e the element to add
   * @param timeout how long to wait before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return `true` if successful, or `false` if the specified waiting time elapses before space is available
   * @throws InterruptedException if interrupted while waiting
   * @throws ClassCastException if the class of the specified element prevents it from being added to this queue
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this queue
   */
  public boolean offer(E e, long timeout, TimeUnit unit);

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
   * Returns the number of additional elements that this queue can ideally (in the absence of memory or resource constraints) accept without blocking, or `Integer.MAX_VALUE` if there is no intrinsic limit.
   * @return the remaining capacity
   */
  public int remainingCapacity();

  /**
   * Removes a single instance of the specified element from this queue, if it is present.
   * @param o element to be removed from this queue, if present
   * @return `true` if this queue changed as a result of the call
   * @throws ClassCastException if the class of the specified element is incompatible with this queue (optional)
   * @throws NullPointerException if the specified element is null (optional)
   */
  public boolean remove(Object o);

  /**
   * Returns `true` if this queue contains the specified element.
   * @param o object to be checked for containment in this queue
   * @return `true` if this queue contains the specified element
   * @throws ClassCastException if the class of the specified element is incompatible with this queue (optional)
   * @throws NullPointerException if the specified element is null (optional)
   */
  public boolean contains(Object o);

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
