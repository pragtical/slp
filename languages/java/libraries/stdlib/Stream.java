import java.util.stream.Stream;

/**
 * A sequence of elements supporting sequential and parallel aggregate operations.
 */
public interface Stream extends BaseStream {

  /**
   * Returns a stream consisting of the elements of this stream that match the given predicate.
   * @param predicate a non-interfering, stateless predicate to apply to each element to determine if it should be included
   * @return the new stream
   */
  public Stream<T> filter(Predicate<? super T> predicate);

  /**
   * Returns a stream consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public Stream<R> map(Function<? super T, ? extends R> mapper);

  /**
   * Returns an `IntStream` consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public IntStream mapToInt(ToIntFunction<? super T> mapper);

  /**
   * Returns a `LongStream` consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public LongStream mapToLong(ToLongFunction<? super T> mapper);

  /**
   * Returns a `DoubleStream` consisting of the results of applying the given function to the elements of this stream.
   * @param mapper a non-interfering, stateless function to apply to each element
   * @return the new stream
   */
  public DoubleStream mapToDouble(ToDoubleFunction<? super T> mapper);

  /**
   * Returns a stream consisting of the results of replacing each element of this stream with the contents of a mapped stream produced by applying the provided mapping function to each element.
   * @param mapper a non-interfering, stateless function to apply to each element which produces a stream of new values
   * @return the new stream
   */
  public Stream<R> flatMap(Function<? super T, ? extends Stream<? extends R>> mapper);

  /**
   * Returns an `IntStream` consisting of the results of replacing each element of this stream with the contents of a mapped stream produced by applying the provided mapping function to each element.
   * @param mapper a non-interfering, stateless function to apply to each element which produces a stream of new values
   * @return the new stream
   */
  public IntStream flatMapToInt(Function<? super T, ? extends IntStream> mapper);

  /**
   * Returns an `LongStream` consisting of the results of replacing each element of this stream with the contents of a mapped stream produced by applying the provided mapping function to each element.
   * @param mapper a non-interfering, stateless function to apply to each element which produces a stream of new values
   * @return the new stream
   */
  public LongStream flatMapToLong(Function<? super T, ? extends LongStream> mapper);

  /**
   * Returns an `DoubleStream` consisting of the results of replacing each element of this stream with the contents of a mapped stream produced by applying the provided mapping function to each element.
   * @param mapper a non-interfering, stateless function to apply to each element which produces a stream of new values
   * @return the new stream
   */
  public DoubleStream flatMapToDouble(Function<? super T, ? extends DoubleStream> mapper);

  /**
   * Returns a stream consisting of the results of replacing each element of this stream with multiple elements, specifically zero or more elements.
   * @param mapper a non-interfering, stateless function that generates replacement elements
   * @return the new stream
   */
  public Stream<R> mapMulti(BiConsumer<? super T, ? super Consumer<R>> mapper);

  /**
   * Returns an `IntStream` consisting of the results of replacing each element of this stream with multiple elements, specifically zero or more elements.
   * @param mapper a non-interfering, stateless function that generates replacement elements
   * @return the new stream
   */
  public IntStream mapMultiToInt(BiConsumer<? super T, ? super IntConsumer> mapper);

  /**
   * Returns a `LongStream` consisting of the results of replacing each element of this stream with multiple elements, specifically zero or more elements.
   * @param mapper a non-interfering, stateless function that generates replacement elements
   * @return the new stream
   */
  public LongStream mapMultiToLong(BiConsumer<? super T, ? super LongConsumer> mapper);

  /**
   * Returns a `DoubleStream` consisting of the results of replacing each element of this stream with multiple elements, specifically zero or more elements.
   * @param mapper a non-interfering, stateless function that generates replacement elements
   * @return the new stream
   */
  public DoubleStream mapMultiToDouble(BiConsumer<? super T, ? super DoubleConsumer> mapper);

  /**
   * Returns a stream consisting of the distinct elements (according to `Object#equals(Object)`) of this stream.
   * @return the new stream
   */
  public Stream<T> distinct();

  /**
   * Returns a stream consisting of the elements of this stream, sorted according to natural order.
   * @return the new stream
   */
  public Stream<T> sorted();

  /**
   * Returns a stream consisting of the elements of this stream, sorted according to the provided `Comparator`.
   * @param comparator a non-interfering, stateless `Comparator` to be used to compare stream elements
   * @return the new stream
   */
  public Stream<T> sorted(Comparator<? super T> comparator);

