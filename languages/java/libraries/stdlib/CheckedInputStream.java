import java.util.zip.CheckedInputStream;

/**
 * An input stream that also maintains a checksum of the data being read.
 */
public class CheckedInputStream extends FilterInputStream {

  /**
   * Creates an input stream using the specified Checksum.
   * @param in the input stream
   * @param cksum the Checksum
   */
  public CheckedInputStream(InputStream in, Checksum cksum);

  /**
   * Reads a byte.
   * @return the byte read, or -1 if the end of the stream is reached.
   * @throws IOException if an I/O error has occurred
   */
  public int read();

  /**
   * Reads into an array of bytes.
   * @param buf the buffer into which the data is read
   * @param off the start offset in the destination array `b`
   * @param len the maximum number of bytes read
   * @return the actual number of bytes read, or -1 if the end of the stream is reached.
   * @throws NullPointerException If `buf` is `null`.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `buf.length - off`
   * @throws IOException if an I/O error has occurred
   */
  public int read(byte[] buf, int off, int len);

  /**
   * Skips specified number of bytes of input.
   * @param n the number of bytes to skip
   * @return the actual number of bytes skipped
   * @throws IOException if an I/O error has occurred
   */
  public long skip(long n);

  /**
   * Returns the Checksum for this input stream.
   * @return the Checksum value
   */
  public Checksum getChecksum();
}
