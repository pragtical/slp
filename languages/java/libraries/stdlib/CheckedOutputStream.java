import java.util.zip.CheckedOutputStream;

/**
 * An output stream that also maintains a checksum of the data being written.
 */
public class CheckedOutputStream extends FilterOutputStream {

  /**
   * Creates an output stream with the specified Checksum.
   * @param out the output stream
   * @param cksum the checksum
   */
  public CheckedOutputStream(OutputStream out, Checksum cksum);

  /**
   * Writes a byte.
   * @param b the byte to be written
   * @throws IOException if an I/O error has occurred
   */
  public void write(int b);

  /**
   * Writes an array of bytes.
   * @param b the data to be written
   * @param off the start offset of the data
   * @param len the number of bytes to be written
   * @throws IOException if an I/O error has occurred
   */
  public void write(byte[] b, int off, int len);

  /**
   * Returns the Checksum for this output stream.
   * @return the Checksum
   */
  public Checksum getChecksum();
}