  /**
   * Returns a stream consisting of the elements of this stream, additionally performing the provided action on each element as elements are consumed from the resulting stream.
   * @param action a non-interfering action to perform on the elements as they are consumed from the stream
   * @return the new stream
   */
  public Stream<T> peek(Consumer<? super T> action);

  /**
   * Returns a stream consisting of the elements of this stream, truncated to be no longer than `maxSize` in length.
   * @param maxSize the number of elements the stream should be limited to
   * @return the new stream
   * @throws IllegalArgumentException if `maxSize` is negative
   */
  public Stream<T> limit(long maxSize);

  /**
   * Returns a stream consisting of the remaining elements of this stream after discarding the first `n` elements of the stream.
   * @param n the number of leading elements to skip
   * @return the new stream
   * @throws IllegalArgumentException if `n` is negative
   */
  public Stream<T> skip(long n);

  /**
   * Returns, if this stream is ordered, a stream consisting of the longest prefix of elements taken from this stream that match the given predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements to determine the longest prefix of elements.
   * @return the new stream
   */
  public Stream<T> takeWhile(Predicate<? super T> predicate);

  /**
   * Returns, if this stream is ordered, a stream consisting of the remaining elements of this stream after dropping the longest prefix of elements that match the given predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements to determine the longest prefix of elements.
   * @return the new stream
   */
  public Stream<T> dropWhile(Predicate<? super T> predicate);

  /**
   * Performs an action for each element of this stream.
   * @param action a non-interfering action to perform on the elements
   */
  public void forEach(Consumer<? super T> action);

  /**
   * Performs an action for each element of this stream, in the encounter order of the stream if the stream has a defined encounter order.
   * @param action a non-interfering action to perform on the elements
   */
  public void forEachOrdered(Consumer<? super T> action);

  /**
   * Returns an array containing the elements of this stream.
   * @return an array, whose `runtime component type` is `Object`, containing the elements of this stream
   */
  public Object[] toArray();

  /**
   * Returns an array containing the elements of this stream, using the provided `generator` function to allocate the returned array, as well as any additional arrays that might be required for a partitioned execution or for resizing.
   * @param generator a function which produces a new array of the desired type and the provided length
   * @return an array containing the elements in this stream
   * @throws ArrayStoreException if the runtime type of any element of this stream is not assignable to the `runtime component type` of the generated array
   */
  public A[] toArray(IntFunction<A[]> generator);

  /**
   * Performs a reduction on the elements of this stream, using the provided identity value and an associative accumulation function, and returns the reduced value.
   * @param identity the identity value for the accumulating function
   * @param accumulator an associative, non-interfering, stateless function for combining two values
   * @return the result of the reduction
   */
  public T reduce(T identity, BinaryOperator<T> accumulator);

  /**
   * Performs a reduction on the elements of this stream, using an associative accumulation function, and returns an `Optional` describing the reduced value, if any.
   * @param accumulator an associative, non-interfering, stateless function for combining two values
   * @return an `Optional` describing the result of the reduction
   * @throws NullPointerException if the result of the reduction is null
   */
  public Optional<T> reduce(BinaryOperator<T> accumulator);

  /**
   * Performs a reduction on the elements of this stream using the provided identity value, accumulation function, and combining function.
   * @param identity the identity value for the combiner function
   * @param accumulator an associative, non-interfering, stateless function for incorporating an additional element into a result
   * @param combiner an associative, non-interfering, stateless function for combining two values, which must be compatible with the accumulator function
   * @return the result of the reduction
   */
  public U reduce(U identity, BiFunction<U, ? super T, U> accumulator, BinaryOperator<U> combiner);

  /**
   * Returns a stream consisting of the results of applying the given `Gatherer` to the elements of this stream.
   * @param gatherer a gatherer
   * @return the new stream
   */
  public Stream<R> gather(Gatherer<? super T, ?, R> gatherer);

  /**
   * Performs a mutable reduction operation on the elements of this stream.
   * @param supplier a function that creates a new mutable result container. For a parallel execution, this function may be called multiple times and must return a fresh value each time.
   * @param accumulator an associative, non-interfering, stateless function that must fold an element into a result container.
   * @return the result of the reduction
   */
  public R collect(Supplier<R> supplier, BiConsumer<R, ? super T> accumulator, BiConsumer<R, R> combiner);

  /**
   * Performs a mutable reduction operation on the elements of this stream using a `Collector`.
   * @param collector the `Collector` describing the reduction
   * @return the result of the reduction
   */
  public R collect(Collector<? super T, A, R> collector);

  /**
   * Accumulates the elements of this stream into a `List`.
   * @return a List containing the stream elements
   */
  public List<T> toList();

