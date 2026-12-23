import java.util.Set;

/**
 * A collection that contains no duplicate elements.
 */
public interface Set extends Collection {

  /**
   * Returns the number of elements in this set (its cardinality).
   * @return the number of elements in this set (its cardinality)
   */
  public int size();

  /**
   * Returns `true` if this set contains no elements.
   * @return `true` if this set contains no elements
   */
  public boolean isEmpty();

  /**
   * Returns `true` if this set contains the specified element.
   * @param o element whose presence in this set is to be tested
   * @return `true` if this set contains the specified element
   * @throws ClassCastException if the type of the specified element is incompatible with this set (optional)
   * @throws NullPointerException if the specified element is null and this set does not permit null elements (optional)
   */
  public boolean contains(Object o);

  /**
   * Returns an iterator over the elements in this set.
   * @return an iterator over the elements in this set
   */
  public Iterator<E> iterator();

  /**
   * Returns an array containing all of the elements in this set.
   * @return an array containing all the elements in this set
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this set; the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of this set are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose.
   * @return an array containing all the elements in this set
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this set
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Adds the specified element to this set if it is not already present (optional operation).
   * @param e element to be added to this set
   * @return `true` if this set did not already contain the specified element
   * @throws UnsupportedOperationException if the `add` operation is not supported by this set
   * @throws ClassCastException if the class of the specified element prevents it from being added to this set
   * @throws NullPointerException if the specified element is null and this set does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this set
   */
  public boolean add(E e);

  /**
   * Removes the specified element from this set if it is present (optional operation).
   * @param o object to be removed from this set, if present
   * @return `true` if this set contained the specified element
   * @throws ClassCastException if the type of the specified element is incompatible with this set (optional)
   * @throws NullPointerException if the specified element is null and this set does not permit null elements (optional)
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this set
   */
  public boolean remove(Object o);

  /**
   * Returns `true` if this set contains all of the elements of the specified collection.
   * @param c collection to be checked for containment in this set
   * @return `true` if this set contains all of the elements of the specified collection
   * @throws ClassCastException if the types of one or more elements in the specified collection are incompatible with this set (optional)
   * @throws NullPointerException if the specified collection contains one or more null elements and this set does not permit null elements (optional), or if the specified collection is null
   */
  public boolean containsAll(Collection<?> c);

  /**
   * Adds all of the elements in the specified collection to this set if they're not already present (optional operation).
   * @param c collection containing elements to be added to this set
   * @return `true` if this set changed as a result of the call
   * @throws UnsupportedOperationException if the `addAll` operation is not supported by this set
   * @throws ClassCastException if the class of an element of the specified collection prevents it from being added to this set
   * @throws NullPointerException if the specified collection contains one or more null elements and this set does not permit null elements, or if the specified collection is null
   * @throws IllegalArgumentException if some property of an element of the specified collection prevents it from being added to this set
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Retains only the elements in this set that are contained in the specified collection (optional operation).
   * @param c collection containing elements to be retained in this set
   * @return `true` if this set changed as a result of the call
   * @throws UnsupportedOperationException if the `retainAll` operation is not supported by this set
   * @throws ClassCastException if the class of an element of this set is incompatible with the specified collection (optional)
   * @throws NullPointerException if this set contains a null element and the specified collection does not permit null elements (optional), or if the specified collection is null
   */
  public boolean retainAll(Collection<?> c);

  /**
   * Removes from this set all of its elements that are contained in the specified collection (optional operation).
   * @param c collection containing elements to be removed from this set
   * @return `true` if this set changed as a result of the call
   * @throws UnsupportedOperationException if the `removeAll` operation is not supported by this set
   * @throws ClassCastException if the class of an element of this set is incompatible with the specified collection (optional)
   * @throws NullPointerException if this set contains a null element and the specified collection does not permit null elements (optional), or if the specified collection is null
   */
  public boolean removeAll(Collection<?> c);

  /**
   * Removes all of the elements from this set (optional operation).
   * @throws UnsupportedOperationException if the `clear` method is not supported by this set
   */
  public void clear();

  /**
   * Compares the specified object with this set for equality.
   * @param o object to be compared for equality with this set
   * @return `true` if the specified object is equal to this set
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this set.
   * @return the hash code value for this set
   */
  public int hashCode();

