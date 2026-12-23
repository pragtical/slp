import javax.crypto.CipherInputStream;

/**
 * A `CipherInputStream` is composed of an `InputStream` and a `Cipher` object so that read() methods return data that are read in from the underlying `InputStream` but have been additionally processed by the `Cipher` object.
 */
public class CipherInputStream extends FilterInputStream {

  /**
   * Constructs a `CipherInputStream` from an `InputStream` and a `Cipher` object.
   * @param is the to-be-processed input stream
   * @param c an initialized `Cipher` object
   */
  public CipherInputStream(InputStream is, Cipher c);

  /**
   * Reads the next byte of data from this input stream.
   * @return the next byte of data, or `-1` if the end of the stream is reached.
   * @throws IOException if an I/O error occurs.
   */
  public int read();

  /**
   * Reads up to `b.length` bytes of data from this input stream into an array of bytes.
   * @param b the buffer into which the data is read.
   * @return the total number of bytes read into the buffer, or `-1` is there is no more data because the end of the stream has been reached.
   * @throws IOException if an I/O error occurs.
   */
  public int read(byte[] b);

  /**
   * Reads up to `len` bytes of data from this input stream into an array of bytes.
   * @param b the buffer into which the data is read.
   * @param off the start offset in the destination array `buf`
   * @param len the maximum number of bytes read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the stream has been reached.
   * @throws IOException if an I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

  /**
   * Skips `n` bytes of input from the bytes that can be read from this input stream without blocking.
   * @param n the number of bytes to be skipped.
   * @return the actual number of bytes skipped.
   * @throws IOException if an I/O error occurs.
   */
  public long skip(long n);

  /**
   * Returns the number of bytes that can be read from this input stream without blocking.
   * @return the number of bytes that can be read from this input stream without blocking.
   * @throws IOException if an I/O error occurs.
   */
  public int available();

  /**
   * Closes this input stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();

  /**
   * Tests if this input stream supports the `mark` and `reset` methods, which it does not.
   * @return `false`, since this class does not support the `mark` and `reset` methods.
   */
  public boolean markSupported();
}
