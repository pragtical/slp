import java.io.StringBufferInputStream;

/**
 * This class allows an application to create an input stream in which the bytes read are supplied by the contents of a string.
 */
public class StringBufferInputStream extends InputStream {

  /**
   * Creates a string input stream to read data from the specified string.
   * @param s the underlying input buffer.
   */
  public StringBufferInputStream(String s);

  /**
   * Reads the next byte of data from this input stream.
   */
  public int read();

  /**
   * Reads up to `len` bytes of data from this input stream into an array of bytes.
   */
  public int read(byte[] b, int off, int len);

  /**
   * Skips `n` bytes of input from this input stream.
   * @return the actual number of bytes skipped.
   */
  public long skip(long n);

  /**
   * Returns the number of bytes that can be read from the input stream without blocking.
   * @return the value of `count - pos`, which is the number of bytes remaining to be read from the input buffer.
   */
  public int available();

  /**
   * Resets the input stream to begin reading from the first character of this input stream's underlying buffer.
   */
  public void reset();
}
