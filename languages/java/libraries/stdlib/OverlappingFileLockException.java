import java.nio.channels.OverlappingFileLockException;

/**
 * Unchecked exception thrown when an attempt is made to acquire a lock on a region of a file that overlaps a region already locked by the same Java virtual machine, or when another thread is already waiting to lock an overlapping region of the same file.
 */
public class OverlappingFileLockException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public OverlappingFileLockException();
}
