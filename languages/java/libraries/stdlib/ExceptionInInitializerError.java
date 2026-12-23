/**
 * Signals that an unexpected exception has occurred in a static initializer.
 */
public class ExceptionInInitializerError extends LinkageError {

  /**
   * Constructs an `ExceptionInInitializerError` with `null` as its detail message string and with no saved throwable object.
   */
  public ExceptionInInitializerError();

  /**
   * Constructs a new `ExceptionInInitializerError` class by saving a reference to the `Throwable` object thrown for later retrieval by the `#getException()` method.
   * @param thrown The exception thrown
   */
  public ExceptionInInitializerError(Throwable thrown);

  /**
   * Constructs an `ExceptionInInitializerError` with the specified detail message string.
   * @param s the detail message
   */
  public ExceptionInInitializerError(String s);

  /**
   * Returns the exception that occurred during a static initialization that caused this error to be created.
   * @return the saved throwable object of this `ExceptionInInitializerError`, or `null` if this `ExceptionInInitializerError` has no saved throwable object.
   */
  public Throwable getException();
}
