import java.util.concurrent.CopyOnWriteArraySet;

/**
 * A `Set` that uses an internal `CopyOnWriteArrayList` for all of its operations.
 */
public class CopyOnWriteArraySet extends AbstractSet, Serializable {

  /**
   * Creates an empty set.
   */
  public CopyOnWriteArraySet();

  /**
   * Creates a set containing all of the elements of the specified collection.
   * @param c the collection of elements to initially contain
   * @throws NullPointerException if the specified collection is null
   */
  public CopyOnWriteArraySet(Collection<? extends E> c);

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
   * @param o element whose presence in this set is to be tested
   * @return `true` if this set contains the specified element
   */
  public boolean contains(Object o);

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
   * Removes all of the elements from this set.
   */
  public void clear();

  /**
   * Removes the specified element from this set if it is present.
   * @param o object to be removed from this set, if present
   * @return `true` if this set contained the specified element
   */
  public boolean remove(Object o);

  /**
   * Adds the specified element to this set if it is not already present.
   * @param e element to be added to this set
   * @return `true` if this set did not already contain the specified element
   */
  public boolean add(E e);

  /**
   * Returns `true` if this set contains all of the elements of the specified collection.
   * @param c collection to be checked for containment in this set
   * @return `true` if this set contains all of the elements of the specified collection
   * @throws NullPointerException if the specified collection is null
   */
  public boolean containsAll(Collection<?> c);

  /**
   * Adds all of the elements in the specified collection to this set if they're not already present.
   * @param c collection containing elements to be added to this set
   * @return `true` if this set changed as a result of the call
   * @throws NullPointerException if the specified collection is null
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Removes from this set all of its elements that are contained in the specified collection.
   * @param c collection containing elements to be removed from this set
   * @return `true` if this set changed as a result of the call
   * @throws ClassCastException if the class of an element of this set is incompatible with the specified collection (optional)
   * @throws NullPointerException if this set contains a null element and the specified collection does not permit null elements (optional), or if the specified collection is null
   */
  public boolean removeAll(Collection<?> c);

  /**
   * Retains only the elements in this set that are contained in the specified collection.
   * @param c collection containing elements to be retained in this set
   * @return `true` if this set changed as a result of the call
   * @throws ClassCastException if the class of an element of this set is incompatible with the specified collection (optional)
   * @throws NullPointerException if this set contains a null element and the specified collection does not permit null elements (optional), or if the specified collection is null
   */
  public boolean retainAll(Collection<?> c);

  /**
   * Returns an iterator over the elements contained in this set in the order in which these elements were added.
   * @return an iterator over the elements in this set
   */
  public Iterator<E> iterator();

  /**
   * Compares the specified object with this set for equality.
   * @param o object to be compared for equality with this set
   * @return `true` if the specified object is equal to this set
   */
  public boolean equals(Object o);

  /**
   * Removes all of the elements of this collection that satisfy the given predicate (optional operation).
   * @param filter a predicate which returns `true` for elements to be removed
   * @return `true` if any elements were removed
   * @throws NullPointerException if the specified filter is null
   * @throws UnsupportedOperationException if the `removeIf` operation is not supported by this collection
   */
  public boolean removeIf(Predicate<? super E> filter);

  /**
   * Apply `action` to each element in iteration order, when defined. An exception from the action stops traversal.
   */
  public void forEach(Consumer<? super E> action);

  /**
   * Returns a `Spliterator` over the elements in this set in the order in which these elements were added.
   * @return a `Spliterator` over the elements in this set
   */
  public Spliterator<E> spliterator();
}
