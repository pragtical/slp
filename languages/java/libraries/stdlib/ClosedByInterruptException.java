import java.nio.channels.ClosedByInterruptException;

/**
 * Checked exception received by a thread when another thread interrupts it while it is blocked in an I/O operation upon a channel.
 */
public class ClosedByInterruptException extends AsynchronousCloseException {

  /**
   * Constructs an instance of this class.
   */
  public ClosedByInterruptException();
}
