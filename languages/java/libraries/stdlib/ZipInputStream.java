import java.util.zip.ZipInputStream;

/**
 * An input stream for reading compressed and uncompressed `ZIP file entries` from a stream of bytes in the ZIP file format.
 */
public class ZipInputStream extends InflaterInputStream, ZipConstants {

  /**
   * Creates a new ZIP input stream.
   * @param in the actual input stream
   */
  public ZipInputStream(InputStream in);

  /**
   * Creates a new ZIP input stream.
   * @param in the actual input stream
   * @param charset The `charset` to be used to decode the ZIP entry name (ignored if the language encoding bit of the ZIP entry's general purpose bit flag is set).
   */
  public ZipInputStream(InputStream in, Charset charset);

  /**
   * Reads the next ZIP file entry and positions the stream at the beginning of the entry data.
   * @return the next ZIP file entry, or null if there are no more entries
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public ZipEntry getNextEntry();

  /**
   * Closes the current ZIP entry and positions the stream for reading the next entry.
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public void closeEntry();

  /**
   * Returns 0 when end of stream is detected for the current ZIP entry or `#closeEntry()` has been called on the current ZIP entry, otherwise returns 1.
   * @return 0 when end of stream is detected for the current ZIP entry or `#closeEntry()` has been called on the current ZIP entry, otherwise 1.
   * @throws IOException if an I/O error occurs.
   */
  public int available();

  /**
   * Reads the next byte of data from the input stream for the current ZIP entry.
   * @return the byte read, or -1 if the end of the stream is reached
   * @throws IOException if an I/O error has occurred
   */
  public int read();

  /**
   * Reads all remaining bytes from the input stream for the current ZIP entry.
   */
  public byte[] readAllBytes();

  /**
   * Reads up to a specified number of bytes from the input stream for the current ZIP entry.
   */
  public byte[] readNBytes(int len);

  /**
   * Reads the requested number of bytes from the input stream into the given byte array for the current ZIP entry returning the number of inflated bytes.
   */
  public int readNBytes(byte[] b, int off, int len);

  /**
   * Skips over and discards exactly `n` bytes of data from this input stream for the current ZIP entry.
   */
  public void skipNBytes(long n);

  /**
   * Reads all bytes from this input stream for the current ZIP entry and writes the bytes to the given output stream in the order that they are read.
   */
  public long transferTo(OutputStream out);

  /**
   * Reads the requested number of bytes from the input stream into the given byte array for the current ZIP entry returning the number of inflated bytes.
   * @param b the buffer into which the data is read
   * @param off the start offset in the destination array `b`
   * @param len the maximum number of bytes read
   * @return the actual number of bytes read, or -1 if the end of the entry is reached
   * @throws IndexOutOfBoundsException if `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public int read(byte[] b, int off, int len);

  /**
   * Skips over and discards `n` bytes of data from this input stream for the current ZIP entry.
   * @param n the number of bytes to skip
   * @return the actual number of bytes skipped
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O error has occurred
   * @throws IllegalArgumentException if `n < 0`
   */
  public long skip(long n);

  /**
   * Closes this input stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error has occurred
   */
  public void close();
}
