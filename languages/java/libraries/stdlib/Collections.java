import java.util.Collections;

/**
 * This class consists exclusively of static methods that operate on or return collections.
 */
public class Collections {

  /**
   * Sorts the specified list into ascending order, according to the `natural ordering` of its elements.
   * @param list the list to be sorted.
   * @throws ClassCastException if the list contains elements that are not mutually comparable (for example, strings and integers).
   * @throws UnsupportedOperationException if the specified list's list-iterator does not support the `set` operation.
   * @throws IllegalArgumentException (optional) if the implementation detects that the natural ordering of the list elements is found to violate the `Comparable` contract
   */
  public static void sort(List<T> list);

  /**
   * Sorts the specified list according to the order induced by the specified comparator.
   * @param list the list to be sorted.
   * @param c the comparator to determine the order of the list. A `null` value indicates that the elements' natural ordering should be used.
   * @throws ClassCastException if the list contains elements that are not mutually comparable using the specified comparator.
   * @throws UnsupportedOperationException if the specified list's list-iterator does not support the `set` operation.
   * @throws IllegalArgumentException (optional) if the comparator is found to violate the `Comparator` contract
   */
  public static void sort(List<T> list, Comparator<? super T> c);

  /**
   * Searches the specified list for the specified object using the binary search algorithm.
   * @param list the list to be searched.
   * @param key the key to be searched for.
   * @throws ClassCastException if the list contains elements that are not mutually comparable (for example, strings and integers), or the search key is not mutually comparable with the elements of the list.
   */
  public static int binarySearch(List<? extends Comparable<? super T>> list, T key);

  /**
   * Searches the specified list for the specified object using the binary search algorithm.
   * @param list the list to be searched.
   * @param key the key to be searched for.
   * @param c the comparator by which the list is ordered. A `null` value indicates that the elements' `natural ordering` should be used.
   * @throws ClassCastException if the list contains elements that are not mutually comparable using the specified comparator, or the search key is not mutually comparable with the elements of the list using this comparator.
   */
  public static int binarySearch(List<? extends T> list, T key, Comparator<? super T> c);

  /**
   * Reverses the order of the elements in the specified list.
   * @param list the list whose elements are to be reversed.
   * @throws UnsupportedOperationException if the specified list or its list-iterator does not support the `set` operation.
   */
  public static void reverse(List<?> list);

  /**
   * Randomly permutes the specified list using a default source of randomness.
   * @param list the list to be shuffled.
   * @throws UnsupportedOperationException if the specified list or its list-iterator does not support the `set` operation.
   */
  public static void shuffle(List<?> list);

  /**
   * Randomly permute the specified list using the specified source of randomness.
   * @param list the list to be shuffled.
   * @param rnd the source of randomness to use to shuffle the list.
   * @throws UnsupportedOperationException if the specified list or its list-iterator does not support the `set` operation.
   */
  public static void shuffle(List<?> list, Random rnd);

  /**
   * Randomly permute the specified list using the specified source of randomness.
   * @param list the list to be shuffled.
   * @param rnd the source of randomness to use to shuffle the list.
   * @throws UnsupportedOperationException if the specified list or its list-iterator does not support the `set` operation.
   */
  public static void shuffle(List<?> list, RandomGenerator rnd);

  /**
   * Swaps the elements at the specified positions in the specified list.
   * @param list The list in which to swap elements.
   * @param i the index of one element to be swapped.
   * @param j the index of the other element to be swapped.
   * @throws IndexOutOfBoundsException if either `i` or `j` is out of range (i < 0 || i >= list.size() || j < 0 || j >= list.size()).
   */
  public static void swap(List<?> list, int i, int j);

  /**
   * Replaces all of the elements of the specified list with the specified element.
   * @param list the list to be filled with the specified element.
   * @param obj The element with which to fill the specified list.
   * @throws UnsupportedOperationException if the specified list or its list-iterator does not support the `set` operation.
   */
  public static void fill(List<? super T> list, T obj);

  /**
   * Copies all of the elements from one list into another.
   * @param dest The destination list.
   * @param src The source list.
   * @throws IndexOutOfBoundsException if the destination list is too small to contain the entire source List.
   * @throws UnsupportedOperationException if the destination list's list-iterator does not support the `set` operation.
   */
  public static void copy(List<? super T> dest, List<? extends T> src);

