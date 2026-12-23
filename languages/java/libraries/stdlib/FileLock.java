import java.nio.channels.FileLock;

/**
 * A token representing a lock on a region of a file.
 */
public class FileLock extends AutoCloseable {

  /**
   * Returns the file channel upon whose file this lock was acquired.
   * @return The file channel, or `null` if the file lock was not acquired by a file channel.
   */
  public FileChannel channel();

  /**
   * Returns the channel upon whose file this lock was acquired.
   * @return The channel upon whose file this lock was acquired.
   */
  public Channel acquiredBy();

  /**
   * Returns the position within the file of the first byte of the locked region.
   * @return The position
   */
  public long position();

  /**
   * Returns the size of the locked region in bytes.
   * @return The size of the locked region
   */
  public long size();

  /**
   * Tells whether this lock is shared.
   * @return `true` if lock is shared, `false` if it is exclusive
   */
  public boolean isShared();

  /**
   * Tells whether or not this lock overlaps the given lock range.
   * @param position The starting position of the lock range
   * @param size The size of the lock range
   * @return `true` if this lock and the given lock range overlap by at least one byte; `false` if `size` is negative or the lock range does not overlap this lock
   */
  public boolean overlaps(long position, long size);

  /**
   * Tells whether or not this lock is valid.
   * @return `true` if, and only if, this lock is valid
   */
  public boolean isValid();

  /**
   * Releases this lock.
   * @throws ClosedChannelException If the channel that was used to acquire this lock is no longer open
   * @throws IOException If an I/O error occurs
   */
  public void release();

  /**
   * This method invokes the `#release` method.
   */
  public void close();

  /**
   * Returns a string describing the range, type, and validity of this lock.
   * @return A descriptive string
   */
  public String toString();
}
