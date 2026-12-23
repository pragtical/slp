import java.util.zip.Checksum;

/**
 * An interface representing a data checksum.
 */
public interface Checksum {

  /**
   * Updates the current checksum with the specified byte.
   * @param b the byte to update the checksum with
   */
  public void update(int b);

  /**
   * Updates the current checksum with the specified array of bytes.
   * @param b the array of bytes to update the checksum with
   * @throws NullPointerException if `b` is `null`
   */
  public void update(byte[] b);

  /**
   * Updates the current checksum with the specified array of bytes.
   * @param b the byte array to update the checksum with
   * @param off the start offset of the data
   * @param len the number of bytes to use for the update
   */
  public void update(byte[] b, int off, int len);

  /**
   * Updates the current checksum with the bytes from the specified buffer.
   * @param buffer the ByteBuffer to update the checksum with
   * @throws NullPointerException if `buffer` is `null`
   */
  public void update(ByteBuffer buffer);

  /**
   * Returns the current checksum value.
   * @return the current checksum value
   */
  public long getValue();

  /**
   * Resets the checksum to its initial value.
   */
  public void reset();
}
