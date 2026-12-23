import java.util.zip.GZIPOutputStream;

/**
 * This class implements a stream filter for writing compressed data in the GZIP file format.
 */
public class GZIPOutputStream extends DeflaterOutputStream {

  /**
   * Creates a new output stream with the specified buffer size.
   * @param out the output stream
   * @param size the output buffer size
   * @throws IOException If an I/O error has occurred.
   * @throws IllegalArgumentException if `size <= 0`
   */
  public GZIPOutputStream(OutputStream out, int size);

  /**
   * Creates a new output stream with the specified buffer size and flush mode.
   * @param out the output stream
   * @param size the output buffer size
   * @param syncFlush if `true` invocation of the inherited `flush()` method of this instance flushes the compressor with flush mode `Deflater#SYNC_FLUSH` before flushing the output stream, otherwise only flushes the output stream
   * @throws IOException If an I/O error has occurred.
   * @throws IllegalArgumentException if `size <= 0`
   */
  public GZIPOutputStream(OutputStream out, int size, boolean syncFlush);

  /**
   * Creates a new output stream with a default buffer size.
   * @param out the output stream
   * @throws IOException If an I/O error has occurred.
   */
  public GZIPOutputStream(OutputStream out);

  /**
   * Creates a new output stream with a default buffer size and the specified flush mode.
   * @param out the output stream
   * @param syncFlush if `true` invocation of the inherited `flush()` method of this instance flushes the compressor with flush mode `Deflater#SYNC_FLUSH` before flushing the output stream, otherwise only flushes the output stream
   * @throws IOException If an I/O error has occurred.
   */
  public GZIPOutputStream(OutputStream out, boolean syncFlush);

  /**
   * Writes array of bytes to the compressed output stream.
   * @param buf the data to be written
   * @param off the start offset of the data
   * @param len the length of the data
   * @throws IOException If an I/O error has occurred.
   */
  public void write(byte[] buf, int off, int len);

  /**
   * Finishes writing compressed data to the output stream without closing the underlying stream.
   * @throws IOException if an I/O error has occurred
   */
  public void finish();
}
