import java.util.zip.CRC32C;

/**
 * A class that can be used to compute the CRC-32C of a data stream.
 */
public class CRC32C extends Checksum {

  /**
   * Creates a new CRC32C object.
   */
  public CRC32C();

  /**
   * Updates the CRC-32C checksum with the specified byte (the low eight bits of the argument b).
   */
  public void update(int b);

  /**
   * Updates the CRC-32C checksum with the specified array of bytes.
   * @throws ArrayIndexOutOfBoundsException if `off` is negative, or `len` is negative, or `off+len` is negative or greater than the length of the array `b`.
   */
  public void update(byte[] b, int off, int len);

  /**
   * Updates the CRC-32C checksum with the bytes from the specified buffer.
   */
  public void update(ByteBuffer buffer);

  /**
   * Resets CRC-32C to initial value.
   */
  public void reset();

  /**
   * Returns CRC-32C value.
   */
  public long getValue();
}
