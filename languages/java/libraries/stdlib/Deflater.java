import java.util.zip.Deflater;

/**
 * This class provides support for general purpose compression using the popular ZLIB compression library.
 */
public class Deflater extends AutoCloseable {

  /**
   * Compression method for the deflate algorithm (the only one currently supported).
   */
  public static final int DEFLATED;

  /**
   * Compression level for no compression.
   */
  public static final int NO_COMPRESSION;

  /**
   * Compression level for fastest compression.
   */
  public static final int BEST_SPEED;

  /**
   * Compression level for best compression.
   */
  public static final int BEST_COMPRESSION;

  /**
   * Default compression level.
   */
  public static final int DEFAULT_COMPRESSION;

  /**
   * Compression strategy best used for data consisting mostly of small values with a somewhat random distribution.
   */
  public static final int FILTERED;

  /**
   * Compression strategy for Huffman coding only.
   */
  public static final int HUFFMAN_ONLY;

  /**
   * Default compression strategy.
   */
  public static final int DEFAULT_STRATEGY;

  /**
   * Compression flush mode used to achieve best compression result.
   */
  public static final int NO_FLUSH;

  /**
   * Compression flush mode used to flush out all pending output; may degrade compression for some compression algorithms.
   */
  public static final int SYNC_FLUSH;

  /**
   * Compression flush mode used to flush out all pending output and reset the deflater.
   */
  public static final int FULL_FLUSH;

  /**
   * Creates a new compressor using the specified compression level.
   * @param level the compression level (0-9)
   * @param nowrap if true then use GZIP compatible compression
   */
  public Deflater(int level, boolean nowrap);

  /**
   * Creates a new compressor using the specified compression level.
   * @param level the compression level (0-9)
   */
  public Deflater(int level);

  /**
   * Creates a new compressor with the default compression level.
   */
  public Deflater();

  /**
   * Sets input data for compression.
   * @param input the input data bytes
   * @param off the start offset of the data
   * @param len the length of the data
   */
  public void setInput(byte[] input, int off, int len);

  /**
   * Sets input data for compression.
   * @param input the input data bytes
   */
  public void setInput(byte[] input);

  /**
   * Sets input data for compression.
   * @param input the input data bytes
   */
  public void setInput(ByteBuffer input);

  /**
   * Sets preset dictionary for compression.
   * @param dictionary the dictionary data bytes
   * @param off the start offset of the data
   * @param len the length of the data
   * @throws IllegalStateException if the Deflater is closed
   */
  public void setDictionary(byte[] dictionary, int off, int len);

  /**
   * Sets preset dictionary for compression.
   * @param dictionary the dictionary data bytes
   * @throws IllegalStateException if the Deflater is closed
   */
  public void setDictionary(byte[] dictionary);

  /**
   * Sets preset dictionary for compression.
   * @param dictionary the dictionary data bytes
   * @throws IllegalStateException if the Deflater is closed
   */
  public void setDictionary(ByteBuffer dictionary);

  /**
   * Sets the compression strategy to the specified value.
   * @param strategy the new compression strategy
   * @throws IllegalArgumentException if the compression strategy is invalid
   */
  public void setStrategy(int strategy);

  /**
   * Sets the compression level to the specified value.
   * @param level the new compression level (0-9)
   * @throws IllegalArgumentException if the compression level is invalid
   */
  public void setLevel(int level);

  /**
   * Returns true if no data remains in the input buffer.
   * @return true if the input data buffer is empty and setInput() should be called in order to provide more input
   */
  public boolean needsInput();

  /**
   * When called, indicates that compression should end with the current contents of the input buffer.
   */
  public void finish();

  /**
   * Returns true if the end of the compressed data output stream has been reached.
   * @return true if the end of the compressed data output stream has been reached
   */
  public boolean finished();

  /**
   * Compresses the input data and fills specified buffer with compressed data.
   * @param output the buffer for the compressed data
   * @param off the start offset of the data
   * @param len the maximum number of bytes of compressed data
   * @return the actual number of bytes of compressed data written to the output buffer
   * @throws IllegalStateException if the Deflater is closed
   */
  public int deflate(byte[] output, int off, int len);

  /**
   * Compresses the input data and fills specified buffer with compressed data.
   * @param output the buffer for the compressed data
   * @return the actual number of bytes of compressed data written to the output buffer
   * @throws IllegalStateException if the Deflater is closed
   */
  public int deflate(byte[] output);

  /**
   * Compresses the input data and fills specified buffer with compressed data.
   * @param output the buffer for the compressed data
   * @return the actual number of bytes of compressed data written to the output buffer
   * @throws ReadOnlyBufferException if the given output buffer is read-only
   * @throws IllegalStateException if the Deflater is closed
   */
  public int deflate(ByteBuffer output);

  /**
   * Compresses the input data and fills the specified buffer with compressed data.
   * @param output the buffer for the compressed data
   * @param off the start offset of the data
   * @param len the maximum number of bytes of compressed data
   * @param flush the compression flush mode
   * @return the actual number of bytes of compressed data written to the output buffer
   * @throws IllegalArgumentException if the flush mode is invalid
   * @throws IllegalStateException if the Deflater is closed
   */
  public int deflate(byte[] output, int off, int len, int flush);

  /**
   * Compresses the input data and fills the specified buffer with compressed data.
   * @param output the buffer for the compressed data
   * @param flush the compression flush mode
   * @return the actual number of bytes of compressed data written to the output buffer
   * @throws IllegalArgumentException if the flush mode is invalid
   * @throws ReadOnlyBufferException if the given output buffer is read-only
   * @throws IllegalStateException if the Deflater is closed
   */
  public int deflate(ByteBuffer output, int flush);

  /**
   * Returns the ADLER-32 value of the uncompressed data.
   * @throws IllegalStateException if the Deflater is closed
   */
  public int getAdler();

  /**
   * Returns the total number of uncompressed bytes input so far.
   * @return the total number of uncompressed bytes input so far
   * @throws IllegalStateException if the Deflater is closed
   */
  public int getTotalIn();

  /**
   * Returns the total number of uncompressed bytes input so far.
   * @return the total (non-negative) number of uncompressed bytes input so far
   * @throws IllegalStateException if the Deflater is closed
   */
  public long getBytesRead();

  /**
   * Returns the total number of compressed bytes output so far.
   * @return the total number of compressed bytes output so far
   * @throws IllegalStateException if the Deflater is closed
   */
  public int getTotalOut();

  /**
   * Returns the total number of compressed bytes output so far.
   * @return the total (non-negative) number of compressed bytes output so far
   * @throws IllegalStateException if the Deflater is closed
   */
  public long getBytesWritten();

  /**
   * Resets deflater so that a new set of input data can be processed.
   * @throws IllegalStateException if the Deflater is closed
   */
  public void reset();

  /**
   * Closes and releases the resources held by this `Deflater` and discards any unprocessed input.
   */
  public void end();

  /**
   * Closes and releases the resources held by this `Deflater` and discards any unprocessed input.
   */
  public void close();
}
