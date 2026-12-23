import java.util.zip.InflaterOutputStream;

/**
 * Implements an output stream filter for decompressing data stored in the "deflate" compression format.
 */
public class InflaterOutputStream extends FilterOutputStream {

  /**
   * Creates a new output stream and decompressor with a default buffer size.
   * @param out output stream to write the decompressed data to
   * @throws NullPointerException if `out` is null
   */
  public InflaterOutputStream(OutputStream out);

  /**
   * Creates a new output stream with the specified decompressor and a default buffer size.
   * @param out output stream to write the decompressed data to
   * @param infl decompressor ("inflater") for this stream
   * @throws NullPointerException if `out` or `infl` is null
   */
  public InflaterOutputStream(OutputStream out, Inflater infl);

  /**
   * Creates a new output stream with the specified decompressor and buffer size.
   * @param out output stream to write the decompressed data to
   * @param infl decompressor ("inflater") for this stream
   * @param bufLen decompression buffer size
   * @throws IllegalArgumentException if `bufLen <= 0`
   * @throws NullPointerException if `out` or `infl` is null
   */
  public InflaterOutputStream(OutputStream out, Inflater infl, int bufLen);

  /**
   * Writes any remaining decompressed data to the output stream and closes the underlying output stream.
   * @throws IOException if an I/O error occurs
   */
  public void close();

  /**
   * Flushes this output stream, writing any pending buffered decompressed data to the underlying output stream.
   * @throws IOException if an I/O error occurs or this stream is already closed
   */
  public void flush();

  /**
   * Writes any pending buffered decompressed data to the underlying output stream, without closing the underlying stream.
   * @throws IOException if an I/O error occurs or this stream is already closed
   */
  public void finish();

  /**
   * Writes a byte to the decompressed output stream.
   * @param b a single byte of compressed data to decompress and write to the output stream
   * @throws IOException if an I/O error occurs or this stream is already closed
   * @throws ZipException if a compression (ZIP) format error occurs
   */
  public void write(int b);

  /**
   * Writes an array of bytes to the decompressed output stream.
   * @param b buffer containing compressed data to decompress and write to the output stream
   * @param off starting offset of the compressed data within `b`
   * @param len number of bytes to decompress from `b`
   * @throws IndexOutOfBoundsException if `off < 0`, or if `len < 0`, or if `len > b.length - off`
   * @throws IOException if an I/O error occurs or this stream is already closed
   * @throws NullPointerException if `b` is null
   * @throws ZipException if a compression (ZIP) format error occurs
   */
  public void write(byte[] b, int off, int len);
}
