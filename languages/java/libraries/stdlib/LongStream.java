import java.util.stream.LongStream;

/**
 * A sequence of primitive long-valued elements supporting sequential and parallel aggregate operations.
 */
public interface LongStream extends BaseStream {

  /**
   * Returns a stream consisting of the elements of this stream that match the given predicate.
   * @param predicate a non-interfering, stateless predicate to apply to each element to determine if it should be included
   * @return the new stream
   */
  public LongStream filter(LongPredicate predicate);

  /**
   * Returns a stream consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public LongStream map(LongUnaryOperator mapper);

  /**
   * Returns an object-valued `Stream` consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public Stream<U> mapToObj(LongFunction<? extends U> mapper);

  /**
   * Returns an `IntStream` consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public IntStream mapToInt(LongToIntFunction mapper);

  /**
   * Returns a `DoubleStream` consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public DoubleStream mapToDouble(LongToDoubleFunction mapper);

  /**
   * Returns a stream consisting of the results of replacing each element of this stream with the contents of a mapped stream produced by applying the provided mapping function to each element.
   * @param mapper a non-interfering, stateless function to apply to each element which produces a `LongStream` of new values
   * @return the new stream
   */
  public LongStream flatMap(LongFunction<? extends LongStream> mapper);

  /**
   * Returns a stream consisting of the results of replacing each element of this stream with multiple elements, specifically zero or more elements.
   * @param mapper a non-interfering, stateless function that generates replacement elements
   * @return the new stream
   */
  public LongStream mapMulti(LongMapMultiConsumer mapper);

  /**
   * Returns a stream consisting of the distinct elements of this stream.
   * @return the new stream
   */
  public LongStream distinct();

  /**
   * Returns a stream consisting of the elements of this stream in sorted order.
   * @return the new stream
   */
  public LongStream sorted();

  /**
   * Returns a stream consisting of the elements of this stream, additionally performing the provided action on each element as elements are consumed from the resulting stream.
   * @param action a non-interfering action to perform on the elements as they are consumed from the stream
   * @return the new stream
   */
  public LongStream peek(LongConsumer action);

  /**
   * Returns a stream consisting of the elements of this stream, truncated to be no longer than `maxSize` in length.
   * @param maxSize the number of elements the stream should be limited to
   * @return the new stream
   * @throws IllegalArgumentException if `maxSize` is negative
   */
  public LongStream limit(long maxSize);

  /**
   * Returns a stream consisting of the remaining elements of this stream after discarding the first `n` elements of the stream.
   * @param n the number of leading elements to skip
   * @return the new stream
   * @throws IllegalArgumentException if `n` is negative
   */
  public LongStream skip(long n);

  /**
   * Returns, if this stream is ordered, a stream consisting of the longest prefix of elements taken from this stream that match the given predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements to determine the longest prefix of elements.
   * @return the new stream
   */
  public LongStream takeWhile(LongPredicate predicate);

  /**
   * Returns, if this stream is ordered, a stream consisting of the remaining elements of this stream after dropping the longest prefix of elements that match the given predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements to determine the longest prefix of elements.
   * @return the new stream
   */
  public LongStream dropWhile(LongPredicate predicate);

  /**
   * Performs an action for each element of this stream.
   * @param action a non-interfering action to perform on the elements
   */
  public void forEach(LongConsumer action);

  /**
   * Performs an action for each element of this stream, guaranteeing that each element is processed in encounter order for streams that have a defined encounter order.
   * @param action a non-interfering action to perform on the elements
   */
  public void forEachOrdered(LongConsumer action);

  /**
   * Returns an array containing the elements of this stream.
   * @return an array containing the elements of this stream
   */
  public long[] toArray();

  /**
   * Performs a reduction on the elements of this stream, using the provided identity value and an associative accumulation function, and returns the reduced value.
   * @param identity the identity value for the accumulating function
   * @param op an associative, non-interfering, stateless function for combining two values
   * @return the result of the reduction
   */
  public long reduce(long identity, LongBinaryOperator op);

  /**
   * Performs a reduction on the elements of this stream, using an associative accumulation function, and returns an `OptionalLong` describing the reduced value, if any.
   * @param op an associative, non-interfering, stateless function for combining two values
   * @return the result of the reduction
   */
  public OptionalLong reduce(LongBinaryOperator op);

  /**
   * Performs a mutable reduction operation on the elements of this stream.
   * @param supplier a function that creates a new mutable result container. For a parallel execution, this function may be called multiple times and must return a fresh value each time.
   * @param accumulator an associative, non-interfering, stateless function that must fold an element into a result container.
   * @return the result of the reduction
   */
  public R collect(Supplier<R> supplier, ObjLongConsumer<R> accumulator, BiConsumer<R, R> combiner);

  /**
   * Returns the sum of elements in this stream.
   * @return the sum of elements in this stream
   */
  public long sum();

  /**
   * Returns an `OptionalLong` describing the minimum element of this stream, or an empty optional if this stream is empty.
   * @return an `OptionalLong` containing the minimum element of this stream, or an empty `OptionalLong` if the stream is empty
   */
  public OptionalLong min();

  /**
   * Returns an `OptionalLong` describing the maximum element of this stream, or an empty optional if this stream is empty.
   * @return an `OptionalLong` containing the maximum element of this stream, or an empty `OptionalLong` if the stream is empty
   */
  public OptionalLong max();

  /**
   * Returns the count of elements in this stream.
   * @return the count of elements in this stream
   */
  public long count();

