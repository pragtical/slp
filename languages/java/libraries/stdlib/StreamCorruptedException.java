import java.io.StreamCorruptedException;

/**
 * Thrown when control information that was read from an object stream violates internal consistency checks.
 */
public class StreamCorruptedException extends ObjectStreamException {

  /**
   * Create a StreamCorruptedException and list a reason why thrown.
   * @param reason String describing the reason for the exception.
   */
  public StreamCorruptedException(String reason);

  /**
   * Create a StreamCorruptedException and list no reason why thrown.
   */
  public StreamCorruptedException();
}
