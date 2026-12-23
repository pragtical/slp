import java.util.Vector;

/**
 * The `Vector` class implements a growable array of objects.
 */
public class Vector extends AbstractList, List, RandomAccess, Cloneable, Serializable {

  /**
   * Constructs an empty vector with the specified initial capacity and capacity increment.
   * @param initialCapacity the initial capacity of the vector
   * @param capacityIncrement the amount by which the capacity is increased when the vector overflows
   * @throws IllegalArgumentException if the specified initial capacity is negative
   */
  public Vector(int initialCapacity, int capacityIncrement);

  /**
   * Constructs an empty vector with the specified initial capacity and with its capacity increment equal to zero.
   * @param initialCapacity the initial capacity of the vector
   * @throws IllegalArgumentException if the specified initial capacity is negative
   */
  public Vector(int initialCapacity);

  /**
   * Constructs an empty vector so that its internal data array has size `10` and its standard capacity increment is zero.
   */
  public Vector();

  /**
   * Constructs a vector containing the elements of the specified collection, in the order they are returned by the collection's iterator.
   * @param c the collection whose elements are to be placed into this vector
   * @throws NullPointerException if the specified collection is null
   */
  public Vector(Collection<? extends E> c);

  /**
   * Copies the components of this vector into the specified array.
   * @param anArray the array into which the components get copied
   * @throws NullPointerException if the given array is null
   * @throws IndexOutOfBoundsException if the specified array is not large enough to hold all the components of this vector
   * @throws ArrayStoreException if a component of this vector is not of a runtime type that can be stored in the specified array
   */
  public void copyInto(Object[] anArray);

  /**
   * Trims the capacity of this vector to be the vector's current size.
   */
  public void trimToSize();

  /**
   * Increases the capacity of this vector, if necessary, to ensure that it can hold at least the number of components specified by the minimum capacity argument.
   * @param minCapacity the desired minimum capacity
   */
  public void ensureCapacity(int minCapacity);

  /**
   * Sets the size of this vector.
   * @param newSize the new size of this vector
   * @throws ArrayIndexOutOfBoundsException if the new size is negative
   */
  public void setSize(int newSize);

  /**
   * Returns the current capacity of this vector.
   * @return the current capacity (the length of its internal data array, kept in the field `elementData` of this vector)
   */
  public int capacity();

  /**
   * Returns the number of components in this vector.
   * @return the number of components in this vector
   */
  public int size();

  /**
   * Tests if this vector has no components.
   * @return `true` if and only if this vector has no components, that is, its size is zero; `false` otherwise.
   */
  public boolean isEmpty();

  /**
   * Returns an enumeration of the components of this vector.
   * @return an enumeration of the components of this vector
   */
  public Enumeration<E> elements();

  /**
   * Returns `true` if this vector contains the specified element.
   * @param o element whose presence in this vector is to be tested
   * @return `true` if this vector contains the specified element
   */
  public boolean contains(Object o);

  /**
   * Returns the index of the first occurrence of the specified element in this vector, or -1 if this vector does not contain the element.
   * @param o element to search for
   * @return the index of the first occurrence of the specified element in this vector, or -1 if this vector does not contain the element
   */
  public int indexOf(Object o);

  /**
   * Returns the index of the first occurrence of the specified element in this vector, searching forwards from `index`, or returns -1 if the element is not found.
   * @param o element to search for
   * @param index index to start searching from
   * @return the index of the first occurrence of the element in this vector at position `index` or later in the vector; `-1` if the element is not found.
   * @throws IndexOutOfBoundsException if the specified index is negative
   */
  public int indexOf(Object o, int index);

  /**
   * Returns the index of the last occurrence of the specified element in this vector, or -1 if this vector does not contain the element.
   * @param o element to search for
   * @return the index of the last occurrence of the specified element in this vector, or -1 if this vector does not contain the element
   */
  public int lastIndexOf(Object o);