  /**
   * Returns the minimum element of the given collection, according to the natural ordering of its elements.
   * @param coll the collection whose minimum element is to be determined.
   * @return the minimum element of the given collection, according to the natural ordering of its elements.
   * @throws ClassCastException if the collection contains elements that are not mutually comparable (for example, strings and integers).
   * @throws NoSuchElementException if the collection is empty.
   */
  public static T min(Collection<? extends T> coll);

  /**
   * Returns the minimum element of the given collection, according to the order induced by the specified comparator.
   * @param coll the collection whose minimum element is to be determined.
   * @param comp the comparator with which to determine the minimum element. A `null` value indicates that the elements' natural ordering should be used.
   * @return the minimum element of the given collection, according to the specified comparator.
   * @throws ClassCastException if the collection contains elements that are not mutually comparable using the specified comparator.
   * @throws NoSuchElementException if the collection is empty.
   */
  public static T min(Collection<? extends T> coll, Comparator<? super T> comp);

  /**
   * Returns the maximum element of the given collection, according to the natural ordering of its elements.
   * @param coll the collection whose maximum element is to be determined.
   * @return the maximum element of the given collection, according to the natural ordering of its elements.
   * @throws ClassCastException if the collection contains elements that are not mutually comparable (for example, strings and integers).
   * @throws NoSuchElementException if the collection is empty.
   */
  public static T max(Collection<? extends T> coll);

  /**
   * Returns the maximum element of the given collection, according to the order induced by the specified comparator.
   * @param coll the collection whose maximum element is to be determined.
   * @param comp the comparator with which to determine the maximum element. A `null` value indicates that the elements' natural ordering should be used.
   * @return the maximum element of the given collection, according to the specified comparator.
   * @throws ClassCastException if the collection contains elements that are not mutually comparable using the specified comparator.
   * @throws NoSuchElementException if the collection is empty.
   */
  public static T max(Collection<? extends T> coll, Comparator<? super T> comp);

  /**
   * Rotates the elements in the specified list by the specified distance.
   * @param list the list to be rotated.
   * @param distance the distance to rotate the list. There are no constraints on this value; it may be zero, negative, or greater than `list.size()`.
   * @throws UnsupportedOperationException if the specified list or its list-iterator does not support the `set` operation.
   */
  public static void rotate(List<?> list, int distance);

  /**
   * Replaces all occurrences of one specified value in a list with another.
   * @param list the list in which replacement is to occur.
   * @param oldVal the old value to be replaced.
   * @param newVal the new value with which `oldVal` is to be replaced.
   * @return `true` if `list` contained one or more elements `e` such that `(oldVal==null ? e==null : oldVal.equals(e))`.
   * @throws UnsupportedOperationException if the specified list or its list-iterator does not support the `set` operation.
   */
  public static boolean replaceAll(List<T> list, T oldVal, T newVal);

  /**
   * Returns the starting position of the first occurrence of the specified target list within the specified source list, or -1 if there is no such occurrence.
   * @param source the list in which to search for the first occurrence of `target`.
   * @param target the list to search for as a subList of `source`.
   * @return the starting position of the first occurrence of the specified target list within the specified source list, or -1 if there is no such occurrence.
   */
  public static int indexOfSubList(List<?> source, List<?> target);

  /**
   * Returns the starting position of the last occurrence of the specified target list within the specified source list, or -1 if there is no such occurrence.
   * @param source the list in which to search for the last occurrence of `target`.
   * @param target the list to search for as a subList of `source`.
   * @return the starting position of the last occurrence of the specified target list within the specified source list, or -1 if there is no such occurrence.
   */
  public static int lastIndexOfSubList(List<?> source, List<?> target);

  /**
   * Returns an unmodifiable view of the specified collection.
   * @param c the collection for which an unmodifiable view is to be returned.
   * @return an unmodifiable view of the specified collection.
   */
  public static Collection<T> unmodifiableCollection(Collection<? extends T> c);

  /**
   * Returns an unmodifiable view of the specified `SequencedCollection`.
   * @param c the collection for which an unmodifiable view is to be returned.
   * @return an unmodifiable view of the specified collection.
   */
  public static SequencedCollection<T> unmodifiableSequencedCollection(SequencedCollection<? extends T> c);

  /**
   * Returns an unmodifiable view of the specified set.
   * @param s the set for which an unmodifiable view is to be returned.
   * @return an unmodifiable view of the specified set.
   */
  public static Set<T> unmodifiableSet(Set<? extends T> s);

  /**
   * Returns an unmodifiable view of the specified `SequencedSet`.
   * @param s the set for which an unmodifiable view is to be returned.
   * @return an unmodifiable view of the specified sequenced set.
   */
  public static SequencedSet<T> unmodifiableSequencedSet(SequencedSet<? extends T> s);

