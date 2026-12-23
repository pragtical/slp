import java.util.Optional;

/**
 * A container object which may or may not contain a non-`null` value.
 */
public class Optional {

  /**
   * Returns an empty `Optional` instance.
   * @return an empty `Optional`
   */
  public static Optional<T> empty();

  /**
   * Returns an `Optional` describing the given non-`null` value.
   * @param value the value to describe, which must be non-`null`
   * @return an `Optional` with the value present
   * @throws NullPointerException if value is `null`
   */
  public static Optional<T> of(T value);

  /**
   * Returns an `Optional` describing the given value, if non-`null`, otherwise returns an empty `Optional`.
   * @param value the possibly-`null` value to describe
   * @return an `Optional` with a present value if the specified value is non-`null`, otherwise an empty `Optional`
   */
  public static Optional<T> ofNullable(T value);

  /**
   * If a value is present, returns the value, otherwise throws `NoSuchElementException`.
   * @return the non-`null` value described by this `Optional`
   * @throws NoSuchElementException if no value is present
   */
  public T get();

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
  public void ifPresent(Consumer<? super T> action);

  /**
   * If a value is present, performs the given action with the value, otherwise performs the given empty-based action.
   * @param action the action to be performed, if a value is present
   * @param emptyAction the empty-based action to be performed, if no value is present
   * @throws NullPointerException if a value is present and the given action is `null`, or no value is present and the given empty-based action is `null`.
   */
  public void ifPresentOrElse(Consumer<? super T> action, Runnable emptyAction);

  /**
   * If a value is present, and the value matches the given predicate, returns an `Optional` describing the value, otherwise returns an empty `Optional`.
   * @param predicate the predicate to apply to a value, if present
   * @return an `Optional` describing the value of this `Optional`, if a value is present and the value matches the given predicate, otherwise an empty `Optional`
   * @throws NullPointerException if the predicate is `null`
   */
  public Optional<T> filter(Predicate<? super T> predicate);

  /**
   * If a value is present, returns an `Optional` describing (as if by `#ofNullable`) the result of applying the given mapping function to the value, otherwise returns an empty `Optional`.
   * @param mapper the mapping function to apply to a value, if present
   * @return an `Optional` describing the result of applying a mapping function to the value of this `Optional`, if a value is present, otherwise an empty `Optional`
   * @throws NullPointerException if the mapping function is `null`
   */
  public Optional<U> map(Function<? super T, ? extends U> mapper);

  /**
   * If a value is present, returns the result of applying the given `Optional`-bearing mapping function to the value, otherwise returns an empty `Optional`.
   * @param mapper the mapping function to apply to a value, if present
   * @return the result of applying an `Optional`-bearing mapping function to the value of this `Optional`, if a value is present, otherwise an empty `Optional`
   * @throws NullPointerException if the mapping function is `null` or returns a `null` result
   */
  public Optional<U> flatMap(Function<? super T, ? extends Optional<? extends U>> mapper);

  /**
   * If a value is present, returns an `Optional` describing the value, otherwise returns an `Optional` produced by the supplying function.
   * @param supplier the supplying function that produces an `Optional` to be returned
   * @return returns an `Optional` describing the value of this `Optional`, if a value is present, otherwise an `Optional` produced by the supplying function.
   * @throws NullPointerException if the supplying function is `null` or produces a `null` result
   */
  public Optional<T> or(Supplier<? extends Optional<? extends T>> supplier);

  /**
   * If a value is present, returns a sequential `Stream` containing only that value, otherwise returns an empty `Stream`.
   * @return the optional value as a `Stream`
   */
  public Stream<T> stream();

  /**
   * If a value is present, returns the value, otherwise returns `other`.
   * @param other the value to be returned, if no value is present. May be `null`.
   * @return the value, if present, otherwise `other`
   */
  public T orElse(T other);

  /**
   * If a value is present, returns the value, otherwise returns the result produced by the supplying function.
   * @param supplier the supplying function that produces a value to be returned
   * @return the value, if present, otherwise the result produced by the supplying function
   * @throws NullPointerException if no value is present and the supplying function is `null`
   */
  public T orElseGet(Supplier<? extends T> supplier);

  /**
   * If a value is present, returns the value, otherwise throws `NoSuchElementException`.
   * @return the non-`null` value described by this `Optional`
   * @throws NoSuchElementException if no value is present
   */
  public T orElseThrow();

  /**
   * If a value is present, returns the value, otherwise throws an exception produced by the exception supplying function.
   * @param exceptionSupplier the supplying function that produces an exception to be thrown
   * @return the value, if present
   * @throws X if no value is present
   * @throws NullPointerException if no value is present and the exception supplying function is `null` or produces a `null` result
   */
  public T orElseThrow(Supplier<? extends X> exceptionSupplier);

  /**
   * Indicates whether some other object is "equal to" this `Optional`.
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
   * Returns a non-empty string representation of this `Optional` suitable for debugging.
   * @return the string representation of this instance
   */
  public String toString();
}
