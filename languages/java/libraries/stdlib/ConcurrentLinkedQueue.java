import java.util.concurrent.ConcurrentLinkedQueue;

/**
 * An unbounded thread-safe `queue` based on linked nodes.
 */
public class ConcurrentLinkedQueue extends AbstractQueue, Queue, Serializable {

  /**
   * Creates a `ConcurrentLinkedQueue` that is initially empty.
   */
  public ConcurrentLinkedQueue();

  /**
   * Creates a `ConcurrentLinkedQueue` initially containing the elements of the given collection, added in traversal order of the collection's iterator.
   * @param c the collection of elements to initially contain
   * @throws NullPointerException if the specified collection or any of its elements are null
   */
  public ConcurrentLinkedQueue(Collection<? extends E> c);

  /**
   * Inserts the specified element at the tail of this queue.
   * @return `true` (as specified by `Collection#add`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean add(E e);

  /**
   * Inserts the specified element at the tail of this queue.
   * @return `true` (as specified by `Queue#offer`)
   * @throws NullPointerException if the specified element is null
   */
  public boolean offer(E e);

  /**
   * Retrieves and removes the head of this queue, or returns `null` if this queue is empty.
   * @return the head of this queue, or `null` if this queue is empty
   */
  public E poll();

  /**
   * Retrieves, but does not remove, the head of this queue, or returns `null` if this queue is empty.
   * @return the head of this queue, or `null` if this queue is empty
   */
  public E peek();

  /**
   * Returns `true` if this queue contains no elements.
   * @return `true` if this queue contains no elements
   */
  public boolean isEmpty();

  /**
   * Returns the number of elements in this queue.
   * @return the number of elements in this queue
   */
  public int size();

  /**
   * Returns `true` if this queue contains the specified element.
   * @param o object to be checked for containment in this queue
   * @return `true` if this queue contains the specified element
   */
  public boolean contains(Object o);

  /**
   * Removes a single instance of the specified element from this queue, if it is present.
   * @param o element to be removed from this queue, if present
   * @return `true` if this queue changed as a result of the call
   */
  public boolean remove(Object o);

  /**
   * Appends all of the elements in the specified collection to the end of this queue, in the order that they are returned by the specified collection's iterator.
   * @param c the elements to be inserted into this queue
   * @return `true` if this queue changed as a result of the call
   * @throws NullPointerException if the specified collection or any of its elements are null
   * @throws IllegalArgumentException if the collection is this queue
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Returns a string representation of this collection.
   * @return a string representation of this collection
   */
  public String toString();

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
   * Removes all of the elements from this queue.
   */
  public void clear();

  /**
   * Apply `action` to each element in iteration order, when defined. An exception from the action stops traversal.
   */
  public void forEach(Consumer<? super E> action);
}
