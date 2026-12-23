import java.util.OptionalDouble;

/**
 * A container object which may or may not contain a `double` value.
 */
public class OptionalDouble {

  /**
   * Returns an empty `OptionalDouble` instance.
   * @return an empty `OptionalDouble`.
   */
  public static OptionalDouble empty();

  /**
   * Returns an `OptionalDouble` describing the given value.
   * @param value the value to describe
   * @return an `OptionalDouble` with the value present
   */
  public static OptionalDouble of(double value);

  /**
   * If a value is present, returns the value, otherwise throws `NoSuchElementException`.
   * @return the value described by this `OptionalDouble`
   * @throws NoSuchElementException if no value is present
   */
  public double getAsDouble();

  /**
   * If a value is present, returns `true`, otherwise `false`.
   * @return `true` if a value is present, otherwise `false`
   */
  public boolean isPresent();

  /**
   * If a value is not present, returns `true`, otherwise `false`.
   * @return `true` if a value is not present, otherwise `false`
   */
  public boolean isEmpty();

  /**
   * If a value is present, performs the given action with the value, otherwise does nothing.
   * @param action the action to be performed, if a value is present
   * @throws NullPointerException if value is present and the given action is `null`
   */
  public void ifPresent(DoubleConsumer action);

  /**
   * If a value is present, performs the given action with the value, otherwise performs the given empty-based action.
   * @param action the action to be performed, if a value is present
   * @param emptyAction the empty-based action to be performed, if no value is present
   * @throws NullPointerException if a value is present and the given action is `null`, or no value is present and the given empty-based action is `null`.
   */
  public void ifPresentOrElse(DoubleConsumer action, Runnable emptyAction);

  /**
   * If a value is present, returns a sequential `DoubleStream` containing only that value, otherwise returns an empty `DoubleStream`.
   * @return the optional value as a `DoubleStream`
   */
  public DoubleStream stream();

  /**
   * If a value is present, returns the value, otherwise returns `other`.
   * @param other the value to be returned, if no value is present
   * @return the value, if present, otherwise `other`
   */
  public double orElse(double other);

  /**
   * If a value is present, returns the value, otherwise returns the result produced by the supplying function.
   * @param supplier the supplying function that produces a value to be returned
   * @return the value, if present, otherwise the result produced by the supplying function
   * @throws NullPointerException if no value is present and the supplying function is `null`
   */
  public double orElseGet(DoubleSupplier supplier);

  /**
   * If a value is present, returns the value, otherwise throws `NoSuchElementException`.
   * @return the value described by this `OptionalDouble`
   * @throws NoSuchElementException if no value is present
   */
  public double orElseThrow();

  /**
   * If a value is present, returns the value, otherwise throws an exception produced by the exception supplying function.
   * @param exceptionSupplier the supplying function that produces an exception to be thrown
   * @return the value, if present
   * @throws X if no value is present
   * @throws NullPointerException if no value is present and the exception supplying function is `null`
   */
  public double orElseThrow(Supplier<? extends X> exceptionSupplier);

  /**
   * Indicates whether some other object is "equal to" this `OptionalDouble`.
   * @param obj an object to be tested for equality
   * @return `true` if the other object is "equal to" this object otherwise `false`
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code of the value, if present, otherwise `0` (zero) if no value is present.
   * @return hash code value of the present value or `0` if no value is present
   */
  public int hashCode();

  /**
   * Returns a non-empty string representation of this `OptionalDouble` suitable for debugging.
   * @return the string representation of this instance
   */
  public String toString();
}
