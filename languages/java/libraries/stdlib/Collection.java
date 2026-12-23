import java.util.Collection;

/**
 * The root interface in the collection hierarchy.
 */
public interface Collection extends Iterable {

  /**
   * Returns the number of elements in this collection.
   * @return the number of elements in this collection
   */
  public int size();

  /**
   * Returns `true` if this collection contains no elements.
   * @return `true` if this collection contains no elements
   */
  public boolean isEmpty();

  /**
   * Returns `true` if this collection contains the specified element.
   * @param o element whose presence in this collection is to be tested
   * @return `true` if this collection contains the specified element
   * @throws ClassCastException if the type of the specified element is incompatible with this collection (`optional`)
   * @throws NullPointerException if the specified element is null and this collection does not permit null elements (`optional`)
   */
  public boolean contains(Object o);

  /**
   * Returns an iterator over the elements in this collection.
   * @return an `Iterator` over the elements in this collection
   */
  public Iterator<E> iterator();

  /**
   * Returns an array containing all of the elements in this collection.
   * @return an array, whose `runtime component type` is `Object`, containing all of the elements in this collection
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this collection; the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of this collection are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose.
   * @return an array containing all of the elements in this collection
   * @throws ArrayStoreException if the runtime type of any element in this collection is not assignable to the `runtime component type` of the specified array
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
   * @param generator a function which produces a new array of the desired type and the provided length
   * @return an array containing all of the elements in this collection
   * @throws ArrayStoreException if the runtime type of any element in this collection is not assignable to the `runtime component type` of the generated array
   * @throws NullPointerException if the generator function is null
   */
  public T[] toArray(IntFunction<T[]> generator);

  /**
   * Ensures that this collection contains the specified element (optional operation).
   * @param e element whose presence in this collection is to be ensured
   * @return `true` if this collection changed as a result of the call
   * @throws UnsupportedOperationException if the `add` operation is not supported by this collection
   * @throws ClassCastException if the class of the specified element prevents it from being added to this collection
   * @throws NullPointerException if the specified element is null and this collection does not permit null elements
   * @throws IllegalArgumentException if some property of the element prevents it from being added to this collection
   * @throws IllegalStateException if the element cannot be added at this time due to insertion restrictions
   */
  public boolean add(E e);

  /**
   * Removes a single instance of the specified element from this collection, if it is present (optional operation).
   * @param o element to be removed from this collection, if present
   * @return `true` if an element was removed as a result of this call
   * @throws ClassCastException if the type of the specified element is incompatible with this collection (`optional`)
   * @throws NullPointerException if the specified element is null and this collection does not permit null elements (`optional`)
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this collection
   */
  public boolean remove(Object o);

  /**
   * Returns `true` if this collection contains all of the elements in the specified collection.
   * @param c collection to be checked for containment in this collection
   * @return `true` if this collection contains all of the elements in the specified collection
   * @throws ClassCastException if the types of one or more elements in the specified collection are incompatible with this collection (`optional`)
   * @throws NullPointerException if the specified collection contains one or more null elements and this collection does not permit null elements (`optional`) or if the specified collection is null.
   */
  public boolean containsAll(Collection<?> c);

  /**
   * Adds all of the elements in the specified collection to this collection (optional operation).
   * @param c collection containing elements to be added to this collection
   * @return `true` if this collection changed as a result of the call
   * @throws UnsupportedOperationException if the `addAll` operation is not supported by this collection
   * @throws ClassCastException if the class of an element of the specified collection prevents it from being added to this collection
   * @throws NullPointerException if the specified collection contains a null element and this collection does not permit null elements, or if the specified collection is null
   * @throws IllegalArgumentException if some property of an element of the specified collection prevents it from being added to this collection
   * @throws IllegalStateException if not all the elements can be added at this time due to insertion restrictions
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Removes all of this collection's elements that are also contained in the specified collection (optional operation).
   * @param c collection containing elements to be removed from this collection
   * @return `true` if this collection changed as a result of the call
   * @throws UnsupportedOperationException if the `removeAll` operation is not supported by this collection
   * @throws ClassCastException if the types of one or more elements in this collection are incompatible with the specified collection (`optional`)
   * @throws NullPointerException if this collection contains one or more null elements and the specified collection does not support null elements (`optional`) or if the specified collection is null
   */
  public boolean removeAll(Collection<?> c);

  /**
   * Removes all of the elements of this collection that satisfy the given predicate (optional operation).
   * @param filter a predicate which returns `true` for elements to be removed
   * @return `true` if any elements were removed
   * @throws NullPointerException if the specified filter is null
   * @throws UnsupportedOperationException if the `removeIf` operation is not supported by this collection
   */
  public boolean removeIf(Predicate<? super E> filter);

  /**
   * Retains only the elements in this collection that are contained in the specified collection (optional operation).
   * @param c collection containing elements to be retained in this collection
   * @return `true` if this collection changed as a result of the call
   * @throws UnsupportedOperationException if the `retainAll` operation is not supported by this collection
   * @throws ClassCastException if the types of one or more elements in this collection are incompatible with the specified collection (`optional`)
   * @throws NullPointerException if this collection contains one or more null elements and the specified collection does not permit null elements (`optional`) or if the specified collection is null
   */
  public boolean retainAll(Collection<?> c);

  /**
   * Removes all of the elements from this collection (optional operation).
   * @throws UnsupportedOperationException if the `clear` operation is not supported by this collection
   */
  public void clear();

  /**
   * Compares the specified object with this collection for equality.
   * @param o object to be compared for equality with this collection
   * @return `true` if the specified object is equal to this collection
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this collection.
   * @return the hash code value for this collection
   */
  public int hashCode();

  /**
   * Creates a `Spliterator` over the elements in this collection.
   * @return a `Spliterator` over the elements in this collection
   */
  public Spliterator<E> spliterator();

  /**
   * Returns a sequential `Stream` with this collection as its source.
   * @return a sequential `Stream` over the elements in this collection
   */
  public Stream<E> stream();

  /**
   * Returns a possibly parallel `Stream` with this collection as its source.
   * @return a possibly parallel `Stream` over the elements in this collection
   */
  public Stream<E> parallelStream();
}
