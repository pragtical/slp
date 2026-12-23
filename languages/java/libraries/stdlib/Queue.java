import java.util.Queue;

/**
 * A collection designed for holding elements prior to processing.
 */
public interface Queue extends Collection {

  /**
   * Inserts the specified element into this queue if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and throwing an `IllegalStateException` if no space is currently available.
   * @param e the element to add
   * @return `true` (as specified by `Collection#add`)
   * @throws IllegalStateException if the element cannot be added at this time due to capacity restrictions
   * @throws ClassCastException if the class of the specified element prevents it from being added to this queue
   * @throws NullPointerException if the specified element is null and this queue does not permit null elements
   * @throws IllegalArgumentException if some property of this element prevents it from being added to this queue
   */
  public boolean add(E e);

  /**
   * Inserts the specified element into this queue if it is possible to do so immediately without violating capacity restrictions.
   * @param e the element to add
   * @return `true` if the element was added to this queue, else `false`
   * @throws ClassCastException if the class of the specified element prevents it from being added to this queue
   * @throws NullPointerException if the specified element is null and this queue does not permit null elements
   * @throws IllegalArgumentException if some property of this element prevents it from being added to this queue
   */
  public boolean offer(E e);

  /**
   * Retrieves and removes the head of this queue.
   * @return the head of this queue
   * @throws NoSuchElementException if this queue is empty
   */
  public E remove();

  /**
   * Retrieves and removes the head of this queue, or returns `null` if this queue is empty.
   * @return the head of this queue, or `null` if this queue is empty
   */
  public E poll();

  /**
   * Retrieves, but does not remove, the head of this queue.
   * @return the head of this queue
   * @throws NoSuchElementException if this queue is empty
   */
  public E element();

  /**
   * Retrieves, but does not remove, the head of this queue, or returns `null` if this queue is empty.
   * @return the head of this queue, or `null` if this queue is empty
   */
  public E peek();
}
