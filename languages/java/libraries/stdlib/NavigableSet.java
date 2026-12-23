import java.util.NavigableSet;

/**
 * A `SortedSet` extended with navigation methods reporting closest matches for given search targets.
 */
public interface NavigableSet extends SortedSet {

  /**
   * Returns the greatest element in this set strictly less than the given element, or `null` if there is no such element.
   * @param e the value to match
   * @return the greatest element less than `e`, or `null` if there is no such element
   * @throws ClassCastException if the specified element cannot be compared with the elements currently in the set
   * @throws NullPointerException if the specified element is null and this set does not permit null elements
   */
  public E lower(E e);

  /**
   * Returns the greatest element in this set less than or equal to the given element, or `null` if there is no such element.
   * @param e the value to match
   * @return the greatest element less than or equal to `e`, or `null` if there is no such element
   * @throws ClassCastException if the specified element cannot be compared with the elements currently in the set
   * @throws NullPointerException if the specified element is null and this set does not permit null elements
   */
  public E floor(E e);

  /**
   * Returns the least element in this set greater than or equal to the given element, or `null` if there is no such element.
   * @param e the value to match
   * @return the least element greater than or equal to `e`, or `null` if there is no such element
   * @throws ClassCastException if the specified element cannot be compared with the elements currently in the set
   * @throws NullPointerException if the specified element is null and this set does not permit null elements
   */
  public E ceiling(E e);

  /**
   * Returns the least element in this set strictly greater than the given element, or `null` if there is no such element.
   * @param e the value to match
   * @return the least element greater than `e`, or `null` if there is no such element
   * @throws ClassCastException if the specified element cannot be compared with the elements currently in the set
   * @throws NullPointerException if the specified element is null and this set does not permit null elements
   */
  public E higher(E e);

  /**
   * Retrieves and removes the first (lowest) element, or returns `null` if this set is empty (optional operation).
   * @return the first element, or `null` if this set is empty
   * @throws UnsupportedOperationException if the `pollFirst` operation is not supported by this collection
   */
  public E pollFirst();

  /**
   * Retrieves and removes the last (highest) element, or returns `null` if this set is empty (optional operation).
   * @return the last element, or `null` if this set is empty
   * @throws UnsupportedOperationException if the `pollLast` operation is not supported by this collection
   */
  public E pollLast();

  /**
   * Returns an iterator over the elements in this set, in ascending order.
   * @return an iterator over the elements in this set, in ascending order
   */
  public Iterator<E> iterator();

  /**
   * Returns a reverse order view of the elements contained in this set.
   * @return a reverse order view of this set
   */
  public NavigableSet<E> descendingSet();

  /**
   * Returns an iterator over the elements in this set, in descending order.
   * @return an iterator over the elements in this set, in descending order
   */
  public Iterator<E> descendingIterator();

  /**
   * Returns a view of the portion of this set whose elements range from `fromElement` to `toElement`.
   * @param fromElement low endpoint of the returned set
   * @param fromInclusive `true` if the low endpoint is to be included in the returned view
   * @param toElement high endpoint of the returned set
   * @param toInclusive `true` if the high endpoint is to be included in the returned view
   * @return a view of the portion of this set whose elements range from `fromElement`, inclusive, to `toElement`, exclusive
   * @throws NullPointerException if `fromElement` or `toElement` is null and this set does not permit null elements
   * @throws IllegalArgumentException if `fromElement` is greater than `toElement`; or if this set itself has a restricted range, and `fromElement` or `toElement` lies outside the bounds of the range.
   */
  public NavigableSet<E> subSet(E fromElement, boolean fromInclusive, E toElement, boolean toInclusive);

  /**
   * Returns a view of the portion of this set whose elements are less than (or equal to, if `inclusive` is true) `toElement`.
   * @param toElement high endpoint of the returned set
   * @param inclusive `true` if the high endpoint is to be included in the returned view
   * @return a view of the portion of this set whose elements are less than (or equal to, if `inclusive` is true) `toElement`
   * @throws NullPointerException if `toElement` is null and this set does not permit null elements
   * @throws IllegalArgumentException if this set itself has a restricted range, and `toElement` lies outside the bounds of the range
   */
  public NavigableSet<E> headSet(E toElement, boolean inclusive);

  /**
   * Returns a view of the portion of this set whose elements are greater than (or equal to, if `inclusive` is true) `fromElement`.
   * @param fromElement low endpoint of the returned set
   * @param inclusive `true` if the low endpoint is to be included in the returned view
   * @return a view of the portion of this set whose elements are greater than or equal to `fromElement`
   * @throws NullPointerException if `fromElement` is null and this set does not permit null elements
   * @throws IllegalArgumentException if this set itself has a restricted range, and `fromElement` lies outside the bounds of the range
   */
  public NavigableSet<E> tailSet(E fromElement, boolean inclusive);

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
  public NavigableSet<E> reversed();
}
