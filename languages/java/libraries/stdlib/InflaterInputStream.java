import java.util.zip.InflaterInputStream;

/**
 * This class implements a stream filter for uncompressing data in the "deflate" compression format.
 */
public class InflaterInputStream extends FilterInputStream {

  /**
   * Creates a new input stream with the specified decompressor and buffer size.
   * @param in the input stream
   * @param inf the decompressor ("inflater")
   * @param size the input buffer size
   * @throws IllegalArgumentException if `size <= 0`
   */
  public InflaterInputStream(InputStream in, Inflater inf, int size);

  /**
   * Creates a new input stream with the specified decompressor and a default buffer size.
   * @param in the input stream
   * @param inf the decompressor ("inflater")
   */
  public InflaterInputStream(InputStream in, Inflater inf);

  /**
   * Creates a new input stream and decompressor with a default buffer size.
   * @param in the input stream
   */
  public InflaterInputStream(InputStream in);

  /**
   * Reads a byte of uncompressed data.
   * @return the byte read, or -1 if end of compressed input is reached
   * @throws IOException if an I/O error has occurred
   */
  public int read();

  /**
   * Reads uncompressed data into an array of bytes, returning the number of inflated bytes.
   * @param b the buffer into which the data is read
   * @param off the start offset in the destination array `b`
   * @param len the maximum number of bytes read
   * @return the actual number of bytes inflated, or -1 if the end of the compressed input is reached or a preset dictionary is needed
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public int read(byte[] b, int off, int len);

  /**
   * Returns 0 after EOF has been reached, otherwise always return 1.
   * @return 1 before EOF and 0 after EOF.
   * @throws IOException if an I/O error occurs.
   */
  public int available();

  /**
   * Skips specified number of bytes of uncompressed data.
   * @param n the number of bytes to skip. If `n` is zero then no bytes are skipped.
   * @return the actual number of bytes skipped, which might be zero
   * @throws IOException if an I/O error occurs or if this stream is already closed
   * @throws IllegalArgumentException if `n < 0`
   */
  public long skip(long n);

  /**
   * Closes this input stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error has occurred
   */
  public void close();

  /**
   * Tests if this input stream supports the `mark` and `reset` methods.
   * @return a `boolean` indicating if this stream type supports the `mark` and `reset` methods.
   */
  public boolean markSupported();

  /**
   * Marks the current position in this input stream.
   * @param readlimit the maximum limit of bytes that can be read before the mark position becomes invalid.
   */
  public void mark(int readlimit);

  /**
   * Repositions this stream to the position at the time the `mark` method was last called on this input stream.
   * @throws IOException if this method is invoked.
   */
  public void reset();
}
