import java.io.ObjectOutput;

/**
 * ObjectOutput extends the DataOutput interface to include writing of objects.
 */
public interface ObjectOutput extends DataOutput, AutoCloseable {

  /**
   * Write an object to the underlying storage or stream.
   * @param obj the object to be written
   * @throws IOException Any of the usual Input/Output related exceptions.
   */
  public void writeObject(Object obj);

  /**
   * Writes a byte.
   * @param b the byte
   * @throws IOException If an I/O error has occurred.
   */
  public void write(int b);

  /**
   * Writes an array of bytes.
   * @param b the data to be written
   * @throws IOException If an I/O error has occurred.
   */
  public void write(byte[] b);

  /**
   * Writes a sub array of bytes.
   * @param b the data to be written
   * @param off the start offset in the data
   * @param len the number of bytes that are written
   * @throws IOException If an I/O error has occurred.
   */
  public void write(byte[] b, int off, int len);

  /**
   * Flushes the stream.
   * @throws IOException If an I/O error has occurred.
   */
  public void flush();

  /**
   * Closes the stream.
   * @throws IOException If an I/O error has occurred.
   */
  public void close();
}
