/**
 * Thrown to indicate that a method has been called on the wrong thread.
 */
public class WrongThreadException extends RuntimeException {

  /**
   * Constructs a WrongThreadException with no detail message.
   */
  public WrongThreadException();

  /**
   * Constructs a WrongThreadException with the given detail message.
   * @param s the String that contains a detailed message, can be null
   */
  public WrongThreadException(String s);

  /**
   * Constructs a WrongThreadException with the given detail message and cause.
   * @param message the detail message, can be null
   * @param cause the cause, can be null
   */
  public WrongThreadException(String message, Throwable cause);

  /**
   * Constructs a WrongThreadException with the given cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause, can be null
   */
  public WrongThreadException(Throwable cause);
}
