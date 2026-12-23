import java.util.concurrent.CopyOnWriteArrayList;

/**
 * A thread-safe variant of `java.util.ArrayList` in which all mutative operations (`add`, `set`, and so on) are implemented by making a fresh copy of the underlying array.
 */
public class CopyOnWriteArrayList extends List, RandomAccess, Cloneable, Serializable {

  /**
   * Creates an empty list.
   */
  public CopyOnWriteArrayList();

  /**
   * Creates a list containing the elements of the specified collection, in the order they are returned by the collection's iterator.
   * @param c the collection of initially held elements
   * @throws NullPointerException if the specified collection is null
   */
  public CopyOnWriteArrayList(Collection<? extends E> c);

  /**
   * Creates a list holding a copy of the given array.
   * @param toCopyIn the array (a copy of this array is used as the internal array)
   * @throws NullPointerException if the specified array is null
   */
  public CopyOnWriteArrayList(E[] toCopyIn);

  /**
   * Returns the number of elements in this list.
   * @return the number of elements in this list
   */
  public int size();

  /**
   * Returns `true` if this list contains no elements.
   * @return `true` if this list contains no elements
   */
  public boolean isEmpty();

  /**
   * Returns `true` if this list contains the specified element.
   * @param o element whose presence in this list is to be tested
   * @return `true` if this list contains the specified element
   */
  public boolean contains(Object o);

  /**
   * Returns the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element.
   * @param o element to search for
   * @return the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element
   * @throws ClassCastException if the type of the specified element is incompatible with this list (optional)
   * @throws NullPointerException if the specified element is null and this list does not permit null elements (optional)
   */
  public int indexOf(Object o);

  /**
   * Returns the index of the first occurrence of the specified element in this list, searching forwards from `index`, or returns -1 if the element is not found.
   * @param e element to search for
   * @param index index to start searching from
   * @return the index of the first occurrence of the element in this list at position `index` or later in the list; `-1` if the element is not found.
   * @throws IndexOutOfBoundsException if the specified index is negative
   */
  public int indexOf(E e, int index);

  /**
   * Returns the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element.
   * @param o element to search for
   * @return the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element
   * @throws ClassCastException if the type of the specified element is incompatible with this list (optional)
   * @throws NullPointerException if the specified element is null and this list does not permit null elements (optional)
   */
  public int lastIndexOf(Object o);

  /**
   * Returns the index of the last occurrence of the specified element in this list, searching backwards from `index`, or returns -1 if the element is not found.
   * @param e element to search for
   * @param index index to start searching backwards from
   * @return the index of the last occurrence of the element at position less than or equal to `index` in this list; -1 if the element is not found.
   * @throws IndexOutOfBoundsException if the specified index is greater than or equal to the current size of this list
   */
  public int lastIndexOf(E e, int index);

  /**
   * Returns a shallow copy of this list.
   * @return a clone of this list
   */
  public Object clone();

  /**
   * Returns an array containing all of the elements in this list in proper sequence (from first to last element).
   * @return an array containing all the elements in this list
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this list in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of the list are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose.
   * @return an array containing all the elements in this list
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this list
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Returns the element at the specified position in this list.
   * @param index index of the element to return
   * @return the element at the specified position in this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E get(int index);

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
   * Replaces the element at the specified position in this list with the specified element.
   */
  public E set(int index, E element);

  /**
   * Appends the specified element to the end of this list.
   * @param e element to be appended to this list
   * @return `true` (as specified by `Collection#add`)
   */
  public boolean add(E e);

  /**
   * Inserts the specified element at the specified position in this list.
   */
  public void add(int index, E element);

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
   * Removes the element at the specified position in this list.
   */
  public E remove(int index);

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
   * Removes the first occurrence of the specified element from this list, if it is present.
   * @param o element to be removed from this list, if present
   * @return `true` if this list contained the specified element
   */
  public boolean remove(Object o);

  /**
   * Appends the element, if not present.
   * @param e element to be added to this list, if absent
   * @return `true` if the element was added
   */
  public boolean addIfAbsent(E e);

  /**
   * Returns `true` if this list contains all of the elements of the specified collection.
   * @param c collection to be checked for containment in this list
   * @return `true` if this list contains all of the elements of the specified collection
   * @throws NullPointerException if the specified collection is null
   */
  public boolean containsAll(Collection<?> c);

