import java.util.List;

/**
 * An ordered collection, where the user has precise control over where in the list each element is inserted.
 */
public interface List extends SequencedCollection {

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
   * @throws ClassCastException if the type of the specified element is incompatible with this list (optional)
   * @throws NullPointerException if the specified element is null and this list does not permit null elements (optional)
   */
  public boolean contains(Object o);

  /**
   * Returns an iterator over the elements in this list in proper sequence.
   * @return an iterator over the elements in this list in proper sequence
   */
  public Iterator<E> iterator();

  /**
   * Returns an array containing all of the elements in this list in proper sequence (from first to last element).
   * @return an array containing all of the elements in this list in proper sequence
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this list in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of this list are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose.
   * @return an array containing the elements of this list
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this list
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Appends the specified element to the end of this list (optional operation).
   * @param e element to be appended to this list
   * @return `true` (as specified by `Collection#add`)
   * @throws UnsupportedOperationException if the `add` operation is not supported by this list
   * @throws ClassCastException if the class of the specified element prevents it from being added to this list
   * @throws NullPointerException if the specified element is null and this list does not permit null elements
   * @throws IllegalArgumentException if some property of this element prevents it from being added to this list
   */
  public boolean add(E e);

  /**
   * Removes the first occurrence of the specified element from this list, if it is present (optional operation).
   * @param o element to be removed from this list, if present
   * @return `true` if this list contained the specified element
   * @throws ClassCastException if the type of the specified element is incompatible with this list (optional)
   * @throws NullPointerException if the specified element is null and this list does not permit null elements (optional)
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this list
   */
  public boolean remove(Object o);

  /**
   * Returns `true` if this list contains all of the elements of the specified collection.
   * @param c collection to be checked for containment in this list
   * @return `true` if this list contains all of the elements of the specified collection
   * @throws ClassCastException if the types of one or more elements in the specified collection are incompatible with this list (optional)
   * @throws NullPointerException if the specified collection contains one or more null elements and this list does not permit null elements (optional), or if the specified collection is null
   */
  public boolean containsAll(Collection<?> c);

  /**
   * Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's iterator (optional operation).
   * @param c collection containing elements to be added to this list
   * @return `true` if this list changed as a result of the call
   * @throws UnsupportedOperationException if the `addAll` operation is not supported by this list
   * @throws ClassCastException if the class of an element of the specified collection prevents it from being added to this list
   * @throws NullPointerException if the specified collection contains one or more null elements and this list does not permit null elements, or if the specified collection is null
   * @throws IllegalArgumentException if some property of an element of the specified collection prevents it from being added to this list
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Inserts all of the elements in the specified collection into this list at the specified position (optional operation).
   * @param index index at which to insert the first element from the specified collection
   * @param c collection containing elements to be added to this list
   * @return `true` if this list changed as a result of the call
   * @throws UnsupportedOperationException if the `addAll` operation is not supported by this list
   * @throws ClassCastException if the class of an element of the specified collection prevents it from being added to this list
   * @throws NullPointerException if the specified collection contains one or more null elements and this list does not permit null elements, or if the specified collection is null
   * @throws IllegalArgumentException if some property of an element of the specified collection prevents it from being added to this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index > size()`)
   */
  public boolean addAll(int index, Collection<? extends E> c);

  /**
   * Removes from this list all of its elements that are contained in the specified collection (optional operation).
   * @param c collection containing elements to be removed from this list
   * @return `true` if this list changed as a result of the call
   * @throws UnsupportedOperationException if the `removeAll` operation is not supported by this list
   * @throws ClassCastException if the class of an element of this list is incompatible with the specified collection (optional)
   * @throws NullPointerException if this list contains a null element and the specified collection does not permit null elements (optional), or if the specified collection is null
   */
  public boolean removeAll(Collection<?> c);

  /**
   * Retains only the elements in this list that are contained in the specified collection (optional operation).
   * @param c collection containing elements to be retained in this list
   * @return `true` if this list changed as a result of the call
   * @throws UnsupportedOperationException if the `retainAll` operation is not supported by this list
   * @throws ClassCastException if the class of an element of this list is incompatible with the specified collection (optional)
   * @throws NullPointerException if this list contains a null element and the specified collection does not permit null elements (optional), or if the specified collection is null
   */
  public boolean retainAll(Collection<?> c);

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
   * Removes all of the elements from this list (optional operation).
   * @throws UnsupportedOperationException if the `clear` operation is not supported by this list
   */
  public void clear();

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
   * Returns the element at the specified position in this list.
   * @param index index of the element to return
   * @return the element at the specified position in this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E get(int index);

  /**
   * Replaces the element at the specified position in this list with the specified element (optional operation).
   * @param index index of the element to replace
   * @param element element to be stored at the specified position
   * @return the element previously at the specified position
   * @throws UnsupportedOperationException if the `set` operation is not supported by this list
   * @throws ClassCastException if the class of the specified element prevents it from being added to this list
   * @throws NullPointerException if the specified element is null and this list does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E set(int index, E element);

  /**
   * Inserts the specified element at the specified position in this list (optional operation).
   * @param index index at which the specified element is to be inserted
   * @param element element to be inserted
   * @throws UnsupportedOperationException if the `add` operation is not supported by this list
   * @throws ClassCastException if the class of the specified element prevents it from being added to this list
   * @throws NullPointerException if the specified element is null and this list does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index > size()`)
   */
  public void add(int index, E element);

