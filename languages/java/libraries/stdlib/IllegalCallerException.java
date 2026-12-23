/**
 * Thrown to indicate that a method has been called by an inappropriate caller.
 */
public class IllegalCallerException extends RuntimeException {

  /**
   * Constructs an IllegalCallerException with no detail message.
   */
  public IllegalCallerException();

  /**
   * Constructs an IllegalCallerException with the specified detail message.
   * @param s the String that contains a detailed message (can be null)
   */
  public IllegalCallerException(String s);

  /**
   * Constructs a new exception with the specified detail message and cause.
   * @param message the detail message (can be null)
   * @param cause the cause (can be null)
   */
  public IllegalCallerException(String message, Throwable cause);

  /**
   * Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (can be null)
   */
  public IllegalCallerException(Throwable cause);
}
