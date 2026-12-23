import groovy.util.ObservableSet;

/** Use `groovy.util.ObservableSet` to access these members. */
class ObservableSet {

  /** Adds the specified element to this set if it is not already present (optional operation). More formally, adds the specified element e to this set if the set contains no element e2 such that Objects.equals(e, e2). If this set already contains the element, the call leaves the set unchanged and returns false. In combination with the restriction on constructors, this ensures that sets never contain duplicate elements. */
  boolean add(E e);

  /** Adds all of the elements in the specified collection to this set if they're not already present (optional operation). If the specified collection is also a set, the addAll operation effectively modifies this set so that its value is the union of the two sets. The behavior of this operation is undefined if the specified collection is modified while the operation is in progress. */
  boolean addAll(Collection<? extends E> c);

  /** Registers a listener for all observable set events. */
  void addPropertyChangeListener(PropertyChangeListener listener);

  /** Registers a listener for a named bound property. */
  void addPropertyChangeListener(String propertyName, PropertyChangeListener listener);

  /** Removes all of the elements from this set (optional operation). The set will be empty after this call returns. */
  void clear();

  /** Returns true if this set contains the specified element. More formally, returns true if and only if this set contains an element e such that Objects.equals(o, e). */
  boolean contains(Object o);

  /** Returns true if this set contains all of the elements of the specified collection. If the specified collection is also a set, this method returns true if it is a subset of this set. */
  boolean containsAll(Collection<?> objects);

  /** Returns the removed elements. */
  List getValues();

  /** Returns the specialized event type. */
  ObservableSet.ChangeType getChangeType();

  /** Returns the specialized event type ordinal. */
  int getType();

  /** Returns the specialized event type name. */
  String getTypeAsString();

  /** Returns an unmodifiable snapshot view of the backing set. */
  Set<E> getContent();

  /** Returns listeners registered for all properties. */
  PropertyChangeListener[] getPropertyChangeListeners();

  /** Returns listeners registered for a named property. */
  PropertyChangeListener[] getPropertyChangeListeners(String propertyName);

  /** Reports whether listeners are registered for a named property. */
  boolean hasListeners(String propertyName);

  /** Returns true if this set contains no elements. */
  boolean isEmpty();

  /** Returns an iterator over the elements in this set. The elements are returned in no particular order (unless this set is an instance of some class that provides a guarantee). */
  Iterator<E> iterator();

  /** Returns the wrapped iterator. */
  Iterator<E> getDelegate();

  /** Returns true if the iteration has more elements. (In other words, returns true if next would return an element rather than throwing an exception.) */
  boolean hasNext();

  /** Returns the next element in the iteration. */
  E next();

  /** Removes from the underlying collection the last element returned by this iterator (optional operation). This method can be called only once per call to next. */
  void remove();

  /** Removes the specified element from this set if it is present (optional operation). More formally, removes an element e such that Objects.equals(o, e), if this set contains such an element. Returns true if this set contained the element (or equivalently, if this set changed as a result of the call). (This set will not contain the element once the call returns.) */
  boolean remove(Object o);

  /** Removes from this set all of its elements that are contained in the specified collection (optional operation). If the specified collection is also a set, this operation effectively modifies this set so that its value is the asymmetric set difference of the two sets. */
  boolean removeAll(Collection<?> c);

  /** Removes a listener registered for all properties. */
  void removePropertyChangeListener(PropertyChangeListener listener);

  /** Removes a listener registered for a named property. */
  void removePropertyChangeListener(String propertyName, PropertyChangeListener listener);

  /** Retains only the elements in this set that are contained in the specified collection (optional operation). In other words, removes from this set all of its elements that are not contained in the specified collection. If the specified collection is also a set, this operation effectively modifies this set so that its value is the intersection of the two sets. */
  boolean retainAll(Collection<?> c);

  /** Returns the number of elements in this set (its cardinality). If this set contains more than Integer.MAX_VALUE elements, returns Integer.MAX_VALUE. */
  int size();

  /** Returns an array containing all of the elements in this set. If this set makes any guarantees as to what order its elements are returned by its iterator, this method must return the elements in the same order. */
  Object[] toArray();

  /** Returns an array containing all of the elements in this set; the runtime type of the returned array is that of the specified array. If the set fits in the specified array, it is returned therein. Otherwise, a new array is allocated with the runtime type of the specified array and the size of this set. */
  <T> public T[] toArray(T[] ts);

}
