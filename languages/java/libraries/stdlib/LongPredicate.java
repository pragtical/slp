import java.util.function.LongPredicate;

/**
 * Represents a predicate (boolean-valued function) of one `long`-valued argument.
 */
public interface LongPredicate {

  /**
   * Evaluates this predicate on the given argument.
   * @param value the input argument
   * @return `true` if the input argument matches the predicate, otherwise `false`
   */
  public boolean test(long value);

  /**
   * Returns a composed predicate that represents a short-circuiting logical AND of this predicate and another.
   * @param other a predicate that will be logically-ANDed with this predicate
   * @return a composed predicate that represents the short-circuiting logical AND of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public LongPredicate and(LongPredicate other);

  /**
   * Returns a predicate that represents the logical negation of this predicate.
   * @return a predicate that represents the logical negation of this predicate
   */
  public LongPredicate negate();

  /**
   * Returns a composed predicate that represents a short-circuiting logical OR of this predicate and another.
   * @param other a predicate that will be logically-ORed with this predicate
   * @return a composed predicate that represents the short-circuiting logical OR of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public LongPredicate or(LongPredicate other);
}
