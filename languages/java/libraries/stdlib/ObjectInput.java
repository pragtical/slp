import java.io.ObjectInput;

/**
 * ObjectInput extends the DataInput interface to include the reading of objects.
 */
public interface ObjectInput extends DataInput, AutoCloseable {

  /**
   * Read and return an object.
   * @return the object read from the stream
   * @throws java.lang.ClassNotFoundException If the class of a serialized object cannot be found.
   * @throws IOException If any of the usual Input/Output related exceptions occur.
   */
  public Object readObject();

  /**
   * Reads a byte of data.
   * @return the byte read, or -1 if the end of the stream is reached.
   * @throws IOException If an I/O error has occurred.
   */
  public int read();

  /**
   * Reads into an array of bytes.
   * @param b the buffer into which the data is read
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the stream has been reached.
   * @throws IOException If an I/O error has occurred.
   */
  public int read(byte[] b);

  /**
   * Reads into an array of bytes.
   * @param b the buffer into which the data is read
   * @param off the start offset of the data
   * @param len the maximum number of bytes read
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the stream has been reached.
   * @throws IOException If an I/O error has occurred.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   */
  public int read(byte[] b, int off, int len);

  /**
   * Skips n bytes of input.
   * @param n the number of bytes to be skipped
   * @return the actual number of bytes skipped.
   * @throws IOException If an I/O error has occurred.
   */
  public long skip(long n);

  /**
   * Returns the number of bytes that can be read without blocking.
   * @return the number of available bytes.
   * @throws IOException If an I/O error has occurred.
   */
  public int available();

  /**
   * Closes the input stream.
   * @throws IOException If an I/O error has occurred.
   */
  public void close();
}