  /**
   * Returns the index of the last occurrence of the specified element in this vector, searching backwards from `index`, or returns -1 if the element is not found.
   * @param o element to search for
   * @param index index to start searching backwards from
   * @return the index of the last occurrence of the element at position less than or equal to `index` in this vector; -1 if the element is not found.
   * @throws IndexOutOfBoundsException if the specified index is greater than or equal to the current size of this vector
   */
  public int lastIndexOf(Object o, int index);

  /**
   * Returns the component at the specified index.
   * @param index an index into this vector
   * @return the component at the specified index
   * @throws ArrayIndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E elementAt(int index);

  /**
   * Returns the first component (the item at index `0`) of this vector.
   * @return the first component of this vector
   * @throws NoSuchElementException if this vector has no components
   */
  public E firstElement();

  /**
   * Returns the last component of the vector.
   * @return the last component of the vector, i.e., the component at index `size() - 1`
   * @throws NoSuchElementException if this vector is empty
   */
  public E lastElement();

  /**
   * Sets the component at the specified `index` of this vector to be the specified object.
   * @param obj what the component is to be set to
   * @param index the specified index
   * @throws ArrayIndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public void setElementAt(E obj, int index);

  /**
   * Deletes the component at the specified index.
   * @param index the index of the object to remove
   * @throws ArrayIndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public void removeElementAt(int index);

  /**
   * Inserts the specified object as a component in this vector at the specified `index`.
   * @param obj the component to insert
   * @param index where to insert the new component
   * @throws ArrayIndexOutOfBoundsException if the index is out of range (`index < 0 || index > size()`)
   */
  public void insertElementAt(E obj, int index);

  /**
   * Adds the specified component to the end of this vector, increasing its size by one.
   * @param obj the component to be added
   */
  public void addElement(E obj);

  /**
   * Removes the first (lowest-indexed) occurrence of the argument from this vector.
   * @param obj the component to be removed
   * @return `true` if the argument was a component of this vector; `false` otherwise.
   */
  public boolean removeElement(Object obj);

  /**
   * Removes all components from this vector and sets its size to zero.
   */
  public void removeAllElements();

  /**
   * Returns a clone of this vector.
   * @return a clone of this vector
   */
  public Object clone();

  /**
   * Returns an array containing all of the elements in this Vector in the correct order.
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this Vector in the correct order; the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of the Vector are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose.
   * @return an array containing the elements of the Vector
   * @throws ArrayStoreException if the runtime type of a, `<T>`, is not a supertype of the runtime type, `<E>`, of every element in this Vector
   * @throws NullPointerException if the given array is null
   */
  public T[] toArray(T[] a);

  /**
   * Returns the element at the specified position in this Vector.
   * @param index index of the element to return
   * @return object at the specified index
   * @throws ArrayIndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E get(int index);

  /**
   * Replaces the element at the specified position in this Vector with the specified element.
   * @param index index of the element to replace
   * @param element element to be stored at the specified position
   * @return the element previously at the specified position
   * @throws ArrayIndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E set(int index, E element);

  /**
   * Appends the specified element to the end of this Vector.
   * @param e element to be appended to this Vector
   * @return `true` (as specified by `Collection#add`)
   */
  public boolean add(E e);

  /**
   * Removes the first occurrence of the specified element in this Vector If the Vector does not contain the element, it is unchanged.
   * @param o element to be removed from this Vector, if present
   * @return true if the Vector contained the specified element
   */
  public boolean remove(Object o);

  /**
   * Inserts the specified element at the specified position in this Vector.
   * @param index index at which the specified element is to be inserted
   * @param element element to be inserted
   * @throws ArrayIndexOutOfBoundsException if the index is out of range (`index < 0 || index > size()`)
   */
  public void add(int index, E element);

  /**
   * Removes the element at the specified position in this Vector.
   * @param index the index of the element to be removed
   * @return element that was removed
   * @throws ArrayIndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E remove(int index);

  /**
   * Removes all of the elements from this Vector.
   */
  public void clear();

