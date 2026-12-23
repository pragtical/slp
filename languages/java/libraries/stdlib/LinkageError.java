/**
 * Subclasses of `LinkageError` indicate that a class has some dependency on another class; however, the latter class has incompatibly changed after the compilation of the former class.
 */
public class LinkageError extends Error {

  /**
   * Constructs a `LinkageError` with no detail message.
   */
  public LinkageError();

  /**
   * Constructs a `LinkageError` with the specified detail message.
   * @param s the detail message.
   */
  public LinkageError(String s);

  /**
   * Constructs a `LinkageError` with the specified detail message and cause.
   * @param s the detail message.
   * @param cause the cause, may be `null`
   */
  public LinkageError(String s, Throwable cause);
}
