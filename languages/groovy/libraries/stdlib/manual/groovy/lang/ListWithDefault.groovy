import groovy.lang.ListWithDefault;

/** Use `groovy.lang.ListWithDefault` to access these members. */
class ListWithDefault {

  /** Inserts the specified element at the specified position in this list (optional operation). Shifts the element currently at that position (if any) and any subsequent elements to the right (adds one to their indices). */
  void add(int i, T t);

  /** Appends the specified element to the end of this list (optional operation). */
  boolean add(T t);

  /** Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's iterator (optional operation). The behavior of this operation is undefined if the specified collection is modified while the operation is in progress. (Note that this will occur if the specified collection is this list, and it's nonempty.) */
  boolean addAll(Collection<? extends T> ts);

  /** Inserts all of the elements in the specified collection into this list at the specified position (optional operation).  */
  boolean addAll(int i, Collection<? extends T> ts);

  /** Removes all of the elements from this list (optional operation). The list will be empty after this call returns. */
  void clear();

  /** Returns true if this list contains the specified element. More formally, returns true if and only if this list contains at least one element e such that Objects.equals(o, e). */
  boolean contains(Object o);

  /** Returns true if this list contains all of the elements of the specified collection. */
  boolean containsAll(Collection<?> objects);

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object obj);

  /** Returns the element at the given index but grows the list if needed. If the requested index is greater than or equal to size(), the list will grow to the new size and a default value calculated using the initClosure will be used to populate the missing value and returned. */
  T get(int index);

  /** Overwrites subscript operator handling by redirecting to get(int). */
  T getAt(int index);

  /** Returns a copy of the wrapped list. */
  List<T> getDelegate();

  /** Returns a clone of the initialization closure. */
  Closure getInitClosure();

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Returns the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element. More formally, returns the lowest index i such that Objects.equals(o, get(i)), or -1 if there is no such index. */
  int indexOf(Object o);

  /** Returns true if this list contains no elements. */
  boolean isEmpty();

  /** Indicates whether missing values are initialized lazily. */
  boolean isLazyDefaultValues();

  /** Returns an iterator over the elements in this list in proper sequence. */
  Iterator<T> iterator();

  /** Returns the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element. More formally, returns the highest index i such that Objects.equals(o, get(i)), or -1 if there is no such index. */
  int lastIndexOf(Object o);

  /** Returns a list iterator over the elements in this list (in proper sequence). */
  ListIterator<T> listIterator();

  /** Returns a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list. The specified index indicates the first element that would be returned by an initial call to next. An initial call to previous would return the element with the specified index minus one. */
  ListIterator<T> listIterator(int i);

  /** Creates a new list wrapper with the supplied defaulting behavior. */
  <T> public static ListWithDefault<T> newInstance(List<T> items, boolean lazyDefaultValues, Closure initClosure);

  /** Removes the element at the specified position in this list (optional operation). Shifts any subsequent elements to the left (subtracts one from their indices). Returns the element that was removed from the list. */
  T remove(int i);

  /** Removes the first occurrence of the specified element from this list, if it is present (optional operation). If this list does not contain the element, it is unchanged. More formally, removes the element with the lowest index i such that Objects.equals(o, get(i)) (if such an element exists). Returns true if this list contained the specified element (or equivalently, if this list changed as a result of the call). */
  boolean remove(Object o);

  /** Removes from this list all of its elements that are contained in the specified collection (optional operation). */
  boolean removeAll(Collection<?> objects);

  /** Retains only the elements in this list that are contained in the specified collection (optional operation). In other words, removes from this list all of its elements that are not contained in the specified collection. */
  boolean retainAll(Collection<?> objects);

  /** Replaces the element at the specified position in this list with the specified element (optional operation). */
  T set(int i, T t);

  /** Returns the number of elements in this list. If this list contains more than Integer.MAX_VALUE elements, returns Integer.MAX_VALUE. */
  int size();

  /** Returns a view of a portion of this list. This method returns a list with the same lazy list settings as the original list. */
  ListWithDefault<T> subList(int fromIndex, int toIndex);

  /** Returns an array containing all of the elements in this list in proper sequence (from first to last element). */
  Object[] toArray();

  /** Returns an array containing all of the elements in this list in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array. If the list fits in the specified array, it is returned therein. Otherwise, a new array is allocated with the runtime type of the specified array and the size of this list. */
  <U> public U[] toArray(U[] ts);

}
