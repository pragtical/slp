import java.io.InputStream;

/**
 * This abstract class is the superclass of all classes representing an input stream of bytes.
 */
public class InputStream extends Closeable {

  /**
   * Returns a new `InputStream` that reads no bytes.
   * @return an `InputStream` which contains no bytes
   */
  public static InputStream nullInputStream();

  /**
   * Reads the next byte of data from the input stream.
   * @return the next byte of data, or `-1` if the end of the stream is reached.
   * @throws IOException if an I/O error occurs.
   */
  public int read();

  /**
   * Reads some number of bytes from the input stream and stores them into the buffer array `b`.
   * @param b the buffer into which the data is read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the stream has been reached.
   * @throws IOException If the first byte cannot be read for any reason other than the end of the file, if the input stream has been closed, or if some other I/O error occurs.
   * @throws NullPointerException if `b` is `null`.
   */
  public int read(byte[] b);

  /**
   * Reads up to `len` bytes of data from the input stream into an array of bytes.
   * @param b the buffer into which the data is read.
   * @param off the start offset in array `b` at which the data is written.
   * @param len the maximum number of bytes to read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the stream has been reached.
   * @throws IOException If the first byte cannot be read for any reason other than end of file, or if the input stream has been closed, or if some other I/O error occurs.
   * @throws NullPointerException If `b` is `null`.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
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
   * Reads the requested number of bytes from the input stream into the given byte array.
   * @param b the byte array into which the data is read
   * @param off the start offset in `b` at which the data is written
   * @param len the maximum number of bytes to read
   * @return the actual number of bytes read into the buffer
   * @throws IOException if an I/O error occurs
   * @throws NullPointerException if `b` is `null`
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   */
  public int readNBytes(byte[] b, int off, int len);

  /**
   * Skips over and discards `n` bytes of data from this input stream.
   * @param n the number of bytes to be skipped.
   * @return the actual number of bytes skipped which might be zero.
   * @throws IOException if an I/O error occurs.
   */
  public long skip(long n);

  /**
   * Skips over and discards exactly `n` bytes of data from this input stream.
   * @param n the number of bytes to be skipped.
   * @throws EOFException if end of stream is encountered before the stream can be positioned `n` bytes beyond its position when this method was invoked.
   * @throws IOException if the stream cannot be positioned properly or if an I/O error occurs.
   */
  public void skipNBytes(long n);

  /**
   * Returns an estimate of the number of bytes that can be read (or skipped over) from this input stream without blocking, which may be 0, or 0 when end of stream is detected.
   * @return an estimate of the number of bytes that can be read (or skipped over) from this input stream without blocking or `0` when it reaches the end of the input stream.
   * @throws IOException if an I/O error occurs.
   */
  public int available();

  /**
   * Closes this input stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();

  /**
   * Marks the current position in this input stream.
   * @param readlimit the maximum limit of bytes that can be read before the mark position becomes invalid.
   */
  public void mark(int readlimit);

  /**
   * Repositions this stream to the position at the time the `mark` method was last called on this input stream.
   * @throws IOException if this stream has not been marked or if the mark has been invalidated.
   */
  public void reset();

  /**
   * Tests if this input stream supports the `mark` and `reset` methods.
   * @return `true` if this stream instance supports the mark and reset methods; `false` otherwise.
   */
  public boolean markSupported();

  /**
   * Reads all bytes from this input stream and writes the bytes to the given output stream in the order that they are read.
   * @param out the output stream, non-null
   * @return the number of bytes transferred
   * @throws IOException if an I/O error occurs when reading or writing
   * @throws NullPointerException if `out` is `null`
   */
  public long transferTo(OutputStream out);
}
