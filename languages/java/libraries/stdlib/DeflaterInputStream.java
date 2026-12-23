import java.util.zip.DeflaterInputStream;

/**
 * Implements an input stream filter for compressing data in the "deflate" compression format.
 */
public class DeflaterInputStream extends FilterInputStream {

  /**
   * Creates a new input stream and compressor with the default compression level and a default buffer size.
   * @param in input stream to read the uncompressed data to
   * @throws NullPointerException if `in` is null
   */
  public DeflaterInputStream(InputStream in);

  /**
   * Creates a new input stream with the specified compressor and a default buffer size.
   * @param in input stream to read the uncompressed data to
   * @param defl compressor ("deflater") for this stream
   * @throws NullPointerException if `in` or `defl` is null
   */
  public DeflaterInputStream(InputStream in, Deflater defl);

  /**
   * Creates a new input stream with the specified compressor and buffer size.
   * @param in input stream to read the uncompressed data to
   * @param defl compressor ("deflater") for this stream
   * @param bufLen compression buffer size
   * @throws IllegalArgumentException if `bufLen <= 0`
   * @throws NullPointerException if `in` or `defl` is null
   */
  public DeflaterInputStream(InputStream in, Deflater defl, int bufLen);

  /**
   * Closes this input stream and its underlying input stream, discarding any pending uncompressed data.
   * @throws IOException if an I/O error occurs
   */
  public void close();

  /**
   * Reads a single byte of compressed data from the input stream.
   * @return a single byte of compressed data, or -1 if the end of the uncompressed input stream is reached
   * @throws IOException if an I/O error occurs or if this stream is already closed
   */
  public int read();

  /**
   * Reads compressed data into a byte array.
   * @param b buffer into which the data is read
   * @param off starting offset of the data within `b`
   * @param len maximum number of compressed bytes to read into `b`
   * @return the actual number of bytes read, or -1 if the end of the uncompressed input stream is reached
   * @throws NullPointerException if `b` is null
   * @throws IndexOutOfBoundsException if `len > b.length - off`
   * @throws IOException if an I/O error occurs or if this input stream is already closed
   */
  public int read(byte[] b, int off, int len);

  /**
   * Skips over and discards data from the input stream.
   * @param n number of bytes to be skipped. If `n` is zero then no bytes are skipped.
   * @return the actual number of bytes skipped, which might be zero
   * @throws IOException if an I/O error occurs or if this stream is already closed
   * @throws IllegalArgumentException if `n < 0`
   */
  public long skip(long n);

  /**
   * Returns 0 after EOF has been reached, otherwise always return 1.
   * @return zero after the end of the underlying input stream has been reached, otherwise always returns 1
   * @throws IOException if an I/O error occurs or if this stream is already closed
   */
  public int available();

  /**
   * Always returns `false` because this input stream does not support the `mark()` and `reset()` methods.
   * @return false, always
   */
  public boolean markSupported();

  /**
   * This operation is not supported.
   * @param limit maximum bytes that can be read before invalidating the position marker
   */
  public void mark(int limit);

  /**
   * This operation is not supported.
   * @throws IOException always thrown
   */
  public void reset();
}
