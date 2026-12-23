import java.util.function.DoublePredicate;

/**
 * Represents a predicate (boolean-valued function) of one `double`-valued argument.
 */
public interface DoublePredicate {

  /**
   * Evaluates this predicate on the given argument.
   * @param value the input argument
   * @return `true` if the input argument matches the predicate, otherwise `false`
   */
  public boolean test(double value);

  /**
   * Returns a composed predicate that represents a short-circuiting logical AND of this predicate and another.
   * @param other a predicate that will be logically-ANDed with this predicate
   * @return a composed predicate that represents the short-circuiting logical AND of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public DoublePredicate and(DoublePredicate other);

  /**
   * Returns a predicate that represents the logical negation of this predicate.
   * @return a predicate that represents the logical negation of this predicate
   */
  public DoublePredicate negate();

  /**
   * Returns a composed predicate that represents a short-circuiting logical OR of this predicate and another.
   * @param other a predicate that will be logically-ORed with this predicate
   * @return a composed predicate that represents the short-circuiting logical OR of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public DoublePredicate or(DoublePredicate other);
}
