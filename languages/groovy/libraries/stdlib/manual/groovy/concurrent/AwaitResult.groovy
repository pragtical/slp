import groovy.concurrent.AwaitResult;

/** Use `groovy.concurrent.AwaitResult` to access these members. */
class AwaitResult {

  /** Compares this result to another object for equality. */
  boolean equals(Object o);

  /** Creates a failure result with the given exception. */
  <T> public static AwaitResult<T> failure(Throwable error);

  /** Returns the exception if failed. */
  Throwable getError();

  /** Returns the value if successful, or applies the given function to the error to produce a fallback value. */
  T getOrElse(Function<Throwable, ? extends T> fallback);

  /** Returns the value if successful. */
  T getValue();

  /** Returns a hash code consistent with equals(Object). */
  int hashCode();

  /** Returns true if this result represents a failed completion. */
  boolean isFailure();

  /** Returns true if this result represents a successful completion. */
  boolean isSuccess();

  /** Transforms a successful result's value using the given function. If this result is a failure, the error is propagated unchanged. */
  <U> public AwaitResult<U> map(Function<? super T, ? extends U> fn);

  /** Creates a successful result with the given value. */
  <T> public static AwaitResult<T> success(T value);

  /** Returns a human-readable representation of this result: AwaitResult.Success[value] or AwaitResult.Failure[error]. */
  String toString();

}