  /**
   * Removes the element at the specified position in this list (optional operation).
   * @param index the index of the element to be removed
   * @return the element previously at the specified position
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E remove(int index);

  /**
   * Returns the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element.
   * @param o element to search for
   * @return the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element
   * @throws ClassCastException if the type of the specified element is incompatible with this list (optional)
   * @throws NullPointerException if the specified element is null and this list does not permit null elements (optional)
   */
  public int indexOf(Object o);

  /**
   * Returns the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element.
   * @param o element to search for
   * @return the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element
   * @throws ClassCastException if the type of the specified element is incompatible with this list (optional)
   * @throws NullPointerException if the specified element is null and this list does not permit null elements (optional)
   */
  public int lastIndexOf(Object o);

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
   * Returns a view of the portion of this list between the specified `fromIndex`, inclusive, and `toIndex`, exclusive.
   * @param fromIndex low endpoint (inclusive) of the subList
   * @param toIndex high endpoint (exclusive) of the subList
   * @return a view of the specified range within this list
   * @throws IndexOutOfBoundsException for an illegal endpoint index value (`fromIndex < 0 || toIndex > size || fromIndex > toIndex`)
   */
  public List<E> subList(int fromIndex, int toIndex);

  /**
   * Creates a `Spliterator` over the elements in this list.
   * @return a `Spliterator` over the elements in this list
   */
  public Spliterator<E> spliterator();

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
  public List<E> reversed();

  /**
   * Returns an unmodifiable list containing zero elements.
   * @return an empty `List`
   */
  public static List<E> of();

  /**
   * Returns an unmodifiable list containing one element.
   * @param e1 the single element
   * @return a `List` containing the specified element
   * @throws NullPointerException if the element is `null`
   */
  public static List<E> of(E e1);

  /**
   * Returns an unmodifiable list containing two elements.
   * @param e1 the first element
   * @param e2 the second element
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null`
   */
  public static List<E> of(E e1, E e2);

  /**
   * Returns an unmodifiable list containing three elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null`
   */
  public static List<E> of(E e1, E e2, E e3);

  /**
   * Returns an unmodifiable list containing four elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null`
   */
  public static List<E> of(E e1, E e2, E e3, E e4);

  /**
   * Returns an unmodifiable list containing five elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null`
   */
  public static List<E> of(E e1, E e2, E e3, E e4, E e5);

  /**
   * Returns an unmodifiable list containing six elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @param e6 the sixth element
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null`
   */
  public static List<E> of(E e1, E e2, E e3, E e4, E e5, E e6);

  /**
   * Returns an unmodifiable list containing seven elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @param e6 the sixth element
   * @param e7 the seventh element
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null`
   */
  public static List<E> of(E e1, E e2, E e3, E e4, E e5, E e6, E e7);

  /**
   * Returns an unmodifiable list containing eight elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @param e6 the sixth element
   * @param e7 the seventh element
   * @param e8 the eighth element
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null`
   */
  public static List<E> of(E e1, E e2, E e3, E e4, E e5, E e6, E e7, E e8);

  /**
   * Returns an unmodifiable list containing nine elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @param e6 the sixth element
   * @param e7 the seventh element
   * @param e8 the eighth element
   * @param e9 the ninth element
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null`
   */
  public static List<E> of(E e1, E e2, E e3, E e4, E e5, E e6, E e7, E e8, E e9);

  /**
   * Returns an unmodifiable list containing ten elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @param e6 the sixth element
   * @param e7 the seventh element
   * @param e8 the eighth element
   * @param e9 the ninth element
   * @param e10 the tenth element
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null`
   */
  public static List<E> of(E e1, E e2, E e3, E e4, E e5, E e6, E e7, E e8, E e9, E e10);

  /**
   * Returns an unmodifiable list containing an arbitrary number of elements.
   * @param elements the elements to be contained in the list
   * @return a `List` containing the specified elements
   * @throws NullPointerException if an element is `null` or if the array is `null`
   */
  public static List<E> of(E... elements);

  /**
   * Returns an unmodifiable List containing the elements of the given Collection, in its iteration order.
   * @param coll a `Collection` from which elements are drawn, must be non-null
   * @return a `List` containing the elements of the given `Collection`
   * @throws NullPointerException if coll is null, or if it contains any nulls
   */
  public static List<E> copyOf(Collection<? extends E> coll);

  /**
   * Returns a new lazily computed list of the provided `size`.
   * @param size the size of the returned lazy list
   * @param computingFunction to invoke whenever an element is first accessed (may not return `null`)
   * @throws IllegalArgumentException if the provided `size` is negative.
   * @throws NullPointerException if the provided `computingFunction` is `null`
   */
  public static List<E> ofLazy(int size, IntFunction<? extends E> computingFunction);
}
