import java.io.EOFException;

/**
 * Signals that an end of file or end of stream has been reached unexpectedly during input.
 */
public class EOFException extends IOException {

  /**
   * Constructs an `EOFException` with `null` as its error detail message.
   */
  public EOFException();

  /**
   * Constructs an `EOFException` with the specified detail message.
   * @param s the detail message.
   */
  public EOFException(String s);
}
