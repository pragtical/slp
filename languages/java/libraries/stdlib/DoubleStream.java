import java.util.stream.DoubleStream;

/**
 * A sequence of primitive double-valued elements supporting sequential and parallel aggregate operations.
 */
public interface DoubleStream extends BaseStream {

  /**
   * Returns a stream consisting of the elements of this stream that match the given predicate.
   * @param predicate a non-interfering, stateless predicate to apply to each element to determine if it should be included
   * @return the new stream
   */
  public DoubleStream filter(DoublePredicate predicate);

  /**
   * Returns a stream consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public DoubleStream map(DoubleUnaryOperator mapper);

  /**
   * Returns an object-valued `Stream` consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public Stream<U> mapToObj(DoubleFunction<? extends U> mapper);

  /**
   * Returns an `IntStream` consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public IntStream mapToInt(DoubleToIntFunction mapper);

  /**
   * Returns a `LongStream` consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public LongStream mapToLong(DoubleToLongFunction mapper);

  /**
   * Returns a stream consisting of the results of replacing each element of this stream with the contents of a mapped stream produced by applying the provided mapping function to each element.
   * @param mapper a non-interfering, stateless function to apply to each element which produces a `DoubleStream` of new values
   * @return the new stream
   */
  public DoubleStream flatMap(DoubleFunction<? extends DoubleStream> mapper);

  /**
   * Returns a stream consisting of the results of replacing each element of this stream with multiple elements, specifically zero or more elements.
   * @param mapper a non-interfering, stateless function that generates replacement elements
   * @return the new stream
   */
  public DoubleStream mapMulti(DoubleMapMultiConsumer mapper);

  /**
   * Returns a stream consisting of the distinct elements of this stream.
   * @return the result stream
   */
  public DoubleStream distinct();

  /**
   * Returns a stream consisting of the elements of this stream in sorted order.
   * @return the result stream
   */
  public DoubleStream sorted();

  /**
   * Returns a stream consisting of the elements of this stream, additionally performing the provided action on each element as elements are consumed from the resulting stream.
   * @param action a non-interfering action to perform on the elements as they are consumed from the stream
   * @return the new stream
   */
  public DoubleStream peek(DoubleConsumer action);

  /**
   * Returns a stream consisting of the elements of this stream, truncated to be no longer than `maxSize` in length.
   * @param maxSize the number of elements the stream should be limited to
   * @return the new stream
   * @throws IllegalArgumentException if `maxSize` is negative
   */
  public DoubleStream limit(long maxSize);

  /**
   * Returns a stream consisting of the remaining elements of this stream after discarding the first `n` elements of the stream.
   * @param n the number of leading elements to skip
   * @return the new stream
   * @throws IllegalArgumentException if `n` is negative
   */
  public DoubleStream skip(long n);

  /**
   * Returns, if this stream is ordered, a stream consisting of the longest prefix of elements taken from this stream that match the given predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements to determine the longest prefix of elements.
   * @return the new stream
   */
  public DoubleStream takeWhile(DoublePredicate predicate);

  /**
   * Returns, if this stream is ordered, a stream consisting of the remaining elements of this stream after dropping the longest prefix of elements that match the given predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements to determine the longest prefix of elements.
   * @return the new stream
   */
  public DoubleStream dropWhile(DoublePredicate predicate);

  /**
   * Performs an action for each element of this stream.
   * @param action a non-interfering action to perform on the elements
   */
  public void forEach(DoubleConsumer action);

  /**
   * Performs an action for each element of this stream, guaranteeing that each element is processed in encounter order for streams that have a defined encounter order.
   * @param action a non-interfering action to perform on the elements
   */
  public void forEachOrdered(DoubleConsumer action);

  /**
   * Returns an array containing the elements of this stream.
   * @return an array containing the elements of this stream
   */
  public double[] toArray();

  /**
   * Performs a reduction on the elements of this stream, using the provided identity value and an associative accumulation function, and returns the reduced value.
   * @param identity the identity value for the accumulating function
   * @param op an associative, non-interfering, stateless function for combining two values
   * @return the result of the reduction
   */
  public double reduce(double identity, DoubleBinaryOperator op);

  /**
   * Performs a reduction on the elements of this stream, using an associative accumulation function, and returns an `OptionalDouble` describing the reduced value, if any.
   * @param op an associative, non-interfering, stateless function for combining two values
   * @return the result of the reduction
   */
  public OptionalDouble reduce(DoubleBinaryOperator op);

  /**
   * Performs a mutable reduction operation on the elements of this stream.
   * @param supplier a function that creates a new mutable result container. For a parallel execution, this function may be called multiple times and must return a fresh value each time.
   * @param accumulator an associative, non-interfering, stateless function that must fold an element into a result container.
   * @return the result of the reduction
   */
  public R collect(Supplier<R> supplier, ObjDoubleConsumer<R> accumulator, BiConsumer<R, R> combiner);

  /**
   * Returns the sum of elements in this stream.
   * @return the sum of elements in this stream
   */
  public double sum();