  /**
   * Returns the minimum element of this stream according to the provided `Comparator`.
   * @param comparator a non-interfering, stateless `Comparator` to compare elements of this stream
   * @return an `Optional` describing the minimum element of this stream, or an empty `Optional` if the stream is empty
   * @throws NullPointerException if the minimum element is null
   */
  public Optional<T> min(Comparator<? super T> comparator);

  /**
   * Returns the maximum element of this stream according to the provided `Comparator`.
   * @param comparator a non-interfering, stateless `Comparator` to compare elements of this stream
   * @return an `Optional` describing the maximum element of this stream, or an empty `Optional` if the stream is empty
   * @throws NullPointerException if the maximum element is null
   */
  public Optional<T> max(Comparator<? super T> comparator);

  /**
   * Returns the count of elements in this stream.
   * @return the count of elements in this stream
   */
  public long count();

  /**
   * Returns whether any elements of this stream match the provided predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements of this stream
   * @return `true` if any elements of the stream match the provided predicate, otherwise `false`
   */
  public boolean anyMatch(Predicate<? super T> predicate);

  /**
   * Returns whether all elements of this stream match the provided predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements of this stream
   * @return `true` if either all elements of the stream match the provided predicate or the stream is empty, otherwise `false`
   */
  public boolean allMatch(Predicate<? super T> predicate);

  /**
   * Returns whether no elements of this stream match the provided predicate.
   * @param predicate a non-interfering, stateless predicate to apply to elements of this stream
   * @return `true` if either no elements of the stream match the provided predicate or the stream is empty, otherwise `false`
   */
  public boolean noneMatch(Predicate<? super T> predicate);

  /**
   * Returns an `Optional` describing the first element of this stream, or an empty `Optional` if the stream is empty.
   * @return an `Optional` describing the first element of this stream, or an empty `Optional` if the stream is empty
   * @throws NullPointerException if the element selected is null
   */
  public Optional<T> findFirst();

  /**
   * Returns an `Optional` describing some element of the stream, or an empty `Optional` if the stream is empty.
   * @return an `Optional` describing some element of this stream, or an empty `Optional` if the stream is empty
   * @throws NullPointerException if the element selected is null
   */
  public Optional<T> findAny();

  /**
   * Returns a builder for a `Stream`.
   * @return a stream builder
   */
  public static Builder<T> builder();

  /**
   * Returns an empty sequential `Stream`.
   * @return an empty sequential stream
   */
  public static Stream<T> empty();

  /**
   * Returns a sequential `Stream` containing a single element.
   * @param t the single element
   * @return a singleton sequential stream
   */
  public static Stream<T> of(T t);

  /**
   * Returns a sequential `Stream` containing a single element, if non-null, otherwise returns an empty `Stream`.
   * @param t the single element
   * @return a stream with a single element if the specified element is non-null, otherwise an empty stream
   */
  public static Stream<T> ofNullable(T t);

  /**
   * Returns a sequential ordered stream whose elements are the specified values.
   * @param values the elements of the new stream
   * @return the new stream
   */
  public static Stream<T> of(T... values);

  /**
   * Returns an infinite sequential ordered `Stream` produced by iterative application of a function `f` to an initial element `seed`, producing a `Stream` consisting of `seed`, `f(seed)`, `f(f(seed))`, etc.
   * @param seed the initial element
   * @param f a function to be applied to the previous element to produce a new element
   * @return a new sequential `Stream`
   */
  public static Stream<T> iterate(T seed, UnaryOperator<T> f);

  /**
   * Returns a sequential ordered `Stream` produced by iterative application of the given `next` function to an initial element, conditioned on satisfying the given `hasNext` predicate.
   * @param seed the initial element
   * @param hasNext a predicate to apply to elements to determine when the stream must terminate.
   * @param next a function to be applied to the previous element to produce a new element
   * @return a new sequential `Stream`
   */
  public static Stream<T> iterate(T seed, Predicate<? super T> hasNext, UnaryOperator<T> next);

  /**
   * Returns an infinite sequential unordered stream where each element is generated by the provided `Supplier`.
   * @param s the `Supplier` of generated elements
   * @return a new infinite sequential unordered `Stream`
   */
  public static Stream<T> generate(Supplier<? extends T> s);

  /**
   * Creates a lazily concatenated stream whose elements are all the elements of the first stream followed by all the elements of the second stream.
   * @param a the first stream
   * @param b the second stream
   * @return the concatenation of the two input streams
   */
  public static Stream<T> concat(Stream<? extends T> a, Stream<? extends T> b);
}
