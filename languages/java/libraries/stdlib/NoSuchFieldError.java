/**
 * Thrown if an application tries to access or modify a specified field of an object, and that object no longer has that field.
 */
public class NoSuchFieldError extends IncompatibleClassChangeError {

  /**
   * Constructs a `NoSuchFieldError` with no detail message.
   */
  public NoSuchFieldError();

  /**
   * Constructs a `NoSuchFieldError` with the specified detail message.
   * @param s the detail message.
   */
  public NoSuchFieldError(String s);
}
