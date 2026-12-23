import java.io.SyncFailedException;

/**
 * Signals that a sync operation has failed.
 */
public class SyncFailedException extends IOException {

  /**
   * Constructs an SyncFailedException with a detail message.
   * @param desc a String describing the exception.
   */
  public SyncFailedException(String desc);
}