  /**
   * Returns true if this Vector contains all of the elements in the specified Collection.
   * @param c a collection whose elements will be tested for containment in this Vector
   * @return true if this Vector contains all of the elements in the specified collection
   * @throws NullPointerException if the specified collection is null
   */
  public boolean containsAll(Collection<?> c);

  /**
   * Appends all of the elements in the specified Collection to the end of this Vector, in the order that they are returned by the specified Collection's Iterator.
   * @param c elements to be inserted into this Vector
   * @return `true` if this Vector changed as a result of the call
   * @throws NullPointerException if the specified collection is null
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Removes from this Vector all of its elements that are contained in the specified Collection.
   * @param c a collection of elements to be removed from the Vector
   * @return true if this Vector changed as a result of the call
   * @throws ClassCastException if the types of one or more elements in this vector are incompatible with the specified collection (optional)
   * @throws NullPointerException if this vector contains one or more null elements and the specified collection does not support null elements (optional), or if the specified collection is null
   */
  public boolean removeAll(Collection<?> c);

  /**
   * Retains only the elements in this Vector that are contained in the specified Collection.
   * @param c a collection of elements to be retained in this Vector (all other elements are removed)
   * @return true if this Vector changed as a result of the call
   * @throws ClassCastException if the types of one or more elements in this vector are incompatible with the specified collection (optional)
   * @throws NullPointerException if this vector contains one or more null elements and the specified collection does not support null elements (optional), or if the specified collection is null
   */
  public boolean retainAll(Collection<?> c);

  /**
   * Removes all of the elements of this collection that satisfy the given predicate (optional operation).
   * @param filter a predicate which returns `true` for elements to be removed
   * @return `true` if any elements were removed
   * @throws NullPointerException if the specified filter is null
   * @throws UnsupportedOperationException if the `removeIf` operation is not supported by this collection
   */
  public boolean removeIf(Predicate<? super E> filter);

  /**
   * Inserts all of the elements in the specified Collection into this Vector at the specified position.
   * @param index index at which to insert the first element from the specified collection
   * @param c elements to be inserted into this Vector
   * @return `true` if this Vector changed as a result of the call
   * @throws ArrayIndexOutOfBoundsException if the index is out of range (`index < 0 || index > size()`)
   * @throws NullPointerException if the specified collection is null
   */
  public boolean addAll(int index, Collection<? extends E> c);

  /**
   * Compares the specified Object with this Vector for equality.
   * @param o the Object to be compared for equality with this Vector
   * @return true if the specified Object is equal to this Vector
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this Vector.
   */
  public int hashCode();

  /**
   * Returns a string representation of this Vector, containing the String representation of each element.
   */
  public String toString();

  /**
   * Returns a view of the portion of this List between fromIndex, inclusive, and toIndex, exclusive.
   * @param fromIndex low endpoint (inclusive) of the subList
   * @param toIndex high endpoint (exclusive) of the subList
   * @return a view of the specified range within this List
   * @throws IndexOutOfBoundsException if an endpoint index value is out of range `(fromIndex < 0 || toIndex > size)`
   * @throws IllegalArgumentException if the endpoint indices are out of order `(fromIndex > toIndex)`
   */
  public List<E> subList(int fromIndex, int toIndex);

  /**
   * Returns a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list.
   */
  public ListIterator<E> listIterator(int index);

  /**
   * Returns a list iterator over the elements in this list (in proper sequence).
   */
  public ListIterator<E> listIterator();

  /**
   * Returns an iterator over the elements in this list in proper sequence.
   * @return an iterator over the elements in this list in proper sequence
   */
  public Iterator<E> iterator();

  /**
   * Apply `action` to each element in iteration order, when defined. An exception from the action stops traversal.
   */
  public void forEach(Consumer<? super E> action);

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
   * Creates a late-binding and fail-fast `Spliterator` over the elements in this list.
   * @return a `Spliterator` over the elements in this list
   */
  public Spliterator<E> spliterator();
}
