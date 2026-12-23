import java.util.zip.Adler32;

/**
 * A class that can be used to compute the Adler-32 checksum of a data stream.
 */
public class Adler32 extends Checksum {

  /**
   * Creates a new Adler32 object.
   */
  public Adler32();

  /**
   * Updates the checksum with the specified byte (the low eight bits of the argument b).
   */
  public void update(int b);

  /**
   * Updates the checksum with the specified array of bytes.
   * @throws ArrayIndexOutOfBoundsException if `off` is negative, or `len` is negative, or `off+len` is negative or greater than the length of the array `b`.
   */
  public void update(byte[] b, int off, int len);

  /**
   * Updates the checksum with the bytes from the specified buffer.
   */
  public void update(ByteBuffer buffer);

  /**
   * Resets the checksum to initial value.
   */
  public void reset();

  /**
   * Returns the checksum value.
   */
  public long getValue();
}
