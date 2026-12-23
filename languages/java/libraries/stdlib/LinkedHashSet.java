import java.util.LinkedHashSet;

/**
 * Hash table and linked list implementation of the `Set` interface, with well-defined encounter order.
 */
public class LinkedHashSet extends HashSet, SequencedSet, Cloneable, Serializable {

  /**
   * Constructs a new, empty linked hash set with the specified initial capacity and load factor.
   * @param initialCapacity the initial capacity of the linked hash set
   * @param loadFactor the load factor of the linked hash set
   * @throws IllegalArgumentException if the initial capacity is less than zero, or if the load factor is nonpositive
   */
  public LinkedHashSet(int initialCapacity, float loadFactor);

  /**
   * Constructs a new, empty linked hash set with the specified initial capacity and the default load factor (0.75).
   * @param initialCapacity the initial capacity of the LinkedHashSet
   * @throws IllegalArgumentException if the initial capacity is less than zero
   */
  public LinkedHashSet(int initialCapacity);

  /**
   * Constructs a new, empty linked hash set with the default initial capacity (16) and load factor (0.75).
   */
  public LinkedHashSet();

  /**
   * Constructs a new linked hash set with the same elements as the specified collection.
   * @param c the collection whose elements are to be placed into this set
   * @throws NullPointerException if the specified collection is null
   */
  public LinkedHashSet(Collection<? extends E> c);

  /**
   * Creates a late-binding and fail-fast `Spliterator` over the elements in this set.
   * @return a `Spliterator` over the elements in this set
   */
  public Spliterator<E> spliterator();

  /**
   * Creates a new, empty LinkedHashSet suitable for the expected number of elements.
   * @param numElements the expected number of elements
   * @return the newly created set
   * @throws IllegalArgumentException if numElements is negative
   */
  public static LinkedHashSet<T> newLinkedHashSet(int numElements);

  /**
   * Adds an element as the first element of this collection (optional operation).
   * @param e the element to be added
   * @throws NullPointerException if the specified element is null and this collection does not permit null elements
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public void addFirst(E e);

  /**
   * Adds an element as the last element of this collection (optional operation).
   * @param e the element to be added.
   * @throws NullPointerException if the specified element is null and this collection does not permit null elements
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public void addLast(E e);

  /**
   * Gets the first element of this collection.
   * @return the retrieved element
   * @throws NoSuchElementException if this collection is empty
   */
  public E getFirst();

  /**
   * Gets the last element of this collection.
   * @return the retrieved element
   * @throws NoSuchElementException if this collection is empty
   */
  public E getLast();

  /**
   * Removes and returns the first element of this collection (optional operation).
   * @return the removed element
   * @throws NoSuchElementException if this collection is empty
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public E removeFirst();

  /**
   * Removes and returns the last element of this collection (optional operation).
   * @return the removed element
   * @throws NoSuchElementException if this collection is empty
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public E removeLast();

  /**
   * Returns a reverse-ordered view of this collection.
   * @return a reverse-ordered view of this collection
   */
  public SequencedSet<E> reversed();
}