  /**
   * Returns an unmodifiable view of the specified sorted set.
   * @param s the sorted set for which an unmodifiable view is to be returned.
   * @return an unmodifiable view of the specified sorted set.
   */
  public static SortedSet<T> unmodifiableSortedSet(SortedSet<T> s);

  /**
   * Returns an unmodifiable view of the specified navigable set.
   * @param s the navigable set for which an unmodifiable view is to be returned
   * @return an unmodifiable view of the specified navigable set
   */
  public static NavigableSet<T> unmodifiableNavigableSet(NavigableSet<T> s);

  /**
   * Returns an unmodifiable view of the specified list.
   * @param list the list for which an unmodifiable view is to be returned.
   * @return an unmodifiable view of the specified list.
   */
  public static List<T> unmodifiableList(List<? extends T> list);

  /**
   * Returns an unmodifiable view of the specified map.
   * @param m the map for which an unmodifiable view is to be returned.
   * @return an unmodifiable view of the specified map.
   */
  public static Map<K, V> unmodifiableMap(Map<? extends K, ? extends V> m);

  /**
   * Returns an unmodifiable view of the specified `SequencedMap`.
   * @param m the map for which an unmodifiable view is to be returned.
   * @return an unmodifiable view of the specified map.
   */
  public static SequencedMap<K, V> unmodifiableSequencedMap(SequencedMap<? extends K, ? extends V> m);

  /**
   * Returns an unmodifiable view of the specified sorted map.
   * @param m the sorted map for which an unmodifiable view is to be returned.
   * @return an unmodifiable view of the specified sorted map.
   */
  public static SortedMap<K, V> unmodifiableSortedMap(SortedMap<K, ? extends V> m);

  /**
   * Returns an unmodifiable view of the specified navigable map.
   * @param m the navigable map for which an unmodifiable view is to be returned
   * @return an unmodifiable view of the specified navigable map
   */
  public static NavigableMap<K, V> unmodifiableNavigableMap(NavigableMap<K, ? extends V> m);

  /**
   * Returns a synchronized (thread-safe) collection backed by the specified collection.
   * @param c the collection to be "wrapped" in a synchronized collection.
   * @return a synchronized view of the specified collection.
   */
  public static Collection<T> synchronizedCollection(Collection<T> c);

  /**
   * Returns a synchronized (thread-safe) set backed by the specified set.
   * @param s the set to be "wrapped" in a synchronized set.
   * @return a synchronized view of the specified set.
   */
  public static Set<T> synchronizedSet(Set<T> s);

  /**
   * Returns a synchronized (thread-safe) sorted set backed by the specified sorted set.
   * @param s the sorted set to be "wrapped" in a synchronized sorted set.
   * @return a synchronized view of the specified sorted set.
   */
  public static SortedSet<T> synchronizedSortedSet(SortedSet<T> s);

  /**
   * Returns a synchronized (thread-safe) navigable set backed by the specified navigable set.
   * @param s the navigable set to be "wrapped" in a synchronized navigable set
   * @return a synchronized view of the specified navigable set
   */
  public static NavigableSet<T> synchronizedNavigableSet(NavigableSet<T> s);

  /**
   * Returns a synchronized (thread-safe) list backed by the specified list.
   * @param list the list to be "wrapped" in a synchronized list.
   * @return a synchronized view of the specified list.
   */
  public static List<T> synchronizedList(List<T> list);

  /**
   * Returns a synchronized (thread-safe) map backed by the specified map.
   * @param m the map to be "wrapped" in a synchronized map.
   * @return a synchronized view of the specified map.
   */
  public static Map<K, V> synchronizedMap(Map<K, V> m);

  /**
   * Returns a synchronized (thread-safe) sorted map backed by the specified sorted map.
   * @param m the sorted map to be "wrapped" in a synchronized sorted map.
   * @return a synchronized view of the specified sorted map.
   */
  public static SortedMap<K, V> synchronizedSortedMap(SortedMap<K, V> m);

  /**
   * Returns a synchronized (thread-safe) navigable map backed by the specified navigable map.
   * @param m the navigable map to be "wrapped" in a synchronized navigable map
   * @return a synchronized view of the specified navigable map.
   */
  public static NavigableMap<K, V> synchronizedNavigableMap(NavigableMap<K, V> m);

  /**
   * Returns a dynamically typesafe view of the specified collection.
   * @param c the collection for which a dynamically typesafe view is to be returned
   * @param type the type of element that `c` is permitted to hold
   * @return a dynamically typesafe view of the specified collection
   */
  public static Collection<E> checkedCollection(Collection<E> c, Class<E> type);

