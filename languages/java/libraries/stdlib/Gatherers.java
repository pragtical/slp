import java.util.stream.Gatherers;

/**
 * Implementations of `Gatherer` that provide useful intermediate operations, such as windowing functions, folding functions, transforming elements concurrently, etc.
 */
public class Gatherers {

  /**
   * Returns a Gatherer that gathers elements into windows -- encounter-ordered groups of elements -- of a fixed size.
   * @param windowSize the size of the windows
   * @return a new gatherer which groups elements into fixed-size windows
   * @throws IllegalArgumentException when `windowSize` is less than 1
   */
  public static Gatherer<TR, ?, List<TR>> windowFixed(int windowSize);

  /**
   * Returns a Gatherer that gathers elements into windows -- encounter-ordered groups of elements -- of a given size, where each subsequent window includes all elements of the previous window except for the least recent, and adds the next element in the stream.
   * @param windowSize the size of the windows
   * @return a new gatherer which groups elements into sliding windows
   * @throws IllegalArgumentException when windowSize is less than 1
   */
  public static Gatherer<TR, ?, List<TR>> windowSliding(int windowSize);

  /**
   * Returns a Gatherer that performs an ordered, reduction-like, transformation for scenarios where no combiner-function can be implemented, or for reductions which are intrinsically order-dependent.
   * @param initial the identity value for the fold operation
   * @param folder the folding function
   * @return a new Gatherer
   * @throws NullPointerException if any of the parameters are `null`
   */
  public static Gatherer<T, ?, R> fold(Supplier<R> initial, BiFunction<? super R, ? super T, ? extends R> folder);

  /**
   * Returns a Gatherer that performs a Prefix Scan -- an incremental accumulation -- using the provided functions.
   * @param initial the supplier of the initial value for the scanner
   * @param scanner the function to apply for each element
   * @return a new Gatherer which performs a prefix scan
   * @throws NullPointerException if any of the parameters are `null`
   */
  public static Gatherer<T, ?, R> scan(Supplier<R> initial, BiFunction<? super R, ? super T, ? extends R> scanner);

  /**
   * An operation which executes a function concurrently with a configured level of max concurrency, using virtual threads.
   * @param maxConcurrency the maximum concurrency desired
   * @param mapper a function to be executed concurrently
   * @return a new Gatherer
   * @throws IllegalArgumentException if `maxConcurrency` is less than 1
   * @throws NullPointerException if `mapper` is `null`
   */
  public static Gatherer<T, ?, R> mapConcurrent(int maxConcurrency, Function<? super T, ? extends R> mapper);
}
