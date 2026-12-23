import groovy.util.GroovyCollections;

/** Use `groovy.util.GroovyCollections` to access these members. */
class GroovyCollections {

  /** Finds all combinations of items from the given collections. So, combinations([[true, false], [true, false]]) is [[true, true], [false, true], [true, false], [false, false]] and combinations([['a', 'b'],[1, 2, 3]]) is [['a', 1], ['b', 1], ['a', 2], ['b', 2], ['a', 3], ['b', 3]]. If a non-collection item is given, it is treated as a singleton collection, i.e. combinations([[1, 2], 'x']) is [[1, 'x'], [2, 'x']]. If an empty collection is found within the given collections, the result will be an empty list. */
  static List<List> combinations(Iterable<?> collections);

  /** Finds all combinations of items from the given collections. */
  static List<List> combinations(Object[] collections);

  /** Call `GroovyCollections.inits(Iterable<T> collections)`. */
  <T> public static List<List<T>> inits(Iterable<T> collections);

  /** Selects the maximum value found in an Iterable. */
  <T> public static T max(Iterable<T> items);

  /** Selects the maximum value found in an array of items, so max([2, 4, 6] as Object[]) == 6. */
  <T> public static T max(T[] items);

  /** Selects the minimum value found in an Iterable of items. */
  <T> public static T min(Iterable<T> items);

  /** Selects the minimum value found in an array of items, so min([2, 4, 6] as Object[]) == 2. */
  <T> public static T min(T[] items);

  /** Finds all non-empty subsequences of a list. E.g. subsequences([1, 2, 3]) would be: [[1, 2, 3], [1, 3], [2, 3], [1, 2], [1], [2], [3]] */
  <T> public static Set<List<T>> subsequences(List<T> items);

  /** Sums all the given items. */
  static Object sum(Iterable<?> items);

  /** Sums all the items from an array of items. */
  static Object sum(Object[] items);

  /** Call `GroovyCollections.tails(Iterable<T> collections)`. */
  <T> public static List<List<T>> tails(Iterable<T> collections);

  /** Transposes an array of lists. */
  static List transpose(Object[] lists);

  /** Transposes the given lists. So, transpose([['a', 'b'], [1, 2]]) is [['a', 1], ['b', 2]] and transpose([['a', 'b', 'c']]) is [['a'], ['b'], ['c']]. */
  static List transpose(List lists);

  /** Returns an ordered set of all the unique items found in the provided argument iterables using the provided comparator to compare items. */
  <T> public static List<T> union(Comparator<T> comparator, Iterable<T> iterables);

  /** Returns an ordered set of all the unique items found in the provided argument iterables using the provided closure to compare items. */
  <T> public static List<T> union(@ClosureParams(value= FromString.class, options={"T","T,T"})Closure condition, Iterable<T> iterables);

  /** Returns an ordered set of all the unique items found in the provided argument iterables. */
  <T> public static List<T> union(Iterable<T> iterables);

  /** Returns an ordered set of all the unique items found in the provided argument iterables. */
  <T> public static List<T> union(List<Iterable<T>> iterables);

  /** Returns an ordered set of all the unique items found in the provided argument iterables using the provided comparator to compare items. */
  <T> public static List<T> union(List<Iterable<T>> iterables, Comparator<T> comparator);

  /** Returns an ordered set of all the unique items found in the provided argument iterables using the provided closure to compare items. */
  <T> public static List<T> union(List<Iterable<T>> iterables, @ClosureParams(value= FromString.class, options={"T","T,T"})Closure condition);

}