  /**
   * Returns an `OptionalDouble` describing the arithmetic mean of elements of this stream, or an empty optional if this stream is empty.
   * @return an `OptionalDouble` containing the average element of this stream, or an empty optional if the stream is empty
   */
  public OptionalDouble average();

  /**
   * Returns a `LongSummaryStatistics` describing various summary data about the elements of this stream.
   * @return a `LongSummaryStatistics` describing various summary data about the elements of this stream
   */
  public LongSummaryStatistics summaryStatistics();

  /**
   * Returns whether any elements of this stream match the provided predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements of this stream
   * @return `true` if any elements of the stream match the provided predicate, otherwise `false`
   */
  public boolean anyMatch(LongPredicate predicate);

  /**
   * Returns whether all elements of this stream match the provided predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements of this stream
   * @return `true` if either all elements of the stream match the provided predicate or the stream is empty, otherwise `false`
   */
  public boolean allMatch(LongPredicate predicate);

  /**
   * Returns whether no elements of this stream match the provided predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements of this stream
   * @return `true` if either no elements of the stream match the provided predicate or the stream is empty, otherwise `false`
   */
  public boolean noneMatch(LongPredicate predicate);

  /**
   * Returns an `OptionalLong` describing the first element of this stream, or an empty `OptionalLong` if the stream is empty.
   * @return an `OptionalLong` describing the first element of this stream, or an empty `OptionalLong` if the stream is empty
   */
  public OptionalLong findFirst();

  /**
   * Returns an `OptionalLong` describing some element of the stream, or an empty `OptionalLong` if the stream is empty.
   * @return an `OptionalLong` describing some element of this stream, or an empty `OptionalLong` if the stream is empty
   */
  public OptionalLong findAny();

  /**
   * Returns a `DoubleStream` consisting of the elements of this stream, converted to `double`.
   * @return a `DoubleStream` consisting of the elements of this stream, converted to `double`
   */
  public DoubleStream asDoubleStream();

  /**
   * Returns a `Stream` consisting of the elements of this stream, each boxed to a `Long`.
   * @return a `Stream` consistent of the elements of this stream, each boxed to `Long`
   */
  public Stream<Long> boxed();

  /**
   * Returns an equivalent stream that is sequential.
   * @return a sequential stream
   */
  public LongStream sequential();

  /**
   * Returns an equivalent stream that is parallel.
   * @return a parallel stream
   */
  public LongStream parallel();

  /**
   * Returns an iterator for the elements of this stream.
   * @return the element iterator for this stream
   */
  public PrimitiveIterator.OfLong iterator();

  /**
   * Returns a spliterator for the elements of this stream.
   * @return the element spliterator for this stream
   */
  public Spliterator.OfLong spliterator();

  /**
   * Returns a builder for a `LongStream`.
   * @return a stream builder
   */
  public static Builder builder();

  /**
   * Returns an empty sequential `LongStream`.
   * @return an empty sequential stream
   */
  public static LongStream empty();

  /**
   * Returns a sequential `LongStream` containing a single element.
   * @param t the single element
   * @return a singleton sequential stream
   */
  public static LongStream of(long t);

  /**
   * Returns a sequential ordered stream whose elements are the specified values.
   * @param values the elements of the new stream
   * @return the new stream
   */
  public static LongStream of(long... values);

  /**
   * Returns an infinite sequential ordered `LongStream` produced by iterative application of a function `f` to an initial element `seed`, producing a `Stream` consisting of `seed`, `f(seed)`, `f(f(seed))`, etc.
   * @param seed the initial element
   * @param f a function to be applied to the previous element to produce a new element
   * @return a new sequential `LongStream`
   */
  public static LongStream iterate(long seed, LongUnaryOperator f);

  /**
   * Returns a sequential ordered `LongStream` produced by iterative application of the given `next` function to an initial element, conditioned on satisfying the given `hasNext` predicate.
   * @param seed the initial element
   * @param hasNext a predicate to apply to elements to determine when the stream must terminate.
   * @param next a function to be applied to the previous element to produce a new element
   * @return a new sequential `LongStream`
   */
  public static LongStream iterate(long seed, LongPredicate hasNext, LongUnaryOperator next);

  /**
   * Returns an infinite sequential unordered stream where each element is generated by the provided `LongSupplier`.
   * @param s the `LongSupplier` for generated elements
   * @return a new infinite sequential unordered `LongStream`
   */
  public static LongStream generate(LongSupplier s);

  /**
   * Returns a sequential ordered `LongStream` from `startInclusive` (inclusive) to `endExclusive` (exclusive) by an incremental step of `1`.
   * @param startInclusive the (inclusive) initial value
   * @param endExclusive the exclusive upper bound
   * @return a sequential `LongStream` for the range of `long` elements
   */
  public static LongStream range(long startInclusive, long endExclusive);

  /**
   * Returns a sequential ordered `LongStream` from `startInclusive` (inclusive) to `endInclusive` (inclusive) by an incremental step of `1`.
   * @param startInclusive the (inclusive) initial value
   * @param endInclusive the inclusive upper bound
   * @return a sequential `LongStream` for the range of `long` elements
   */
  public static LongStream rangeClosed(long startInclusive, long endInclusive);

  /**
   * Creates a lazily concatenated stream whose elements are all the elements of the first stream followed by all the elements of the second stream.
   * @param a the first stream
   * @param b the second stream
   * @return the concatenation of the two input streams
   */
  public static LongStream concat(LongStream a, LongStream b);
}
