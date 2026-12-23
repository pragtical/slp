import java.util.stream.Collectors;

/**
 * Implementations of `Collector` that implement various useful reduction operations, such as accumulating elements into collections, summarizing elements according to various criteria, etc.
 */
public class Collectors {

  /**
   * Returns a `Collector` that accumulates the input elements into a new `Collection`, in encounter order.
   * @param collectionFactory a supplier providing a new empty `Collection` into which the results will be inserted
   * @return a `Collector` which collects all the input elements into a `Collection`, in encounter order
   */
  public static Collector<T, ?, C> toCollection(Supplier<C> collectionFactory);

  /**
   * Returns a `Collector` that accumulates the input elements into a new `List`.
   * @return a `Collector` which collects all the input elements into a `List`, in encounter order
   */
  public static Collector<T, ?, List<T>> toList();

  /**
   * Returns a `Collector` that accumulates the input elements into an unmodifiable List in encounter order.
   * @return a `Collector` that accumulates the input elements into an unmodifiable List in encounter order
   */
  public static Collector<T, ?, List<T>> toUnmodifiableList();

  /**
   * Returns a `Collector` that accumulates the input elements into a new `Set`.
   * @return a `Collector` which collects all the input elements into a `Set`
   */
  public static Collector<T, ?, Set<T>> toSet();

  /**
   * Returns a `Collector` that accumulates the input elements into an unmodifiable Set.
   * @return a `Collector` that accumulates the input elements into an unmodifiable Set
   */
  public static Collector<T, ?, Set<T>> toUnmodifiableSet();

  /**
   * Returns a `Collector` that concatenates the input elements into a `String`, in encounter order.
   * @return a `Collector` that concatenates the input elements into a `String`, in encounter order
   */
  public static Collector<CharSequence, ?, String> joining();

  /**
   * Returns a `Collector` that concatenates the input elements, separated by the specified delimiter, in encounter order.
   * @param delimiter the delimiter to be used between each element
   * @return A `Collector` which concatenates CharSequence elements, separated by the specified delimiter, in encounter order
   */
  public static Collector<CharSequence, ?, String> joining(CharSequence delimiter);

  /**
   * Returns a `Collector` that concatenates the input elements, separated by the specified delimiter, with the specified prefix and suffix, in encounter order.
   * @param delimiter the delimiter to be used between each element
   * @param prefix the sequence of characters to be used at the beginning of the joined result
   * @param suffix the sequence of characters to be used at the end of the joined result
   * @return A `Collector` which concatenates CharSequence elements, separated by the specified delimiter, in encounter order
   */
  public static Collector<CharSequence, ?, String> joining(CharSequence delimiter, CharSequence prefix, CharSequence suffix);

  /**
   * Adapts a `Collector` accepting elements of type `U` to one accepting elements of type `T` by applying a mapping function to each input element before accumulation.
   * @param mapper a function to be applied to the input elements
   * @param downstream a collector which will accept mapped values
   * @return a collector which applies the mapping function to the input elements and provides the mapped results to the downstream collector
   */
  public static Collector<T, ?, R> mapping(Function<? super T, ? extends U> mapper, Collector<? super U, A, R> downstream);

  /**
   * Adapts a `Collector` accepting elements of type `U` to one accepting elements of type `T` by applying a flat mapping function to each input element before accumulation.
   * @param mapper a function to be applied to the input elements, which returns a stream of results
   * @param downstream a collector which will receive the elements of the stream returned by mapper
   * @return a collector which applies the mapping function to the input elements and provides the flat mapped results to the downstream collector
   */
  public static Collector<T, ?, R> flatMapping(Function<? super T, ? extends Stream<? extends U>> mapper, Collector<? super U, A, R> downstream);

