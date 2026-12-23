/**
 * The `Throwable` class is the superclass of all errors and exceptions in the Java language.
 */
public class Throwable extends Serializable {

  /**
   * Constructs a new throwable with `null` as its detail message.
   */
  public Throwable();

  /**
   * Constructs a new throwable with the specified detail message.
   * @param message the detail message. The detail message is saved for later retrieval by the `#getMessage()` method.
   */
  public Throwable(String message);

  /**
   * Constructs a new throwable with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public Throwable(String message, Throwable cause);

  /**
   * Constructs a new throwable with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public Throwable(Throwable cause);

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();

  /**
   * Creates a localized description of this throwable.
   * @return The localized description of this throwable.
   */
  public String getLocalizedMessage();

  /**
   * Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
   * @return the cause of this throwable or `null` if the cause is nonexistent or unknown.
   */
  public Throwable getCause();

  /**
   * Initializes the cause of this throwable to the specified value.
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   * @return a reference to this `Throwable` instance.
   * @throws IllegalArgumentException if `cause` is this throwable. (A throwable cannot be its own cause.)
   * @throws IllegalStateException if this throwable was created with `#Throwable(Throwable)` or `#Throwable(String,Throwable)`, or this method has already been called on this throwable.
   */
  public Throwable initCause(Throwable cause);

  /**
   * Returns a short description of this throwable.
   * @return a string representation of this throwable.
   */
  public String toString();

  /**
   * Prints this throwable and its backtrace to the standard error stream.
   */
  public void printStackTrace();

  /**
   * Prints this throwable and its backtrace to the specified print stream.
   * @param s `PrintStream` to use for output
   */
  public void printStackTrace(PrintStream s);

  /**
   * Prints this throwable and its backtrace to the specified print writer.
   * @param s `PrintWriter` to use for output
   */
  public void printStackTrace(PrintWriter s);

  /**
   * Fills in the execution stack trace.
   * @return a reference to this `Throwable` instance.
   */
  public Throwable fillInStackTrace();

  /**
   * Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
   * @return an array of stack trace elements representing the stack trace pertaining to this throwable.
   */
  public StackTraceElement[] getStackTrace();

  /**
   * Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
   * @param stackTrace the stack trace elements to be associated with this `Throwable`. The specified array is copied by this call; changes in the specified array after the method invocation returns will have no effect on this `Throwable`'s stack trace.
   * @throws NullPointerException if `stackTrace` is `null` or if any of the elements of `stackTrace` are `null`
   */
  public void setStackTrace(StackTraceElement[] stackTrace);

  /**
   * Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
   * @param exception the exception to be added to the list of suppressed exceptions
   * @throws IllegalArgumentException if `exception` is this throwable; a throwable cannot suppress itself.
   * @throws NullPointerException if `exception` is `null`
   */
  public void addSuppressed(Throwable exception);

  /**
   * Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
   * @return an array containing all of the exceptions that were suppressed to deliver this exception.
   */
  public Throwable[] getSuppressed();
}
