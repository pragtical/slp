import java.util.zip.DeflaterOutputStream;

/**
 * This class implements an output stream filter for compressing data in the "deflate" compression format.
 */
public class DeflaterOutputStream extends FilterOutputStream {

  /**
   * Creates a new output stream with the specified compressor, buffer size and flush mode.
   * @param out the output stream
   * @param def the compressor ("deflater")
   * @param size the output buffer size
   * @param syncFlush if `true` the `#flush()` method of this instance flushes the compressor with flush mode `Deflater#SYNC_FLUSH` before flushing the output stream, otherwise only flushes the output stream
   * @throws IllegalArgumentException if `size <= 0`
   */
  public DeflaterOutputStream(OutputStream out, Deflater def, int size, boolean syncFlush);

  /**
   * Creates a new output stream with the specified compressor and buffer size.
   * @param out the output stream
   * @param def the compressor ("deflater")
   * @param size the output buffer size
   * @throws IllegalArgumentException if `size <= 0`
   */
  public DeflaterOutputStream(OutputStream out, Deflater def, int size);

  /**
   * Creates a new output stream with the specified compressor, flush mode and a default buffer size.
   * @param out the output stream
   * @param def the compressor ("deflater")
   * @param syncFlush if `true` the `#flush()` method of this instance flushes the compressor with flush mode `Deflater#SYNC_FLUSH` before flushing the output stream, otherwise only flushes the output stream
   */
  public DeflaterOutputStream(OutputStream out, Deflater def, boolean syncFlush);

  /**
   * Creates a new output stream with the specified compressor and a default buffer size.
   * @param out the output stream
   * @param def the compressor ("deflater")
   */
  public DeflaterOutputStream(OutputStream out, Deflater def);

  /**
   * Creates a new output stream and compressor with the default compression level, a default buffer size and the specified flush mode.
   * @param out the output stream
   * @param syncFlush if `true` the `#flush()` method of this instance flushes the compressor with flush mode `Deflater#SYNC_FLUSH` before flushing the output stream, otherwise only flushes the output stream
   */
  public DeflaterOutputStream(OutputStream out, boolean syncFlush);

  /**
   * Creates a new output stream and compressor with the default compression level and a default buffer size.
   * @param out the output stream
   */
  public DeflaterOutputStream(OutputStream out);

  /**
   * Writes a byte to the compressed output stream.
   * @param b the byte to be written
   * @throws IOException if an I/O error has occurred
   */
  public void write(int b);

  /**
   * Writes an array of bytes to the compressed output stream.
   * @param b the data to be written
   * @param off the start offset of the data
   * @param len the length of the data
   * @throws IOException if an I/O error has occurred
   */
  public void write(byte[] b, int off, int len);

  /**
   * Finishes writing compressed data to the output stream without closing the underlying stream.
   * @throws IOException if an I/O error has occurred
   */
  public void finish();

  /**
   * Writes remaining compressed data to the output stream and closes the underlying stream.
   * @throws IOException if an I/O error has occurred
   */
  public void close();

  /**
   * Flushes the compressed output stream.
   * @throws IOException if an I/O error has occurred
   */
  public void flush();
}
