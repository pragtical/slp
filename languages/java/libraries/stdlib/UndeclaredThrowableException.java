import java.lang.reflect.UndeclaredThrowableException;

/**
 * Thrown by a method invocation on a proxy instance if its invocation handler's `invoke` method throws a checked exception (a `Throwable` that is not assignable to `RuntimeException` or `Error`) that is not assignable to any of the exception types declared in the `throws` clause of the method that was invoked on the proxy instance and dispatched to the invocation handler.
 */
public class UndeclaredThrowableException extends RuntimeException {

  /**
   * Constructs an `UndeclaredThrowableException` with the specified `Throwable`.
   * @param undeclaredThrowable the undeclared checked exception that was thrown, may be `null`
   */
  public UndeclaredThrowableException(Throwable undeclaredThrowable);

  /**
   * Constructs an `UndeclaredThrowableException` with the specified `Throwable` and a detail message.
   * @param undeclaredThrowable the undeclared checked exception that was thrown, may be `null`
   * @param s the detail message, may be `null`
   */
  public UndeclaredThrowableException(Throwable undeclaredThrowable, String s);

  /**
   * Returns the `Throwable` instance wrapped in this `UndeclaredThrowableException`, which may be `null`.
   * @return the undeclared checked exception that was thrown
   */
  public Throwable getUndeclaredThrowable();
}
