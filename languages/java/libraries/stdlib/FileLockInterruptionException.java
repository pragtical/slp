import java.nio.channels.FileLockInterruptionException;

/**
 * Checked exception received by a thread when another thread interrupts it while it is waiting to acquire a file lock.
 */
public class FileLockInterruptionException extends IOException {

  /**
   * Constructs an instance of this class.
   */
  public FileLockInterruptionException();
}
