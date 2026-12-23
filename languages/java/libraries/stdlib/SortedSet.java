import java.util.SortedSet;

/**
 * A `Set` that further provides a total ordering on its elements.
 */
public interface SortedSet extends Set, SequencedSet {

  /**
   * Returns the comparator used to order the elements in this set, or `null` if this set uses the `natural ordering` of its elements.
   * @return the comparator used to order the elements in this set, or `null` if this set uses the natural ordering of its elements
   */
  public Comparator<? super E> comparator();

  /**
   * Returns a view of the portion of this set whose elements range from `fromElement`, inclusive, to `toElement`, exclusive.
   * @param fromElement low endpoint (inclusive) of the returned set
   * @param toElement high endpoint (exclusive) of the returned set
   * @return a view of the portion of this set whose elements range from `fromElement`, inclusive, to `toElement`, exclusive
   * @throws NullPointerException if `fromElement` or `toElement` is null and this set does not permit null elements
   * @throws IllegalArgumentException if `fromElement` is greater than `toElement`; or if this set itself has a restricted range, and `fromElement` or `toElement` lies outside the bounds of the range
   */
  public SortedSet<E> subSet(E fromElement, E toElement);

  /**
   * Returns a view of the portion of this set whose elements are strictly less than `toElement`.
   * @param toElement high endpoint (exclusive) of the returned set
   * @return a view of the portion of this set whose elements are strictly less than `toElement`
   * @throws NullPointerException if `toElement` is null and this set does not permit null elements
   * @throws IllegalArgumentException if this set itself has a restricted range, and `toElement` lies outside the bounds of the range
   */
  public SortedSet<E> headSet(E toElement);

  /**
   * Returns a view of the portion of this set whose elements are greater than or equal to `fromElement`.
   * @param fromElement low endpoint (inclusive) of the returned set
   * @return a view of the portion of this set whose elements are greater than or equal to `fromElement`
   * @throws NullPointerException if `fromElement` is null and this set does not permit null elements
   * @throws IllegalArgumentException if this set itself has a restricted range, and `fromElement` lies outside the bounds of the range
   */
  public SortedSet<E> tailSet(E fromElement);

  /**
   * Returns the first (lowest) element currently in this set.
   * @return the first (lowest) element currently in this set
   * @throws NoSuchElementException if this set is empty
   */
  public E first();

  /**
   * Returns the last (highest) element currently in this set.
   * @return the last (highest) element currently in this set
   * @throws NoSuchElementException if this set is empty
   */
  public E last();

  /**
   * Creates a `Spliterator` over the elements in this sorted set.
   * @return a `Spliterator` over the elements in this sorted set
   */
  public Spliterator<E> spliterator();

  /**
   * Throws `UnsupportedOperationException`.
   * @throws UnsupportedOperationException always
   */
  public void addFirst(E e);

  /**
   * Throws `UnsupportedOperationException`.
   * @throws UnsupportedOperationException always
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
  public SortedSet<E> reversed();
}