  /**
   * Adapts a `Collector` to one accepting elements of the same type `T` by applying the predicate to each input element and only accumulating if the predicate returns `true`.
   * @param predicate a predicate to be applied to the input elements
   * @param downstream a collector which will accept values that match the predicate
   * @return a collector which applies the predicate to the input elements and provides matching elements to the downstream collector
   */
  public static Collector<T, ?, R> filtering(Predicate<? super T> predicate, Collector<? super T, A, R> downstream);

  /**
   * Adapts a `Collector` to perform an additional finishing transformation.
   * @param downstream a collector
   * @param finisher a function to be applied to the final result of the downstream collector
   * @return a collector which performs the action of the downstream collector, followed by an additional finishing step
   */
  public static Collector<T, A, RR> collectingAndThen(Collector<T, A, R> downstream, Function<R, RR> finisher);

  /**
   * Returns a `Collector` accepting elements of type `T` that counts the number of input elements.
   * @return a `Collector` that counts the input elements
   */
  public static Collector<T, ?, Long> counting();

  /**
   * Returns a `Collector` that produces the minimal element according to a given `Comparator`, described as an `Optional<T>`.
   * @param comparator a `Comparator` for comparing elements
   * @return a `Collector` that produces the minimal value
   */
  public static Collector<T, ?, Optional<T>> minBy(Comparator<? super T> comparator);

  /**
   * Returns a `Collector` that produces the maximal element according to a given `Comparator`, described as an `Optional<T>`.
   * @param comparator a `Comparator` for comparing elements
   * @return a `Collector` that produces the maximal value
   */
  public static Collector<T, ?, Optional<T>> maxBy(Comparator<? super T> comparator);

  /**
   * Returns a `Collector` that produces the sum of an integer-valued function applied to the input elements.
   * @param mapper a function extracting the property to be summed
   * @return a `Collector` that produces the sum of a derived property
   */
  public static Collector<T, ?, Integer> summingInt(ToIntFunction<? super T> mapper);

  /**
   * Returns a `Collector` that produces the sum of a long-valued function applied to the input elements.
   * @param mapper a function extracting the property to be summed
   * @return a `Collector` that produces the sum of a derived property
   */
  public static Collector<T, ?, Long> summingLong(ToLongFunction<? super T> mapper);

  /**
   * Returns a `Collector` that produces the sum of a double-valued function applied to the input elements.
   * @param mapper a function extracting the property to be summed
   * @return a `Collector` that produces the sum of a derived property
   */
  public static Collector<T, ?, Double> summingDouble(ToDoubleFunction<? super T> mapper);

  /**
   * Returns a `Collector` that produces the arithmetic mean of an integer-valued function applied to the input elements.
   * @param mapper a function extracting the property to be averaged
   * @return a `Collector` that produces the arithmetic mean of a derived property
   */
  public static Collector<T, ?, Double> averagingInt(ToIntFunction<? super T> mapper);

  /**
   * Returns a `Collector` that produces the arithmetic mean of a long-valued function applied to the input elements.
   * @param mapper a function extracting the property to be averaged
   * @return a `Collector` that produces the arithmetic mean of a derived property
   */
  public static Collector<T, ?, Double> averagingLong(ToLongFunction<? super T> mapper);

  /**
   * Returns a `Collector` that produces the arithmetic mean of a double-valued function applied to the input elements.
   * @param mapper a function extracting the property to be averaged
   * @return a `Collector` that produces the arithmetic mean of a derived property
   */
  public static Collector<T, ?, Double> averagingDouble(ToDoubleFunction<? super T> mapper);

  /**
   * Returns a `Collector` which performs a reduction of its input elements under a specified `BinaryOperator` using the provided identity.
   * @param identity the identity value for the reduction (also, the value that is returned when there are no input elements)
   * @param op a `BinaryOperator<T>` used to reduce the input elements
   * @return a `Collector` which implements the reduction operation
   */
  public static Collector<T, ?, T> reducing(T identity, BinaryOperator<T> op);

