import java.util.OptionalLong;

/**
 * A container object which may or may not contain a `long` value.
 */
public class OptionalLong {

  /**
   * Returns an empty `OptionalLong` instance.
   * @return an empty `OptionalLong`.
   */
  public static OptionalLong empty();

  /**
   * Returns an `OptionalLong` describing the given value.
   * @param value the value to describe
   * @return an `OptionalLong` with the value present
   */
  public static OptionalLong of(long value);

  /**
   * If a value is present, returns the value, otherwise throws `NoSuchElementException`.
   * @return the value described by this `OptionalLong`
   * @throws NoSuchElementException if no value is present
   */
  public long getAsLong();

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
  public void ifPresent(LongConsumer action);

  /**
   * If a value is present, performs the given action with the value, otherwise performs the given empty-based action.
   * @param action the action to be performed, if a value is present
   * @param emptyAction the empty-based action to be performed, if no value is present
   * @throws NullPointerException if a value is present and the given action is `null`, or no value is present and the given empty-based action is `null`.
   */
  public void ifPresentOrElse(LongConsumer action, Runnable emptyAction);

  /**
   * If a value is present, returns a sequential `LongStream` containing only that value, otherwise returns an empty `LongStream`.
   * @return the optional value as an `LongStream`
   */
  public LongStream stream();

  /**
   * If a value is present, returns the value, otherwise returns `other`.
   * @param other the value to be returned, if no value is present
   * @return the value, if present, otherwise `other`
   */
  public long orElse(long other);

  /**
   * If a value is present, returns the value, otherwise returns the result produced by the supplying function.
   * @param supplier the supplying function that produces a value to be returned
   * @return the value, if present, otherwise the result produced by the supplying function
   * @throws NullPointerException if no value is present and the supplying function is `null`
   */
  public long orElseGet(LongSupplier supplier);

  /**
   * If a value is present, returns the value, otherwise throws `NoSuchElementException`.
   * @return the value described by this `OptionalLong`
   * @throws NoSuchElementException if no value is present
   */
  public long orElseThrow();

  /**
   * If a value is present, returns the value, otherwise throws an exception produced by the exception supplying function.
   * @param exceptionSupplier the supplying function that produces an exception to be thrown
   * @return the value, if present
   * @throws X if no value is present
   * @throws NullPointerException if no value is present and the exception supplying function is `null`
   */
  public long orElseThrow(Supplier<? extends X> exceptionSupplier);

  /**
   * Indicates whether some other object is "equal to" this `OptionalLong`.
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
   * Returns a non-empty string representation of this `OptionalLong` suitable for debugging.
   * @return the string representation of this instance
   */
  public String toString();
}
