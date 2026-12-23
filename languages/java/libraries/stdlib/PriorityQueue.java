import java.util.PriorityQueue;

/**
 * An unbounded priority `queue` based on a priority heap.
 */
public class PriorityQueue extends AbstractQueue, Serializable {

  /**
   * Creates a `PriorityQueue` with the default initial capacity (11) that orders its elements according to their `natural ordering`.
   */
  public PriorityQueue();

  /**
   * Creates a `PriorityQueue` with the specified initial capacity that orders its elements according to their `natural ordering`.
   * @param initialCapacity the initial capacity for this priority queue
   * @throws IllegalArgumentException if `initialCapacity` is less than 1
   */
  public PriorityQueue(int initialCapacity);

  /**
   * Creates a `PriorityQueue` with the default initial capacity and whose elements are ordered according to the specified comparator.
   * @param comparator the comparator that will be used to order this priority queue. If `null`, the `natural ordering` of the elements will be used.
   */
  public PriorityQueue(Comparator<? super E> comparator);

  /**
   * Creates a `PriorityQueue` with the specified initial capacity that orders its elements according to the specified comparator.
   * @param initialCapacity the initial capacity for this priority queue
   * @param comparator the comparator that will be used to order this priority queue. If `null`, the `natural ordering` of the elements will be used.
   * @throws IllegalArgumentException if `initialCapacity` is less than 1
   */
  public PriorityQueue(int initialCapacity, Comparator<? super E> comparator);

  /**
   * Creates a `PriorityQueue` containing the elements in the specified collection.
   * @param c the collection whose elements are to be placed into this priority queue
   * @throws ClassCastException if elements of the specified collection cannot be compared to one another according to the priority queue's ordering
   * @throws NullPointerException if the specified collection or any of its elements are null
   */
  public PriorityQueue(Collection<? extends E> c);

  /**
   * Creates a `PriorityQueue` containing the elements in the specified priority queue.
   * @param c the priority queue whose elements are to be placed into this priority queue
   * @throws ClassCastException if elements of `c` cannot be compared to one another according to `c`'s ordering
   * @throws NullPointerException if the specified priority queue or any of its elements are null
   */
  public PriorityQueue(PriorityQueue<? extends E> c);

  /**
   * Creates a `PriorityQueue` containing the elements in the specified sorted set.
   * @param c the sorted set whose elements are to be placed into this priority queue
   * @throws ClassCastException if elements of the specified sorted set cannot be compared to one another according to the sorted set's ordering
   * @throws NullPointerException if the specified sorted set or any of its elements are null
   */
  public PriorityQueue(SortedSet<? extends E> c);

  /**
   * Inserts the specified element into this priority queue.
   * @return `true` (as specified by `Collection#add`)
   * @throws ClassCastException if the specified element cannot be compared with elements currently in this priority queue according to the priority queue's ordering
   * @throws NullPointerException if the specified element is null
   */
  public boolean add(E e);

  /**
   * Inserts the specified element into this priority queue.
   * @return `true` (as specified by `Queue#offer`)
   * @throws ClassCastException if the specified element cannot be compared with elements currently in this priority queue according to the priority queue's ordering
   * @throws NullPointerException if the specified element is null
   */
  public boolean offer(E e);

  /**
   * Retrieves, but does not remove, the head of this queue, or returns `null` if this queue is empty.
   * @return the head of this queue, or `null` if this queue is empty
   */
  public E peek();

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
   * Returns an array containing all of the elements in this queue.
   * @return an array containing all of the elements in this queue
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this queue; the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of the queue are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose.
   * @return an array containing all of the elements in this queue
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this queue
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Returns an iterator over the elements in this queue.
   * @return an iterator over the elements in this queue
   */
  public Iterator<E> iterator();

  /**
   * Returns the number of elements in this collection.
   * @return the number of elements in this collection
   */
  public int size();

  /**
   * Removes all of the elements from this priority queue.
   */
  public void clear();

  /**
   * Retrieves and removes the head of this queue, or returns `null` if this queue is empty.
   * @return the head of this queue, or `null` if this queue is empty
   */
  public E poll();

  /**
   * Returns the comparator used to order the elements in this queue, or `null` if this queue is sorted according to the `natural ordering` of its elements.
   * @return the comparator used to order this queue, or `null` if this queue is sorted according to the natural ordering of its elements
   */
  public Comparator<? super E> comparator();

  /**
   * Creates a late-binding and fail-fast `Spliterator` over the elements in this queue.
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
   * Apply `action` to each element in iteration order, when defined. An exception from the action stops traversal.
   */
  public void forEach(Consumer<? super E> action);
}