  /**
   * Returns a `Collector` which performs a reduction of its input elements under a specified `BinaryOperator`.
   * @param op a `BinaryOperator<T>` used to reduce the input elements
   * @return a `Collector` which implements the reduction operation
   */
  public static Collector<T, ?, Optional<T>> reducing(BinaryOperator<T> op);

  /**
   * Returns a `Collector` which performs a reduction of its input elements under a specified mapping function and `BinaryOperator`.
   * @param identity the identity value for the reduction (also, the value that is returned when there are no input elements)
   * @param mapper a mapping function to apply to each input value
   * @param op a `BinaryOperator<U>` used to reduce the mapped values
   * @return a `Collector` implementing the map-reduce operation
   */
  public static Collector<T, ?, U> reducing(U identity, Function<? super T, ? extends U> mapper, BinaryOperator<U> op);

  /**
   * Returns a `Collector` implementing a "group by" operation on input elements of type `T`, grouping elements according to a classification function, and returning the results in a `Map`.
   * @param classifier the classifier function mapping input elements to keys
   * @return a `Collector` implementing the group-by operation
   */
  public static Collector<T, ?, Map<K, List<T>>> groupingBy(Function<? super T, ? extends K> classifier);

  /**
   * Returns a `Collector` implementing a cascaded "group by" operation on input elements of type `T`, grouping elements according to a classification function, and then performing a reduction operation on the values associated with a given key using the specified downstream `Collector`.
   * @param classifier a classifier function mapping input elements to keys
   * @param downstream a `Collector` implementing the downstream reduction
   * @return a `Collector` implementing the cascaded group-by operation
   */
  public static Collector<T, ?, Map<K, D>> groupingBy(Function<? super T, ? extends K> classifier, Collector<? super T, A, D> downstream);

  /**
   * Returns a `Collector` implementing a cascaded "group by" operation on input elements of type `T`, grouping elements according to a classification function, and then performing a reduction operation on the values associated with a given key using the specified downstream `Collector`.
   * @param classifier a classifier function mapping input elements to keys
   * @param mapFactory a supplier providing a new empty `Map` into which the results will be inserted
   * @param downstream a `Collector` implementing the downstream reduction
   * @return a `Collector` implementing the cascaded group-by operation
   */
  public static Collector<T, ?, M> groupingBy(Function<? super T, ? extends K> classifier, Supplier<M> mapFactory, Collector<? super T, A, D> downstream);

  /**
   * Returns a concurrent `Collector` implementing a "group by" operation on input elements of type `T`, grouping elements according to a classification function.
   * @param classifier a classifier function mapping input elements to keys
   * @return a concurrent, unordered `Collector` implementing the group-by operation
   */
  public static Collector<T, ?, ConcurrentMap<K, List<T>>> groupingByConcurrent(Function<? super T, ? extends K> classifier);

  /**
   * Returns a concurrent `Collector` implementing a cascaded "group by" operation on input elements of type `T`, grouping elements according to a classification function, and then performing a reduction operation on the values associated with a given key using the specified downstream `Collector`.
   * @param classifier a classifier function mapping input elements to keys
   * @param downstream a `Collector` implementing the downstream reduction
   * @return a concurrent, unordered `Collector` implementing the cascaded group-by operation
   */
  public static Collector<T, ?, ConcurrentMap<K, D>> groupingByConcurrent(Function<? super T, ? extends K> classifier, Collector<? super T, A, D> downstream);

  /**
   * Returns a concurrent `Collector` implementing a cascaded "group by" operation on input elements of type `T`, grouping elements according to a classification function, and then performing a reduction operation on the values associated with a given key using the specified downstream `Collector`.
   * @param classifier a classifier function mapping input elements to keys
   * @param mapFactory a supplier providing a new empty `ConcurrentMap` into which the results will be inserted
   * @param downstream a `Collector` implementing the downstream reduction
   * @return a concurrent, unordered `Collector` implementing the cascaded group-by operation
   */
  public static Collector<T, ?, M> groupingByConcurrent(Function<? super T, ? extends K> classifier, Supplier<M> mapFactory, Collector<? super T, A, D> downstream);

