import groovy.util.Iterables;

/** Use `groovy.util.Iterables` to access these members. */
class Iterables {

  /** An iterator returning a map for each combination of elements the iterables sources. */
  <K, T> public static Iterator<Map<K, T>> combine(Map<K, ? extends Iterable<T>> map);

}
