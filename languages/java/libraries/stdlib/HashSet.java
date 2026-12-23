import java.util.HashSet;

/**
 * This class implements the `Set` interface, backed by a hash table (actually a `HashMap` instance).
 */
public class HashSet extends AbstractSet, Set, Cloneable, Serializable {

  /**
   * Constructs a new, empty set; the backing `HashMap` instance has default initial capacity (16) and load factor (0.75).
   */
  public HashSet();

  /**
   * Constructs a new set containing the elements in the specified collection.
   * @param c the collection whose elements are to be placed into this set
   * @throws NullPointerException if the specified collection is null
   */
  public HashSet(Collection<? extends E> c);

  /**
   * Constructs a new, empty set; the backing `HashMap` instance has the specified initial capacity and the specified load factor.
   * @param initialCapacity the initial capacity of the hash map
   * @param loadFactor the load factor of the hash map
   * @throws IllegalArgumentException if the initial capacity is less than zero, or if the load factor is nonpositive
   */
  public HashSet(int initialCapacity, float loadFactor);

  /**
   * Constructs a new, empty set; the backing `HashMap` instance has the specified initial capacity and default load factor (0.75).
   * @param initialCapacity the initial capacity of the hash table
   * @throws IllegalArgumentException if the initial capacity is less than zero
   */
  public HashSet(int initialCapacity);

  /**
   * Returns an iterator over the elements in this set.
   * @return an Iterator over the elements in this set
   */
  public Iterator<E> iterator();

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
   */
  public boolean contains(Object o);

  /**
   * Adds the specified element to this set if it is not already present.
   * @param e element to be added to this set
   * @return `true` if this set did not already contain the specified element
   */
  public boolean add(E e);

  /**
   * Removes the specified element from this set if it is present.
   * @param o object to be removed from this set, if present
   * @return `true` if the set contained the specified element
   */
  public boolean remove(Object o);

  /**
   * Removes all of the elements from this set.
   */
  public void clear();

  /**
   * Returns a shallow copy of this `HashSet` instance: the elements themselves are not cloned.
   * @return a shallow copy of this set
   */
  public Object clone();

  /**
   * Creates a late-binding and fail-fast `Spliterator` over the elements in this set.
   * @return a `Spliterator` over the elements in this set
   */
  public Spliterator<E> spliterator();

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
   * Creates a new, empty HashSet suitable for the expected number of elements.
   * @param numElements the expected number of elements
   * @return the newly created set
   * @throws IllegalArgumentException if numElements is negative
   */
  public static HashSet<T> newHashSet(int numElements);
}
