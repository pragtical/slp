import groovy.util.Iterators;

/** Use `groovy.util.Iterators` to access these members. */
class Iterators {

  /** An iterator returning a map for each combination of elements the iterator sources. If one of the iterators is infinite, the produced elements will be infinite and will need to be appropriately handled. By necessity, elements from the iterators are cached, so you should use Iterables.combine if you have existing iterables as this will be more efficient. */
  <K, T> public static Iterator<Map<K, T>> combine(Map<K, ? extends Iterator<T>> map);

  /** An iterator returning a map for each combination of elements the iterator sources. If one of the iterators is infinite, the produced elements will be infinite and will need to be appropriately handled. By necessity, elements from the iterators are cached, so you should use Iterables.combine if you have existing iterables as this will be more efficient. */
  <K, T> public static Iterator<Map<K, T>> combine(Map<K, ? extends Iterator<T>> map, boolean fairOrdering);

  /** An iterator providing infinite elements using a Supplier. Since the iterator produces infinite elements, you should have some means to stop requesting elements external to this iterator. */
  <T> public static Iterator<T> generate(Supplier<? extends T> next);

  /** An iterator providing infinite elements using a seed and a UnaryOperator to produce the next element from the previous one. Since the iterator produces infinite elements, you should have some means to stop requesting elements external to this iterator. */
  <T> public static Iterator<T> iterate(T seed, UnaryOperator<T> advance);

}