  /**
   * Returns an `OptionalDouble` describing the minimum element of this stream, or an empty OptionalDouble if this stream is empty.
   * @return an `OptionalDouble` containing the minimum element of this stream, or an empty optional if the stream is empty
   */
  public OptionalDouble min();

  /**
   * Returns an `OptionalDouble` describing the maximum element of this stream, or an empty OptionalDouble if this stream is empty.
   * @return an `OptionalDouble` containing the maximum element of this stream, or an empty optional if the stream is empty
   */
  public OptionalDouble max();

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
   * Returns a `DoubleSummaryStatistics` describing various summary data about the elements of this stream.
   * @return a `DoubleSummaryStatistics` describing various summary data about the elements of this stream
   */
  public DoubleSummaryStatistics summaryStatistics();

  /**
   * Returns whether any elements of this stream match the provided predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements of this stream
   * @return `true` if any elements of the stream match the provided predicate, otherwise `false`
   */
  public boolean anyMatch(DoublePredicate predicate);

  /**
   * Returns whether all elements of this stream match the provided predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements of this stream
   * @return `true` if either all elements of the stream match the provided predicate or the stream is empty, otherwise `false`
   */
  public boolean allMatch(DoublePredicate predicate);

  /**
   * Returns whether no elements of this stream match the provided predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements of this stream
   * @return `true` if either no elements of the stream match the provided predicate or the stream is empty, otherwise `false`
   */
  public boolean noneMatch(DoublePredicate predicate);

  /**
   * Returns an `OptionalDouble` describing the first element of this stream, or an empty `OptionalDouble` if the stream is empty.
   * @return an `OptionalDouble` describing the first element of this stream, or an empty `OptionalDouble` if the stream is empty
   */
  public OptionalDouble findFirst();

  /**
   * Returns an `OptionalDouble` describing some element of the stream, or an empty `OptionalDouble` if the stream is empty.
   * @return an `OptionalDouble` describing some element of this stream, or an empty `OptionalDouble` if the stream is empty
   */
  public OptionalDouble findAny();

  /**
   * Returns a `Stream` consisting of the elements of this stream, boxed to `Double`.
   * @return a `Stream` consistent of the elements of this stream, each boxed to a `Double`
   */
  public Stream<Double> boxed();

  /**
   * Returns an equivalent stream that is sequential.
   * @return a sequential stream
   */
  public DoubleStream sequential();

  /**
   * Returns an equivalent stream that is parallel.
   * @return a parallel stream
   */
  public DoubleStream parallel();

  /**
   * Returns an iterator for the elements of this stream.
   * @return the element iterator for this stream
   */
  public PrimitiveIterator.OfDouble iterator();

  /**
   * Returns a spliterator for the elements of this stream.
   * @return the element spliterator for this stream
   */
  public Spliterator.OfDouble spliterator();

  /**
   * Returns a builder for a `DoubleStream`.
   * @return a stream builder
   */
  public static Builder builder();

  /**
   * Returns an empty sequential `DoubleStream`.
   * @return an empty sequential stream
   */
  public static DoubleStream empty();

  /**
   * Returns a sequential `DoubleStream` containing a single element.
   * @param t the single element
   * @return a singleton sequential stream
   */
  public static DoubleStream of(double t);

  /**
   * Returns a sequential ordered stream whose elements are the specified values.
   * @param values the elements of the new stream
   * @return the new stream
   */
  public static DoubleStream of(double... values);

  /**
   * Returns an infinite sequential ordered `DoubleStream` produced by iterative application of a function `f` to an initial element `seed`, producing a `Stream` consisting of `seed`, `f(seed)`, `f(f(seed))`, etc.
   * @param seed the initial element
   * @param f a function to be applied to the previous element to produce a new element
   * @return a new sequential `DoubleStream`
   */
  public static DoubleStream iterate(double seed, DoubleUnaryOperator f);

  /**
   * Returns a sequential ordered `DoubleStream` produced by iterative application of the given `next` function to an initial element, conditioned on satisfying the given `hasNext` predicate.
   * @param seed the initial element
   * @param hasNext a predicate to apply to elements to determine when the stream must terminate.
   * @param next a function to be applied to the previous element to produce a new element
   * @return a new sequential `DoubleStream`
   */
  public static DoubleStream iterate(double seed, DoublePredicate hasNext, DoubleUnaryOperator next);

  /**
   * Returns an infinite sequential unordered stream where each element is generated by the provided `DoubleSupplier`.
   * @param s the `DoubleSupplier` for generated elements
   * @return a new infinite sequential unordered `DoubleStream`
   */
  public static DoubleStream generate(DoubleSupplier s);

  /**
   * Creates a lazily concatenated stream whose elements are all the elements of the first stream followed by all the elements of the second stream.
   * @param a the first stream
   * @param b the second stream
   * @return the concatenation of the two input streams
   */
  public static DoubleStream concat(DoubleStream a, DoubleStream b);
}