  /**
   * Returns a dynamically typesafe view of the specified queue.
   * @param queue the queue for which a dynamically typesafe view is to be returned
   * @param type the type of element that `queue` is permitted to hold
   * @return a dynamically typesafe view of the specified queue
   */
  public static Queue<E> checkedQueue(Queue<E> queue, Class<E> type);

  /**
   * Returns a dynamically typesafe view of the specified set.
   * @param s the set for which a dynamically typesafe view is to be returned
   * @param type the type of element that `s` is permitted to hold
   * @return a dynamically typesafe view of the specified set
   */
  public static Set<E> checkedSet(Set<E> s, Class<E> type);

  /**
   * Returns a dynamically typesafe view of the specified sorted set.
   * @param s the sorted set for which a dynamically typesafe view is to be returned
   * @param type the type of element that `s` is permitted to hold
   * @return a dynamically typesafe view of the specified sorted set
   */
  public static SortedSet<E> checkedSortedSet(SortedSet<E> s, Class<E> type);

  /**
   * Returns a dynamically typesafe view of the specified navigable set.
   * @param s the navigable set for which a dynamically typesafe view is to be returned
   * @param type the type of element that `s` is permitted to hold
   * @return a dynamically typesafe view of the specified navigable set
   */
  public static NavigableSet<E> checkedNavigableSet(NavigableSet<E> s, Class<E> type);

  /**
   * Returns a dynamically typesafe view of the specified list.
   * @param list the list for which a dynamically typesafe view is to be returned
   * @param type the type of element that `list` is permitted to hold
   * @return a dynamically typesafe view of the specified list
   */
  public static List<E> checkedList(List<E> list, Class<E> type);

  /**
   * Returns a dynamically typesafe view of the specified map.
   * @param m the map for which a dynamically typesafe view is to be returned
   * @param keyType the type of key that `m` is permitted to hold
   * @param valueType the type of value that `m` is permitted to hold
   * @return a dynamically typesafe view of the specified map
   */
  public static Map<K, V> checkedMap(Map<K, V> m, Class<K> keyType, Class<V> valueType);

  /**
   * Returns a dynamically typesafe view of the specified sorted map.
   * @param m the map for which a dynamically typesafe view is to be returned
   * @param keyType the type of key that `m` is permitted to hold
   * @param valueType the type of value that `m` is permitted to hold
   * @return a dynamically typesafe view of the specified map
   */
  public static SortedMap<K, V> checkedSortedMap(SortedMap<K, V> m, Class<K> keyType, Class<V> valueType);

  /**
   * Returns a dynamically typesafe view of the specified navigable map.
   * @param m the map for which a dynamically typesafe view is to be returned
   * @param keyType the type of key that `m` is permitted to hold
   * @param valueType the type of value that `m` is permitted to hold
   * @return a dynamically typesafe view of the specified map
   */
  public static NavigableMap<K, V> checkedNavigableMap(NavigableMap<K, V> m, Class<K> keyType, Class<V> valueType);

  /**
   * Returns an iterator that has no elements.
   * @return an empty iterator
   */
  public static Iterator<T> emptyIterator();

  /**
   * Returns a list iterator that has no elements.
   * @return an empty list iterator
   */
  public static ListIterator<T> emptyListIterator();

  /**
   * Returns an enumeration that has no elements.
   * @return an empty enumeration
   */
  public static Enumeration<T> emptyEnumeration();

  /**
   * The empty set (immutable).
   */
  public static final Set EMPTY_SET;

  /**
   * Returns an empty set (immutable).
   * @return the empty set
   */
  public static Set<T> emptySet();

  /**
   * Returns an empty sorted set (immutable).
   * @return the empty sorted set
   */
  public static SortedSet<E> emptySortedSet();

  /**
   * Returns an empty navigable set (immutable).
   * @return the empty navigable set
   */
  public static NavigableSet<E> emptyNavigableSet();

  /**
   * The empty list (immutable).
   */
  public static final List EMPTY_LIST;

  /**
   * Returns an empty list (immutable).
   * @return an empty immutable list
   */
  public static List<T> emptyList();

  /**
   * The empty map (immutable).
   */
  public static final Map EMPTY_MAP;

  /**
   * Returns an empty map (immutable).
   * @return an empty map
   */
  public static Map<K, V> emptyMap();

  /**
   * Returns an empty sorted map (immutable).
   * @return an empty sorted map
   */
  public static SortedMap<K, V> emptySortedMap();

