import java.util.function.Predicate;

/**
 * Represents a predicate (boolean-valued function) of one argument.
 */
public interface Predicate {

  /**
   * Evaluates this predicate on the given argument.
   * @param t the input argument
   * @return `true` if the input argument matches the predicate, otherwise `false`
   */
  public boolean test(T t);

  /**
   * Returns a composed predicate that represents a short-circuiting logical AND of this predicate and another.
   * @param other a predicate that will be logically-ANDed with this predicate
   * @return a composed predicate that represents the short-circuiting logical AND of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public Predicate<T> and(Predicate<? super T> other);

  /**
   * Returns a predicate that represents the logical negation of this predicate.
   * @return a predicate that represents the logical negation of this predicate
   */
  public Predicate<T> negate();

  /**
   * Returns a composed predicate that represents a short-circuiting logical OR of this predicate and another.
   * @param other a predicate that will be logically-ORed with this predicate
   * @return a composed predicate that represents the short-circuiting logical OR of this predicate and the `other` predicate
   * @throws NullPointerException if other is null
   */
  public Predicate<T> or(Predicate<? super T> other);

  /**
   * Returns a predicate that tests if two arguments are equal according to `Objects#equals(Object, Object)`.
   * @param targetRef the object reference with which to compare for equality, which may be `null`
   * @return a predicate that tests if two arguments are equal according to `Objects#equals(Object, Object)`
   */
  public static Predicate<T> isEqual(Object targetRef);

  /**
   * Returns a predicate that is the negation of the supplied predicate.
   * @param target predicate to negate
   * @return a predicate that negates the results of the supplied predicate
   * @throws NullPointerException if target is null
   */
  public static Predicate<T> not(Predicate<? super T> target);
}
