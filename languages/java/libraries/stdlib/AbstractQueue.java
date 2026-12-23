import java.util.AbstractQueue;

/**
 * This class provides skeletal implementations of some `Queue` operations.
 */
public class AbstractQueue extends AbstractCollection, Queue {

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
   * Retrieves and removes the head of this queue.
   * @return the head of this queue
   * @throws NoSuchElementException if this queue is empty
   */
  public E remove();

  /**
   * Retrieves, but does not remove, the head of this queue.
   * @return the head of this queue
   * @throws NoSuchElementException if this queue is empty
   */
  public E element();

  /**
   * Removes all of the elements from this queue.
   */
  public void clear();

  /**
   * Adds all of the elements in the specified collection to this queue.
   * @param c collection containing elements to be added to this queue
   * @return `true` if this queue changed as a result of the call
   * @throws ClassCastException if the class of an element of the specified collection prevents it from being added to this queue
   * @throws NullPointerException if the specified collection contains a null element and this queue does not permit null elements, or if the specified collection is null
   * @throws IllegalArgumentException if some property of an element of the specified collection prevents it from being added to this queue, or if the specified collection is this queue
   * @throws IllegalStateException if not all the elements can be added at this time due to insertion restrictions
   */
  public boolean addAll(Collection<? extends E> c);
}
