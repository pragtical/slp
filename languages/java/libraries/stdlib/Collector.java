import java.util.stream.Collector;

/**
 * A mutable reduction operation that accumulates input elements into a mutable result container, optionally transforming the accumulated result into a final representation after all input elements have been processed.
 */
public interface Collector {

  /**
   * A function that creates and returns a new mutable result container.
   * @return a function which returns a new, mutable result container
   */
  public Supplier<A> supplier();

  /**
   * A function that folds a value into a mutable result container.
   * @return a function which folds a value into a mutable result container
   */
  public BiConsumer<A, T> accumulator();

  /**
   * A function that accepts two partial results and merges them.
   * @return a function which combines two partial results into a combined result
   */
  public BinaryOperator<A> combiner();

  /**
   * Perform the final transformation from the intermediate accumulation type `A` to the final result type `R`.
   * @return a function which transforms the intermediate result to the final result
   */
  public Function<A, R> finisher();

  /**
   * Returns a `Set` of `Collector.Characteristics` indicating the characteristics of this Collector.
   * @return an immutable set of collector characteristics
   */
  public Set<Characteristics> characteristics();

  /**
   * Returns a new `Collector` described by the given `supplier`, `accumulator`, and `combiner` functions.
   * @param supplier The supplier function for the new collector
   * @param accumulator The accumulator function for the new collector
   * @param combiner The combiner function for the new collector
   * @param characteristics The collector characteristics for the new collector
   * @throws NullPointerException if any argument is null
   * @return the new `Collector`
   */
  public static Collector<T, R, R> of(Supplier<R> supplier, BiConsumer<R, T> accumulator, BinaryOperator<R> combiner, Characteristics... characteristics);

  /**
   * Returns a new `Collector` described by the given `supplier`, `accumulator`, `combiner`, and `finisher` functions.
   * @param supplier The supplier function for the new collector
   * @param accumulator The accumulator function for the new collector
   * @param combiner The combiner function for the new collector
   * @param finisher The finisher function for the new collector
   * @param characteristics The collector characteristics for the new collector
   * @throws NullPointerException if any argument is null
   * @return the new `Collector`
   */
  public static Collector<T, A, R> of(Supplier<A> supplier, BiConsumer<A, T> accumulator, BinaryOperator<A> combiner, Function<A, R> finisher, Characteristics... characteristics);
}
