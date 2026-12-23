import java.util.zip.CRC32;

/**
 * A class that can be used to compute the CRC-32 of a data stream.
 */
public class CRC32 extends Checksum {

  /**
   * Creates a new CRC32 object.
   */
  public CRC32();

  /**
   * Updates the CRC-32 checksum with the specified byte (the low eight bits of the argument b).
   */
  public void update(int b);

  /**
   * Updates the CRC-32 checksum with the specified array of bytes.
   * @throws ArrayIndexOutOfBoundsException if `off` is negative, or `len` is negative, or `off+len` is negative or greater than the length of the array `b`.
   */
  public void update(byte[] b, int off, int len);

  /**
   * Updates the CRC-32 checksum with the bytes from the specified buffer.
   */
  public void update(ByteBuffer buffer);

  /**
   * Resets CRC-32 to initial value.
   */
  public void reset();

  /**
   * Returns CRC-32 value.
   */
  public long getValue();
}
