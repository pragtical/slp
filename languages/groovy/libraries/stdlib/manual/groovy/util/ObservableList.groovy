import groovy.util.ObservableList;

/** Use `groovy.util.ObservableList` to access these members. */
class ObservableList {

  /** Inserts the specified element at the specified position in this list (optional operation). Shifts the element currently at that position (if any) and any subsequent elements to the right (adds one to their indices). */
  void add(int index, Object element);

  /** Appends the specified element to the end of this list (optional operation). */
  boolean add(Object o);

  /** Inserts all of the elements in the specified collection into this list at the specified position (optional operation).  */
  boolean addAll(int index, Collection c);

  /** Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's iterator (optional operation). The behavior of this operation is undefined if the specified collection is modified while the operation is in progress. (Note that this will occur if the specified collection is this list, and it's nonempty.) */
  boolean addAll(Collection c);

  /** Registers a listener for all observable list events. */
  void addPropertyChangeListener(PropertyChangeListener listener);

  /** Registers a listener for a named bound property. */
  void addPropertyChangeListener(String propertyName, PropertyChangeListener listener);

  /** Resolves an enum constant from its ordinal. */
  static ObservableList.ChangeType resolve(int ordinal);

  /** Removes all of the elements from this list (optional operation). The list will be empty after this call returns. */
  void clear();

  /** Returns true if this list contains the specified element. More formally, returns true if and only if this list contains at least one element e such that Objects.equals(o, e). */
  boolean contains(Object o);

  /** Returns true if this list contains all of the elements of the specified collection. */
  boolean containsAll(Collection c);

  /** Returns the removed elements. */
  List getValues();

  /** Returns the specialized event type. */
  ObservableList.ChangeType getChangeType();

  /** Returns the affected index. */
  int getIndex();

  /** Returns the specialized event type ordinal. */
  int getType();

  /** Returns the specialized event type name. */
  String getTypeAsString();

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object o);

  /** Returns the element at the specified position in this list. */
  Object get(int index);

  /** Returns an unmodifiable snapshot view of the backing list. */
  List getContent();

  /** Returns listeners registered for all properties. */
  PropertyChangeListener[] getPropertyChangeListeners();

  /** Returns listeners registered for a named property. */
  PropertyChangeListener[] getPropertyChangeListeners(String propertyName);

  /** Returns the current list size as a bound property value. */
  int getSize();

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Reports whether listeners are registered for a named property. */
  boolean hasListeners(String propertyName);

  /** Returns the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element. More formally, returns the lowest index i such that Objects.equals(o, get(i)), or -1 if there is no such index. */
  int indexOf(Object o);

  /** Returns true if this list contains no elements. */
  boolean isEmpty();

  /** Returns an iterator over the elements in this list in proper sequence. */
  Iterator iterator();

  /** Returns the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element. More formally, returns the highest index i such that Objects.equals(o, get(i)), or -1 if there is no such index. */
  int lastIndexOf(Object o);

  /** Returns a list iterator over the elements in this list (in proper sequence). */
  ListIterator listIterator();

  /** Returns a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list. The specified index indicates the first element that would be returned by an initial call to next. An initial call to previous would return the element with the specified index minus one. */
  ListIterator listIterator(int index);

  /** Returns the wrapped iterator. */
  Iterator getDelegate();

  /** Returns true if the iteration has more elements. (In other words, returns true if next would return an element rather than throwing an exception.) */
  boolean hasNext();

  /** Returns the next element in the iteration. */
  Object next();

  /** Removes from the underlying collection the last element returned by this iterator (optional operation). This method can be called only once per call to next. */
  void remove();

  /** Inserts the specified element into the list (optional operation).  */
  void add(Object o);

  /** Returns the wrapped list iterator. */
  ListIterator getListIterator();

  /** Returns true if this list iterator has more elements when traversing the list in the reverse direction. (In other words, returns true if previous would return an element rather than throwing an exception.) */
  boolean hasPrevious();

  /** Returns the index of the element that would be returned by a subsequent call to next. (Returns list size if the list iterator is at the end of the list.) */
  int nextIndex();

  /** Returns the previous element in the list and moves the cursor position backwards. This method may be called repeatedly to iterate through the list backwards, or intermixed with calls to next to go back and forth. (Note that alternating calls to next and previous will return the same element repeatedly.) */
  Object previous();

  /** Returns the index of the element that would be returned by a subsequent call to previous. (Returns -1 if the list iterator is at the beginning of the list.) */
  int previousIndex();

  /** Replaces the last element returned by next or previous with the specified element (optional operation). This call can be made only if neither remove nor add have been called after the last call to next or previous. */
  void set(Object o);

  /** Removes the element at the specified position in this list (optional operation). Shifts any subsequent elements to the left (subtracts one from their indices). Returns the element that was removed from the list. */
  Object remove(int index);

  /** Removes the first occurrence of the specified element from this list, if it is present (optional operation). If this list does not contain the element, it is unchanged. More formally, removes the element with the lowest index i such that Objects.equals(o, get(i)) (if such an element exists). Returns true if this list contained the specified element (or equivalently, if this list changed as a result of the call). */
  boolean remove(Object o);

  /** Removes from this list all of its elements that are contained in the specified collection (optional operation). */
  boolean removeAll(Collection c);

  /** Removes a listener registered for all properties. */
  void removePropertyChangeListener(PropertyChangeListener listener);

  /** Removes a listener registered for a named property. */
  void removePropertyChangeListener(String propertyName, PropertyChangeListener listener);

  /** Retains only the elements in this list that are contained in the specified collection (optional operation). In other words, removes from this list all of its elements that are not contained in the specified collection. */
  boolean retainAll(Collection c);

  /** Replaces the element at the specified position in this list with the specified element (optional operation). */
  Object set(int index, Object element);

  /** Returns the number of elements in this list. If this list contains more than Integer.MAX_VALUE elements, returns Integer.MAX_VALUE. */
  int size();

  /** Returns a view of the portion of this list between the specified fromIndex, inclusive, and toIndex, exclusive. (If fromIndex and toIndex are equal, the returned list is empty.) The returned list is backed by this list, so non-structural changes in the returned list are reflected in this list, and vice-versa. The returned list supports all of the optional list operations supported by this list. */
  List subList(int fromIndex, int toIndex);

  /** Returns an array containing all of the elements in this list in proper sequence (from first to last element). */
  Object[] toArray();

  /** Returns an array containing all of the elements in this list in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array. If the list fits in the specified array, it is returned therein. Otherwise, a new array is allocated with the runtime type of the specified array and the size of this list. */
  Object[] toArray(Object[] a);

}
