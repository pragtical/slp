import java.util.stream.Gatherer;

/**
 * An intermediate operation that transforms a stream of input elements into a stream of output elements, optionally applying a final action when the end of the upstream is reached.
 */
public interface Gatherer {

  /**
   * A function that produces an instance of the intermediate state used for this gathering operation.
   * @return A function that produces an instance of the intermediate state used for this gathering operation
   */
  public Supplier<A> initializer();

  /**
   * A function which integrates provided elements, potentially using the provided intermediate state, optionally producing output to the provided `Downstream`.
   * @return a function which integrates provided elements, potentially using the provided state, optionally producing output to the provided Downstream
   */
  public Integrator<A, T, R> integrator();

  /**
   * A function which accepts two intermediate states and combines them into one.
   * @return a function which accepts two intermediate states and combines them into one
   */
  public BinaryOperator<A> combiner();

  /**
   * A function which accepts the final intermediate state and a `Downstream` object, allowing to perform a final action at the end of input elements.
   * @return a function which transforms the intermediate result to the final result(s) which are then passed on to the provided Downstream
   */
  public BiConsumer<A, Downstream<? super R>> finisher();

  /**
   * Returns a composed Gatherer which connects the output of this Gatherer to the input of that Gatherer.
   * @param that the other gatherer
   * @throws NullPointerException if the argument is `null`
   * @return returns a composed Gatherer which connects the output of this Gatherer as input that Gatherer
   */
  public Gatherer<T, ?, RR> andThen(Gatherer<? super R, ?, ? extends RR> that);

  /**
   * Returns an initializer which is the default initializer of a Gatherer.
   * @return the instance of the default initializer
   */
  public static Supplier<A> defaultInitializer();

  /**
   * Returns a combiner which is the default combiner of a Gatherer.
   * @return the instance of the default combiner
   */
  public static BinaryOperator<A> defaultCombiner();

  /**
   * Returns a `finisher` which is the default finisher of a `Gatherer`.
   * @return the instance of the default finisher
   */
  public static BiConsumer<A, Downstream<? super R>> defaultFinisher();

  /**
   * Returns a new, sequential, and stateless `Gatherer` described by the given `integrator`.
   * @param integrator the integrator function for the new gatherer
   * @throws NullPointerException if the argument is `null`
   * @return the new `Gatherer`
   */
  public static Gatherer<T, Void, R> ofSequential(Integrator<Void, T, R> integrator);

  /**
   * Returns a new, sequential, and stateless `Gatherer` described by the given `integrator` and `finisher`.
   * @param integrator the integrator function for the new gatherer
   * @param finisher the finisher function for the new gatherer
   * @throws NullPointerException if any argument is `null`
   * @return the new `Gatherer`
   */
  public static Gatherer<T, Void, R> ofSequential(Integrator<Void, T, R> integrator, BiConsumer<Void, Downstream<? super R>> finisher);

  /**
   * Returns a new, sequential, `Gatherer` described by the given `initializer` and `integrator`.
   * @param initializer the initializer function for the new gatherer
   * @param integrator the integrator function for the new gatherer
   * @throws NullPointerException if any argument is `null`
   * @return the new `Gatherer`
   */
  public static Gatherer<T, A, R> ofSequential(Supplier<A> initializer, Integrator<A, T, R> integrator);

  /**
   * Returns a new, sequential, `Gatherer` described by the given `initializer`, `integrator`, and `finisher`.
   * @param initializer the initializer function for the new gatherer
   * @param integrator the integrator function for the new gatherer
   * @param finisher the finisher function for the new gatherer
   * @throws NullPointerException if any argument is `null`
   * @return the new `Gatherer`
   */
  public static Gatherer<T, A, R> ofSequential(Supplier<A> initializer, Integrator<A, T, R> integrator, BiConsumer<A, Downstream<? super R>> finisher);

  /**
   * Returns a new, parallelizable, and stateless `Gatherer` described by the given `integrator`.
   * @param integrator the integrator function for the new gatherer
   * @throws NullPointerException if any argument is `null`
   * @return the new `Gatherer`
   */
  public static Gatherer<T, Void, R> of(Integrator<Void, T, R> integrator);

  /**
   * Returns a new, parallelizable, and stateless `Gatherer` described by the given `integrator` and `finisher`.
   * @param integrator the integrator function for the new gatherer
   * @param finisher the finisher function for the new gatherer
   * @throws NullPointerException if any argument is `null`
   * @return the new `Gatherer`
   */
  public static Gatherer<T, Void, R> of(Integrator<Void, T, R> integrator, BiConsumer<Void, Downstream<? super R>> finisher);

  /**
   * Returns a new, parallelizable, `Gatherer` described by the given `initializer`, `integrator`, `combiner` and `finisher`.
   * @param initializer the initializer function for the new gatherer
   * @param integrator the integrator function for the new gatherer
   * @param combiner the combiner function for the new gatherer
   * @param finisher the finisher function for the new gatherer
   * @throws NullPointerException if any argument is `null`
   * @return the new `Gatherer`
   */
  public static Gatherer<T, A, R> of(Supplier<A> initializer, Integrator<A, T, R> integrator, BinaryOperator<A> combiner, BiConsumer<A, Downstream<? super R>> finisher);
}
