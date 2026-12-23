import java.util.concurrent.ConcurrentSkipListSet;

/**
 * A scalable concurrent `NavigableSet` implementation based on a `ConcurrentSkipListMap`.
 */
public class ConcurrentSkipListSet extends AbstractSet, NavigableSet, Cloneable, Serializable {

  /**
   * Constructs a new, empty set that orders its elements according to their `natural ordering`.
   */
  public ConcurrentSkipListSet();

  /**
   * Constructs a new, empty set that orders its elements according to the specified comparator.
   * @param comparator the comparator that will be used to order this set. If `null`, the `natural ordering` of the elements will be used.
   */
  public ConcurrentSkipListSet(Comparator<? super E> comparator);

  /**
   * Constructs a new set containing the elements in the specified collection, that orders its elements according to their `natural ordering`.
   * @param c The elements that will comprise the new set
   * @throws ClassCastException if the elements in `c` are not `Comparable`, or are not mutually comparable
   * @throws NullPointerException if the specified collection or any of its elements are null
   */
  public ConcurrentSkipListSet(Collection<? extends E> c);

  /**
   * Constructs a new set containing the same elements and using the same ordering as the specified sorted set.
   * @param s sorted set whose elements will comprise the new set
   * @throws NullPointerException if the specified sorted set or any of its elements are null
   */
  public ConcurrentSkipListSet(SortedSet<E> s);

  /**
   * Returns a shallow copy of this `ConcurrentSkipListSet` instance.
   * @return a shallow copy of this set
   */
  public ConcurrentSkipListSet<E> clone();

  /**
   * Returns the number of elements in this set.
   * @return the number of elements in this set
   */
  public int size();

  /**
   * Returns `true` if this set contains no elements.
   * @return `true` if this set contains no elements
   */
  public boolean isEmpty();

  /**
   * Returns `true` if this set contains the specified element.
   * @param o object to be checked for containment in this set
   * @return `true` if this set contains the specified element
   * @throws ClassCastException if the specified element cannot be compared with the elements currently in this set
   * @throws NullPointerException if the specified element is null
   */
  public boolean contains(Object o);

  /**
   * Adds the specified element to this set if it is not already present.
   * @param e element to be added to this set
   * @return `true` if this set did not already contain the specified element
   * @throws ClassCastException if `e` cannot be compared with the elements currently in this set
   * @throws NullPointerException if the specified element is null
   */
  public boolean add(E e);

  /**
   * Removes the specified element from this set if it is present.
   * @param o object to be removed from this set, if present
   * @return `true` if this set contained the specified element
   * @throws ClassCastException if `o` cannot be compared with the elements currently in this set
   * @throws NullPointerException if the specified element is null
   */
  public boolean remove(Object o);

  /**
   * Removes all of the elements from this set.
   */
  public void clear();

  /**
   * Returns an iterator over the elements in this set in ascending order.
   * @return an iterator over the elements in this set in ascending order
   */
  public Iterator<E> iterator();

  /**
   * Returns an iterator over the elements in this set in descending order.
   * @return an iterator over the elements in this set in descending order
   */
  public Iterator<E> descendingIterator();

  /**
   * Compares the specified object with this set for equality.
   * @param o the object to be compared for equality with this set
   * @return `true` if the specified object is equal to this set
   */
  public boolean equals(Object o);

  /**
   * Removes from this set all of its elements that are contained in the specified collection.
   * @param c collection containing elements to be removed from this set
   * @return `true` if this set changed as a result of the call
   * @throws ClassCastException if the class of an element of this set is incompatible with the specified collection (optional)
   * @throws NullPointerException if the specified collection or any of its elements are null
   */
  public boolean removeAll(Collection<?> c);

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
   * Returns the comparator used to order the elements in this set, or `null` if this set uses the `natural ordering` of its elements.
   * @return the comparator used to order the elements in this set, or `null` if this set uses the natural ordering of its elements
   */
  public Comparator<? super E> comparator();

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
  public NavigableSet<E> subSet(E fromElement, E toElement);

  /**
   * Returns a view of the portion of this set whose elements are strictly less than `toElement`.
   * @param toElement high endpoint (exclusive) of the returned set
   * @return a view of the portion of this set whose elements are strictly less than `toElement`
   * @throws NullPointerException if `toElement` is null and this set does not permit null elements
   * @throws IllegalArgumentException if this set itself has a restricted range, and `toElement` lies outside the bounds of the range
   */
  public NavigableSet<E> headSet(E toElement);

  /**
   * Returns a view of the portion of this set whose elements are greater than or equal to `fromElement`.
   * @param fromElement low endpoint (inclusive) of the returned set
   * @return a view of the portion of this set whose elements are greater than or equal to `fromElement`
   * @throws NullPointerException if `fromElement` is null and this set does not permit null elements
   * @throws IllegalArgumentException if this set itself has a restricted range, and `fromElement` lies outside the bounds of the range
   */
  public NavigableSet<E> tailSet(E fromElement);

  /**
   * Returns a reverse order view of the elements contained in this set.
   * @return a reverse order view of this set
   */
  public NavigableSet<E> descendingSet();

  /**
   * Returns a `Spliterator` over the elements in this set.
   * @return a `Spliterator` over the elements in this set
   */
  public Spliterator<E> spliterator();
}