  /**
   * Removes from this list all of its elements that are contained in the specified collection.
   * @param c collection containing elements to be removed from this list
   * @return `true` if this list changed as a result of the call
   * @throws ClassCastException if the class of an element of this list is incompatible with the specified collection (optional)
   * @throws NullPointerException if this list contains a null element and the specified collection does not permit null elements (optional), or if the specified collection is null
   */
  public boolean removeAll(Collection<?> c);

  /**
   * Retains only the elements in this list that are contained in the specified collection.
   * @param c collection containing elements to be retained in this list
   * @return `true` if this list changed as a result of the call
   * @throws ClassCastException if the class of an element of this list is incompatible with the specified collection (optional)
   * @throws NullPointerException if this list contains a null element and the specified collection does not permit null elements (optional), or if the specified collection is null
   */
  public boolean retainAll(Collection<?> c);

  /**
   * Appends all of the elements in the specified collection that are not already contained in this list, to the end of this list, in the order that they are returned by the specified collection's iterator.
   * @param c collection containing elements to be added to this list
   * @return the number of elements added
   * @throws NullPointerException if the specified collection is null
   */
  public int addAllAbsent(Collection<? extends E> c);

  /**
   * Removes all of the elements from this list.
   */
  public void clear();

  /**
   * Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's iterator.
   * @param c collection containing elements to be added to this list
   * @return `true` if this list changed as a result of the call
   * @throws NullPointerException if the specified collection is null
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Inserts all of the elements in the specified collection into this list, starting at the specified position.
   * @param index index at which to insert the first element from the specified collection
   * @param c collection containing elements to be added to this list
   * @return `true` if this list changed as a result of the call
   * @throws NullPointerException if the specified collection is null
   */
  public boolean addAll(int index, Collection<? extends E> c);

  /**
   * Apply `action` to each element in iteration order, when defined. An exception from the action stops traversal.
   */
  public void forEach(Consumer<? super E> action);

  /**
   * Removes all of the elements of this collection that satisfy the given predicate (optional operation).
   * @param filter a predicate which returns `true` for elements to be removed
   * @return `true` if any elements were removed
   * @throws NullPointerException if the specified filter is null
   * @throws UnsupportedOperationException if the `removeIf` operation is not supported by this collection
   */
  public boolean removeIf(Predicate<? super E> filter);

  /**
   * Replaces each element of this list with the result of applying the operator to that element (optional operation).
   * @param operator the operator to apply to each element
   * @throws UnsupportedOperationException if the `replaceAll` operation is not supported by this list
   * @throws NullPointerException if the specified operator is null or if the operator result is a null value and this list does not permit null elements (optional)
   */
  public void replaceAll(UnaryOperator<E> operator);

  /**
   * Sorts this list according to the order induced by the specified `Comparator` (optional operation).
   * @param c the `Comparator` used to compare list elements. A `null` value indicates that the elements' `natural ordering` should be used
   * @throws ClassCastException if the list contains elements that are not mutually comparable using the specified comparator
   * @throws UnsupportedOperationException if the `sort` operation is not supported by this list
   * @throws IllegalArgumentException (optional) if the comparator is found to violate the `Comparator` contract
   */
  public void sort(Comparator<? super E> c);

  /**
   * Returns a string representation of this list.
   * @return a string representation of this list
   */
  public String toString();

  /**
   * Compares the specified object with this list for equality.
   * @param o the object to be compared for equality with this list
   * @return `true` if the specified object is equal to this list
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this list.
   * @return the hash code value for this list
   */
  public int hashCode();

  /**
   * Returns an iterator over the elements in this list in proper sequence.
   * @return an iterator over the elements in this list in proper sequence
   */
  public Iterator<E> iterator();

  /**
   * Returns a list iterator over the elements in this list (in proper sequence).
   * @return a list iterator over the elements in this list (in proper sequence)
   */
  public ListIterator<E> listIterator();

  /**
   * Returns a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list.
   * @param index index of the first element to be returned from the list iterator (by a call to `next`)
   * @return a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index > size()`)
   */
  public ListIterator<E> listIterator(int index);

  /**
   * Returns a `Spliterator` over the elements in this list.
   * @return a `Spliterator` over the elements in this list
   */
  public Spliterator<E> spliterator();

  /**
   * Returns a view of the portion of this list between `fromIndex`, inclusive, and `toIndex`, exclusive.
   * @param fromIndex low endpoint (inclusive) of the subList
   * @param toIndex high endpoint (exclusive) of the subList
   * @return a view of the specified range within this list
   */
  public List<E> subList(int fromIndex, int toIndex);

  /**
   * Returns a reverse-ordered view of this collection.
   * @return a reverse-ordered view of this collection
   */
  public List<E> reversed();
}