  /**
   * Returns an empty navigable map (immutable).
   * @return an empty navigable map
   */
  public static NavigableMap<K, V> emptyNavigableMap();

  /**
   * Returns an immutable set containing only the specified object.
   * @param o the sole object to be stored in the returned set.
   * @return an immutable set containing only the specified object.
   */
  public static Set<T> singleton(T o);

  /**
   * Returns an immutable list containing only the specified object.
   * @param o the sole object to be stored in the returned list.
   * @return an immutable list containing only the specified object.
   */
  public static List<T> singletonList(T o);

  /**
   * Returns an immutable map, mapping only the specified key to the specified value.
   * @param key the sole key to be stored in the returned map.
   * @param value the value to which the returned map maps `key`.
   * @return an immutable map containing only the specified key-value mapping.
   */
  public static Map<K, V> singletonMap(K key, V value);

  /**
   * Returns an immutable list consisting of `n` copies of the specified object.
   * @param n the number of elements in the returned list.
   * @param o the element to appear repeatedly in the returned list.
   * @return an immutable list consisting of `n` copies of the specified object.
   * @throws IllegalArgumentException if `n < 0`
   */
  public static List<T> nCopies(int n, T o);

  /**
   * Returns a comparator that imposes the reverse of the natural ordering on a collection of objects that implement the `Comparable` interface.
   * @return A comparator that imposes the reverse of the natural ordering on a collection of objects that implement the `Comparable` interface.
   */
  public static Comparator<T> reverseOrder();

  /**
   * Returns a comparator that imposes the reverse ordering of the specified comparator.
   * @param cmp a comparator who's ordering is to be reversed by the returned comparator or `null`
   * @return A comparator that imposes the reverse ordering of the specified comparator.
   */
  public static Comparator<T> reverseOrder(Comparator<T> cmp);

  /**
   * Returns an enumeration over the specified collection.
   * @param c the collection for which an enumeration is to be returned.
   * @return an enumeration over the specified collection.
   */
  public static Enumeration<T> enumeration(Collection<T> c);

  /**
   * Returns an array list containing the elements returned by the specified enumeration in the order they are returned by the enumeration.
   * @param e enumeration providing elements for the returned array list
   * @return an array list containing the elements returned by the specified enumeration.
   */
  public static ArrayList<T> list(Enumeration<T> e);

  /**
   * Returns the number of elements in the specified collection equal to the specified object.
   * @param c the collection in which to determine the frequency of `o`
   * @param o the object whose frequency is to be determined
   * @return the number of elements in `c` equal to `o`
   * @throws NullPointerException if `c` is null
   */
  public static int frequency(Collection<?> c, Object o);

  /**
   * Returns `true` if the two specified collections have no elements in common.
   * @param c1 a collection
   * @param c2 a collection
   * @return `true` if the two specified collections have no elements in common.
   * @throws NullPointerException if either collection is `null`.
   * @throws NullPointerException if one collection contains a `null` element and `null` is not an eligible element for the other collection. (optional)
   * @throws ClassCastException if one collection contains an element that is of a type which is ineligible for the other collection. (optional)
   */
  public static boolean disjoint(Collection<?> c1, Collection<?> c2);

  /**
   * Adds all of the specified elements to the specified collection.
   * @param c the collection into which `elements` are to be inserted
   * @param elements the elements to insert into `c`
   * @return `true` if the collection changed as a result of the call
   * @throws UnsupportedOperationException if `c` does not support the `add` operation
   * @throws NullPointerException if `elements` contains one or more null values and `c` does not permit null elements, or if `c` or `elements` are `null`
   * @throws IllegalArgumentException if some property of a value in `elements` prevents it from being added to `c`
   */
  public static boolean addAll(Collection<? super T> c, T... elements);

  /**
   * Returns a set backed by the specified map.
   * @param map the backing map
   * @return the set backed by the map
   * @throws IllegalArgumentException if `map` is not empty
   */
  public static Set<E> newSetFromMap(Map<E, Boolean> map);

  /**
   * Returns a sequenced set backed by the specified map.
   * @param map the backing map
   * @return the set backed by the map
   * @throws IllegalArgumentException if `map` is not empty
   */
  public static SequencedSet<E> newSequencedSetFromMap(SequencedMap<E, Boolean> map);

  /**
   * Returns a view of a `Deque` as a Last-in-first-out (Lifo) `Queue`.
   * @param deque the deque
   * @return the queue
   */
  public static Queue<T> asLifoQueue(Deque<T> deque);
}