  /**
   * Returns a `Collector` which partitions the input elements according to a `Predicate`, and organizes them into a `Map<Boolean, List<T>>`.
   * @param predicate a predicate used for classifying input elements
   * @return a `Collector` implementing the partitioning operation
   */
  public static Collector<T, ?, Map<Boolean, List<T>>> partitioningBy(Predicate<? super T> predicate);

  /**
   * Returns a `Collector` which partitions the input elements according to a `Predicate`, reduces the values in each partition according to another `Collector`, and organizes them into a `Map<Boolean, D>` whose values are the result of the downstream reduction.
   * @param predicate a predicate used for classifying input elements
   * @param downstream a `Collector` implementing the downstream reduction
   * @return a `Collector` implementing the cascaded partitioning operation
   */
  public static Collector<T, ?, Map<Boolean, D>> partitioningBy(Predicate<? super T> predicate, Collector<? super T, A, D> downstream);

  /**
   * Returns a `Collector` that accumulates elements into a `Map` whose keys and values are the result of applying the provided mapping functions to the input elements.
   * @param keyMapper a mapping function to produce keys
   * @param valueMapper a mapping function to produce values
   * @return a `Collector` which collects elements into a `Map` whose keys and values are the result of applying mapping functions to the input elements
   */
  public static Collector<T, ?, Map<K, U>> toMap(Function<? super T, ? extends K> keyMapper, Function<? super T, ? extends U> valueMapper);

  /**
   * Returns a `Collector` that accumulates the input elements into an unmodifiable Map, whose keys and values are the result of applying the provided mapping functions to the input elements.
   * @param keyMapper a mapping function to produce keys, must be non-null
   * @param valueMapper a mapping function to produce values, must be non-null
   * @return a `Collector` that accumulates the input elements into an unmodifiable Map, whose keys and values are the result of applying the provided mapping functions to the input elements
   * @throws NullPointerException if either keyMapper or valueMapper is null
   */
  public static Collector<T, ?, Map<K, U>> toUnmodifiableMap(Function<? super T, ? extends K> keyMapper, Function<? super T, ? extends U> valueMapper);

  /**
   * Returns a `Collector` that accumulates elements into a `Map` whose keys and values are the result of applying the provided mapping functions to the input elements.
   * @param keyMapper a mapping function to produce keys
   * @param valueMapper a mapping function to produce values
   * @param mergeFunction a merge function, used to resolve collisions between values associated with the same key, as supplied to `Map#merge(Object, Object, BiFunction)`
   */
  public static Collector<T, ?, Map<K, U>> toMap(Function<? super T, ? extends K> keyMapper, Function<? super T, ? extends U> valueMapper, BinaryOperator<U> mergeFunction);

  /**
   * Returns a `Collector` that accumulates the input elements into an unmodifiable Map, whose keys and values are the result of applying the provided mapping functions to the input elements.
   * @param keyMapper a mapping function to produce keys, must be non-null
   * @param valueMapper a mapping function to produce values, must be non-null
   * @param mergeFunction a merge function, used to resolve collisions between values associated with the same key, as supplied to `Map#merge(Object, Object, BiFunction)`, must be non-null
   * @return a `Collector` that accumulates the input elements into an unmodifiable Map, whose keys and values are the result of applying the provided mapping functions to the input elements
   * @throws NullPointerException if the keyMapper, valueMapper, or mergeFunction is null
   */
  public static Collector<T, ?, Map<K, U>> toUnmodifiableMap(Function<? super T, ? extends K> keyMapper, Function<? super T, ? extends U> valueMapper, BinaryOperator<U> mergeFunction);

