import java.util.stream.StreamSupport;

/**
 * Low-level utility methods for creating and manipulating streams.
 */
public class StreamSupport {

  /**
   * Creates a new sequential or parallel `Stream` from a `Spliterator`.
   * @param spliterator a `Spliterator` describing the stream elements
   * @param parallel if `true` then the returned stream is a parallel stream; if `false` the returned stream is a sequential stream.
   * @return a new sequential or parallel `Stream`
   */
  public static Stream<T> stream(Spliterator<T> spliterator, boolean parallel);

  /**
   * Creates a new sequential or parallel `Stream` from a `Supplier` of `Spliterator`.
   * @param supplier a `Supplier` of a `Spliterator`
   * @param characteristics Spliterator characteristics of the supplied `Spliterator`. The characteristics must be equal to `supplier.get().characteristics()`, otherwise undefined behavior may occur when terminal operation commences.
   * @param parallel if `true` then the returned stream is a parallel stream; if `false` the returned stream is a sequential stream.
   * @return a new sequential or parallel `Stream`
   */
  public static Stream<T> stream(Supplier<? extends Spliterator<T>> supplier, int characteristics, boolean parallel);

  /**
   * Creates a new sequential or parallel `IntStream` from a `Spliterator.OfInt`.
   * @param spliterator a `Spliterator.OfInt` describing the stream elements
   * @param parallel if `true` then the returned stream is a parallel stream; if `false` the returned stream is a sequential stream.
   * @return a new sequential or parallel `IntStream`
   */
  public static IntStream intStream(Spliterator.OfInt spliterator, boolean parallel);

  /**
   * Creates a new sequential or parallel `IntStream` from a `Supplier` of `Spliterator.OfInt`.
   * @param supplier a `Supplier` of a `Spliterator.OfInt`
   * @param characteristics Spliterator characteristics of the supplied `Spliterator.OfInt`. The characteristics must be equal to `supplier.get().characteristics()`, otherwise undefined behavior may occur when terminal operation commences.
   * @param parallel if `true` then the returned stream is a parallel stream; if `false` the returned stream is a sequential stream.
   * @return a new sequential or parallel `IntStream`
   */
  public static IntStream intStream(Supplier<? extends Spliterator.OfInt> supplier, int characteristics, boolean parallel);

  /**
   * Creates a new sequential or parallel `LongStream` from a `Spliterator.OfLong`.
   * @param spliterator a `Spliterator.OfLong` describing the stream elements
   * @param parallel if `true` then the returned stream is a parallel stream; if `false` the returned stream is a sequential stream.
   * @return a new sequential or parallel `LongStream`
   */
  public static LongStream longStream(Spliterator.OfLong spliterator, boolean parallel);

  /**
   * Creates a new sequential or parallel `LongStream` from a `Supplier` of `Spliterator.OfLong`.
   * @param supplier a `Supplier` of a `Spliterator.OfLong`
   * @param characteristics Spliterator characteristics of the supplied `Spliterator.OfLong`. The characteristics must be equal to `supplier.get().characteristics()`, otherwise undefined behavior may occur when terminal operation commences.
   * @param parallel if `true` then the returned stream is a parallel stream; if `false` the returned stream is a sequential stream.
   * @return a new sequential or parallel `LongStream`
   */
  public static LongStream longStream(Supplier<? extends Spliterator.OfLong> supplier, int characteristics, boolean parallel);

  /**
   * Creates a new sequential or parallel `DoubleStream` from a `Spliterator.OfDouble`.
   * @param spliterator A `Spliterator.OfDouble` describing the stream elements
   * @param parallel if `true` then the returned stream is a parallel stream; if `false` the returned stream is a sequential stream.
   * @return a new sequential or parallel `DoubleStream`
   */
  public static DoubleStream doubleStream(Spliterator.OfDouble spliterator, boolean parallel);

  /**
   * Creates a new sequential or parallel `DoubleStream` from a `Supplier` of `Spliterator.OfDouble`.
   * @param supplier A `Supplier` of a `Spliterator.OfDouble`
   * @param characteristics Spliterator characteristics of the supplied `Spliterator.OfDouble`. The characteristics must be equal to `supplier.get().characteristics()`, otherwise undefined behavior may occur when terminal operation commences.
   * @param parallel if `true` then the returned stream is a parallel stream; if `false` the returned stream is a sequential stream.
   * @return a new sequential or parallel `DoubleStream`
   */
  public static DoubleStream doubleStream(Supplier<? extends Spliterator.OfDouble> supplier, int characteristics, boolean parallel);
}
