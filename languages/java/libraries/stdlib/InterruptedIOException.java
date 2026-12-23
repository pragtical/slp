import java.io.InterruptedIOException;

/**
 * Signals that an I/O operation has been interrupted.
 */
public class InterruptedIOException extends IOException {

  /**
   * Constructs an `InterruptedIOException` with `null` as its error detail message.
   */
  public InterruptedIOException();

  /**
   * Constructs an `InterruptedIOException` with the specified detail message.
   * @param s the detail message.
   */
  public InterruptedIOException(String s);

  /**
   * Reports how many bytes had been transferred as part of the I/O operation before it was interrupted.
   */
  public int bytesTransferred;
}