  /**
   * Returns a `Collector` that accumulates elements into a `Map` whose keys and values are the result of applying the provided mapping functions to the input elements.
   * @param keyMapper a mapping function to produce keys
   * @param valueMapper a mapping function to produce values
   * @param mergeFunction a merge function, used to resolve collisions between values associated with the same key, as supplied to `Map#merge(Object, Object, BiFunction)`
   * @param mapFactory a supplier providing a new empty `Map` into which the results will be inserted
   */
  public static Collector<T, ?, M> toMap(Function<? super T, ? extends K> keyMapper, Function<? super T, ? extends U> valueMapper, BinaryOperator<U> mergeFunction, Supplier<M> mapFactory);

  /**
   * Returns a concurrent `Collector` that accumulates elements into a `ConcurrentMap` whose keys and values are the result of applying the provided mapping functions to the input elements.
   * @param keyMapper the mapping function to produce keys
   * @param valueMapper the mapping function to produce values
   */
  public static Collector<T, ?, ConcurrentMap<K, U>> toConcurrentMap(Function<? super T, ? extends K> keyMapper, Function<? super T, ? extends U> valueMapper);

  /**
   * Returns a concurrent `Collector` that accumulates elements into a `ConcurrentMap` whose keys and values are the result of applying the provided mapping functions to the input elements.
   * @param keyMapper a mapping function to produce keys
   * @param valueMapper a mapping function to produce values
   * @param mergeFunction a merge function, used to resolve collisions between values associated with the same key, as supplied to `Map#merge(Object, Object, BiFunction)`
   */
  public static Collector<T, ?, ConcurrentMap<K, U>> toConcurrentMap(Function<? super T, ? extends K> keyMapper, Function<? super T, ? extends U> valueMapper, BinaryOperator<U> mergeFunction);

  /**
   * Returns a concurrent `Collector` that accumulates elements into a `ConcurrentMap` whose keys and values are the result of applying the provided mapping functions to the input elements.
   * @param keyMapper a mapping function to produce keys
   * @param valueMapper a mapping function to produce values
   * @param mergeFunction a merge function, used to resolve collisions between values associated with the same key, as supplied to `Map#merge(Object, Object, BiFunction)`
   * @param mapFactory a supplier providing a new empty `ConcurrentMap` into which the results will be inserted
   */
  public static Collector<T, ?, M> toConcurrentMap(Function<? super T, ? extends K> keyMapper, Function<? super T, ? extends U> valueMapper, BinaryOperator<U> mergeFunction, Supplier<M> mapFactory);

  /**
   * Returns a `Collector` which applies an `int`-producing mapping function to each input element, and returns summary statistics for the resulting values.
   * @param mapper a mapping function to apply to each element
   * @return a `Collector` implementing the summary-statistics reduction
   */
  public static Collector<T, ?, IntSummaryStatistics> summarizingInt(ToIntFunction<? super T> mapper);

  /**
   * Returns a `Collector` which applies an `long`-producing mapping function to each input element, and returns summary statistics for the resulting values.
   * @param mapper the mapping function to apply to each element
   * @return a `Collector` implementing the summary-statistics reduction
   */
  public static Collector<T, ?, LongSummaryStatistics> summarizingLong(ToLongFunction<? super T> mapper);

  /**
   * Returns a `Collector` which applies an `double`-producing mapping function to each input element, and returns summary statistics for the resulting values.
   * @param mapper a mapping function to apply to each element
   * @return a `Collector` implementing the summary-statistics reduction
   */
  public static Collector<T, ?, DoubleSummaryStatistics> summarizingDouble(ToDoubleFunction<? super T> mapper);

  /**
   * Returns a `Collector` that is a composite of two downstream collectors.
   * @param downstream1 the first downstream collector
   * @param downstream2 the second downstream collector
   * @param merger the function which merges two results into the single one
   * @return a `Collector` which aggregates the results of two supplied collectors.
   */
  public static Collector<T, ?, R> teeing(Collector<? super T, ?, R1> downstream1, Collector<? super T, ?, R2> downstream2, BiFunction<? super R1, ? super R2, R> merger);
}