  /**
   * Creates a `Spliterator` over the elements in this set.
   * @return a `Spliterator` over the elements in this set
   */
  public Spliterator<E> spliterator();

  /**
   * Returns an unmodifiable set containing zero elements.
   * @return an empty `Set`
   */
  public static Set<E> of();

  /**
   * Returns an unmodifiable set containing one element.
   * @param e1 the single element
   * @return a `Set` containing the specified element
   * @throws NullPointerException if the element is `null`
   */
  public static Set<E> of(E e1);

  /**
   * Returns an unmodifiable set containing two elements.
   * @param e1 the first element
   * @param e2 the second element
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if the elements are duplicates
   * @throws NullPointerException if an element is `null`
   */
  public static Set<E> of(E e1, E e2);

  /**
   * Returns an unmodifiable set containing three elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if there are any duplicate elements
   * @throws NullPointerException if an element is `null`
   */
  public static Set<E> of(E e1, E e2, E e3);

  /**
   * Returns an unmodifiable set containing four elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if there are any duplicate elements
   * @throws NullPointerException if an element is `null`
   */
  public static Set<E> of(E e1, E e2, E e3, E e4);

  /**
   * Returns an unmodifiable set containing five elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if there are any duplicate elements
   * @throws NullPointerException if an element is `null`
   */
  public static Set<E> of(E e1, E e2, E e3, E e4, E e5);

  /**
   * Returns an unmodifiable set containing six elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @param e6 the sixth element
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if there are any duplicate elements
   * @throws NullPointerException if an element is `null`
   */
  public static Set<E> of(E e1, E e2, E e3, E e4, E e5, E e6);

  /**
   * Returns an unmodifiable set containing seven elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @param e6 the sixth element
   * @param e7 the seventh element
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if there are any duplicate elements
   * @throws NullPointerException if an element is `null`
   */
  public static Set<E> of(E e1, E e2, E e3, E e4, E e5, E e6, E e7);

  /**
   * Returns an unmodifiable set containing eight elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @param e6 the sixth element
   * @param e7 the seventh element
   * @param e8 the eighth element
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if there are any duplicate elements
   * @throws NullPointerException if an element is `null`
   */
  public static Set<E> of(E e1, E e2, E e3, E e4, E e5, E e6, E e7, E e8);

  /**
   * Returns an unmodifiable set containing nine elements.
   * @param e1 the first element
   * @param e2 the second element
   * @param e3 the third element
   * @param e4 the fourth element
   * @param e5 the fifth element
   * @param e6 the sixth element
   * @param e7 the seventh element
   * @param e8 the eighth element
   * @param e9 the ninth element
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if there are any duplicate elements
   * @throws NullPointerException if an element is `null`
   */
  public static Set<E> of(E e1, E e2, E e3, E e4, E e5, E e6, E e7, E e8, E e9);

  /**
   * Returns an unmodifiable set containing ten elements.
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
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if there are any duplicate elements
   * @throws NullPointerException if an element is `null`
   */
  public static Set<E> of(E e1, E e2, E e3, E e4, E e5, E e6, E e7, E e8, E e9, E e10);

  /**
   * Returns an unmodifiable set containing an arbitrary number of elements.
   * @param elements the elements to be contained in the set
   * @return a `Set` containing the specified elements
   * @throws IllegalArgumentException if there are any duplicate elements
   * @throws NullPointerException if an element is `null` or if the array is `null`
   */
  public static Set<E> of(E... elements);

  /**
   * Returns an unmodifiable Set containing the elements of the given Collection.
   * @param coll a `Collection` from which elements are drawn, must be non-null
   * @return a `Set` containing the elements of the given `Collection`
   * @throws NullPointerException if coll is null, or if it contains any nulls
   */
  public static Set<E> copyOf(Collection<? extends E> coll);

  /**
   * {@return a new lazily computed set whose logical membership for each distinct element candidate in the set of `elementCandidates` is computed via the provided `computingFunction` on demand}
   * @param elementCandidates the (non-null) element candidates to be evaluated
   * @param computingFunction to invoke whenever the membership status of an element candidate is first computed
   * @throws NullPointerException if the provided set of `elementCandidates` is `null`, if the set of `elementCandidates` contains a `null` element, or if the provided `computingFunction` is `null`
   */
  public static Set<E> ofLazy(Set<? extends E> elementCandidates, Predicate<? super E> computingFunction);
}
