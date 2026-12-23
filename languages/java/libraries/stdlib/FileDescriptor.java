import java.io.FileDescriptor;

/**
 * Instances of the file descriptor class serve as an opaque handle to the underlying machine-specific structure representing an open file, an open socket, or another source or sink of bytes.
 */
public class FileDescriptor {

  /**
   * Constructs an (invalid) FileDescriptor object.
   */
  public FileDescriptor();

  /**
   * A handle to the standard input stream.
   */
  public static final FileDescriptor in;

  /**
   * A handle to the standard output stream.
   */
  public static final FileDescriptor out;

  /**
   * A handle to the standard error stream.
   */
  public static final FileDescriptor err;

  /**
   * Tests if this file descriptor object is valid.
   * @return `true` if the file descriptor object represents a valid, open file, socket, or other active I/O connection; `false` otherwise.
   */
  public boolean valid();

  /**
   * Force all system buffers to synchronize with the underlying device.
   * @throws SyncFailedException Thrown when the buffers cannot be flushed, or because the system cannot guarantee that all the buffers have been synchronized with physical media.
   */
  public void sync();
}
