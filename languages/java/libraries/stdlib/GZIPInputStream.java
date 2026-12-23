import java.util.zip.GZIPInputStream;

/**
 * This class implements a stream filter for decompressing GZIP file format data.
 */
public class GZIPInputStream extends InflaterInputStream {

  /**
   * GZIP header magic number.
   */
  public static final int GZIP_MAGIC;

  /**
   * Creates a new input stream with the specified buffer size.
   * @param in the input stream
   * @param size the input buffer size
   * @throws ZipException if a GZIP format error has occurred or the compression method used is unsupported
   * @throws NullPointerException if `in` is null
   * @throws IOException if an I/O error occurs when reading the member header from the underlying stream
   * @throws IllegalArgumentException if `size <= 0`
   */
  public GZIPInputStream(InputStream in, int size);

  /**
   * Creates a new input stream with a default buffer size.
   * @param in the input stream
   * @throws ZipException if a GZIP format error has occurred or the compression method used is unsupported
   * @throws NullPointerException if `in` is null
   * @throws IOException if an I/O error occurs when reading the member header from the underlying stream
   */
  public GZIPInputStream(InputStream in);

  /**
   * Reads decompressed data into an array of bytes, returning the number of decompressed bytes.
   * @param buf the buffer into which the data is read
   * @param off the start offset in the destination array `buf`
   * @param len the maximum number of bytes to read into `buf`
   * @return the actual number of bytes decompressed from a GZIP member, or -1 if the end-of-stream is reached
   * @throws NullPointerException If `buf` is `null`.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `buf.length - off`
   * @throws ZipException if the compressed input data is corrupt.
   * @throws IOException if the stream is closed or an I/O error has occurred.
   */
  public int read(byte[] buf, int off, int len);

  /**
   * Closes this input stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error has occurred
   */
  public void close();
}
