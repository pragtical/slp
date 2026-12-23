import java.util.function.IntPredicate;

/**
 * Represents a predicate (boolean-valued function) of one `int`-valued argument.
 */
public interface IntPredicate {

  /**
   * Evaluates this predicate on the given argument.
   * @param value the input argument
   * @return `true` if the input argument matches the predicate, otherwise `false`
   */
  public boolean test(int value);

  /**
   * Returns a composed predicate that represents a short-circuiting logical AND of this predicate and another.
   * @param other a predicate that will be logically-ANDed with this predicate
   * @return a composed predicate that represents the short-circuiting logical AND of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public IntPredicate and(IntPredicate other);

  /**
   * Returns a predicate that represents the logical negation of this predicate.
   * @return a predicate that represents the logical negation of this predicate
   */
  public IntPredicate negate();

  /**
   * Returns a composed predicate that represents a short-circuiting logical OR of this predicate and another.
   * @param other a predicate that will be logically-ORed with this predicate
   * @return a composed predicate that represents the short-circuiting logical OR of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public IntPredicate or(IntPredicate other);
}
