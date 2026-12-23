import java.nio.channels.InterruptedByTimeoutException;

/**
 * Checked exception received by a thread when a timeout elapses before an asynchronous operation completes.
 */
public class InterruptedByTimeoutException extends IOException {

  /**
   * Constructs an instance of this class.
   */
  public InterruptedByTimeoutException();
}
