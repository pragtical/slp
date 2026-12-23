import java.util.function.BiPredicate;

/**
 * Represents a predicate (boolean-valued function) of two arguments.
 */
public interface BiPredicate {

  /**
   * Evaluates this predicate on the given arguments.
   * @param t the first input argument
   * @param u the second input argument
   * @return `true` if the input arguments match the predicate, otherwise `false`
   */
  public boolean test(T t, U u);

  /**
   * Returns a composed predicate that represents a short-circuiting logical AND of this predicate and another.
   * @param other a predicate that will be logically-ANDed with this predicate
   * @return a composed predicate that represents the short-circuiting logical AND of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public BiPredicate<T, U> and(BiPredicate<? super T, ? super U> other);

  /**
   * Returns a predicate that represents the logical negation of this predicate.
   * @return a predicate that represents the logical negation of this predicate
   */
  public BiPredicate<T, U> negate();

  /**
   * Returns a composed predicate that represents a short-circuiting logical OR of this predicate and another.
   * @param other a predicate that will be logically-ORed with this predicate
   * @return a composed predicate that represents the short-circuiting logical OR of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public BiPredicate<T, U> or(BiPredicate<? super T, ? super U> other);
}
