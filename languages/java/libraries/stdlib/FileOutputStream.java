import java.io.FileOutputStream;

/**
 * A file output stream is an output stream for writing data to a `File` or to a `FileDescriptor`.
 */
public class FileOutputStream extends OutputStream {

  /**
   * Creates a file output stream to write to the file with the specified name.
   * @param name the system-dependent filename
   * @throws FileNotFoundException if the file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileOutputStream(String name);

  /**
   * Creates a file output stream to write to the file with the specified name.
   * @param name the system-dependent file name
   * @param append if `true`, then bytes will be written to the end of the file rather than the beginning
   * @throws FileNotFoundException if the file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason.
   */
  public FileOutputStream(String name, boolean append);

  /**
   * Creates a file output stream to write to the file represented by the specified `File` object.
   * @param file the file to be opened for writing.
   * @throws FileNotFoundException if the file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileOutputStream(File file);

  /**
   * Creates a file output stream to write to the file represented by the specified `File` object.
   * @param file the file to be opened for writing.
   * @param append if `true`, then bytes will be written to the end of the file rather than the beginning
   * @throws FileNotFoundException if the file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileOutputStream(File file, boolean append);

  /**
   * Creates a file output stream to write to the specified file descriptor, which represents an existing connection to an actual file in the file system.
   * @param fdObj the file descriptor to be opened for writing
   */
  public FileOutputStream(FileDescriptor fdObj);

  /**
   * Writes the specified byte to this file output stream.
   * @param b the byte to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void write(int b);

  /**
   * Writes `b.length` bytes from the specified byte array to this file output stream.
   */
  public void write(byte[] b);

  /**
   * Writes `len` bytes from the specified byte array starting at offset `off` to this file output stream.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b, int off, int len);

  /**
   * Closes this file output stream and releases any system resources associated with this stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();

  /**
   * Returns the file descriptor associated with this stream.
   * @return the `FileDescriptor` object that represents the connection to the file in the file system being used by this `FileOutputStream` object.
   * @throws IOException if an I/O error occurs.
   */
  public FileDescriptor getFD();

  /**
   * Returns the unique `FileChannel` object associated with this file output stream.
   * @return the file channel associated with this file output stream
   */
  public FileChannel getChannel();
}
