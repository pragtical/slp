import java.io.FileInputStream;

/**
 * A `FileInputStream` obtains input bytes from a file in a file system.
 */
public class FileInputStream extends InputStream {

  /**
   * Creates a `FileInputStream` to read from an existing file named by the path name `name`.
   * @param name the system-dependent file name.
   * @throws FileNotFoundException if the file does not exist, is a directory rather than a regular file, or for some other reason cannot be opened for reading.
   */
  public FileInputStream(String name);

  /**
   * Creates a `FileInputStream` to read from an existing file represented by the `File` object `file`.
   * @param file the file to be opened for reading.
   * @throws FileNotFoundException if the file does not exist, is a directory rather than a regular file, or for some other reason cannot be opened for reading.
   */
  public FileInputStream(File file);

  /**
   * Creates a `FileInputStream` by using the file descriptor `fdObj`, which represents an existing connection to an actual file in the file system.
   * @param fdObj the file descriptor to be opened for reading.
   */
  public FileInputStream(FileDescriptor fdObj);

  /**
   * Reads a byte of data from this input stream.
   * @return the next byte of data, or `-1` if the end of the file is reached.
   */
  public int read();

  /**
   * Reads up to `b.length` bytes of data from this input stream into an array of bytes.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the file has been reached.
   * @throws IOException if an I/O error occurs.
   */
  public int read(byte[] b);

  /**
   * Reads up to `len` bytes of data from this input stream into an array of bytes.
   * @throws IOException if an I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

  /**
   * Reads all remaining bytes from the input stream.
   * @return a byte array containing the bytes read from this input stream
   * @throws IOException if an I/O error occurs
   * @throws OutOfMemoryError if an array of the required size cannot be allocated.
   */
  public byte[] readAllBytes();

  /**
   * Reads up to a specified number of bytes from the input stream.
   * @param len the maximum number of bytes to read
   * @return a byte array containing the bytes read from this input stream
   * @throws IllegalArgumentException if `length` is negative
   * @throws IOException if an I/O error occurs
   * @throws OutOfMemoryError if an array of the required size cannot be allocated.
   */
  public byte[] readNBytes(int len);

  /**
   * Reads all bytes from this input stream and writes the bytes to the given output stream in the order that they are read.
   * @param out the output stream, non-null
   * @return the number of bytes transferred
   * @throws IOException if an I/O error occurs when reading or writing
   * @throws NullPointerException if `out` is `null`
   */
  public long transferTo(OutputStream out);

  /**
   * Skips over and discards `n` bytes of data from the input stream.
   * @return the actual number of bytes skipped.
   * @throws IOException if n is negative, if the stream does not support seek, or if an I/O error occurs.
   */
  public long skip(long n);

  /**
   * Returns an estimate of the number of remaining bytes that can be read (or skipped over) from this input stream without blocking by the next invocation of a method for this input stream.
   * @return an estimate of the number of remaining bytes that can be read (or skipped over) from this input stream without blocking.
   * @throws IOException if this file input stream has been closed by calling `close` or an I/O error occurs.
   */
  public int available();

  /**
   * Closes this file input stream and releases any system resources associated with the stream.
   */
  public void close();

  /**
   * Returns the `FileDescriptor` object that represents the connection to the actual file in the file system being used by this `FileInputStream`.
   * @return the file descriptor object associated with this stream.
   * @throws IOException if an I/O error occurs.
   */
  public FileDescriptor getFD();

  /**
   * Returns the unique `FileChannel` object associated with this file input stream.
   * @return the file channel associated with this file input stream
   */
  public FileChannel getChannel();
}
