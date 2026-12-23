import java.util.zip.Inflater;

/**
 * This class provides support for general purpose decompression using the popular ZLIB compression library.
 */
public class Inflater extends AutoCloseable {

  /**
   * Creates a new decompressor.
   * @param nowrap if true then support GZIP compatible compression
   */
  public Inflater(boolean nowrap);

  /**
   * Creates a new decompressor.
   */
  public Inflater();

  /**
   * Sets input data for decompression.
   * @param input the input data bytes
   * @param off the start offset of the input data
   * @param len the length of the input data
   */
  public void setInput(byte[] input, int off, int len);

  /**
   * Sets input data for decompression.
   * @param input the input data bytes
   */
  public void setInput(byte[] input);

  /**
   * Sets input data for decompression.
   * @param input the input data bytes
   */
  public void setInput(ByteBuffer input);

  /**
   * Sets the preset dictionary to the given array of bytes.
   * @param dictionary the dictionary data bytes
   * @param off the start offset of the data
   * @param len the length of the data
   * @throws IllegalStateException if the Inflater is closed
   */
  public void setDictionary(byte[] dictionary, int off, int len);

  /**
   * Sets the preset dictionary to the given array of bytes.
   * @param dictionary the dictionary data bytes
   * @throws IllegalStateException if the Inflater is closed
   */
  public void setDictionary(byte[] dictionary);

  /**
   * Sets the preset dictionary to the bytes in the given buffer.
   * @param dictionary the dictionary data bytes
   * @throws IllegalStateException if the Inflater is closed
   */
  public void setDictionary(ByteBuffer dictionary);

  /**
   * Returns the total number of bytes remaining in the input buffer.
   * @return the total number of bytes remaining in the input buffer
   */
  public int getRemaining();

  /**
   * Returns true if no data remains in the input buffer.
   * @return true if no data remains in the input buffer
   */
  public boolean needsInput();

  /**
   * Returns true if a preset dictionary is needed for decompression.
   */
  public boolean needsDictionary();

  /**
   * {@return true if the end of the compressed data stream has been reached}
   */
  public boolean finished();

  /**
   * Uncompresses bytes into specified buffer.
   * @param output the buffer for the uncompressed data
   * @param off the start offset of the data
   * @param len the maximum number of uncompressed bytes
   * @return the actual number of uncompressed bytes
   * @throws DataFormatException if the compressed data format is invalid
   * @throws IllegalStateException if the Inflater is closed
   */
  public int inflate(byte[] output, int off, int len);

  /**
   * Uncompresses bytes into specified buffer.
   * @param output the buffer for the uncompressed data
   * @return the actual number of uncompressed bytes
   * @throws DataFormatException if the compressed data format is invalid
   * @throws IllegalStateException if the Inflater is closed
   */
  public int inflate(byte[] output);

  /**
   * Uncompresses bytes into specified buffer.
   * @param output the buffer for the uncompressed data
   * @return the actual number of uncompressed bytes
   * @throws DataFormatException if the compressed data format is invalid
   * @throws ReadOnlyBufferException if the given output buffer is read-only
   * @throws IllegalStateException if the Inflater is closed
   */
  public int inflate(ByteBuffer output);

  /**
   * Returns the ADLER-32 value of the uncompressed data.
   * @throws IllegalStateException if the Inflater is closed
   */
  public int getAdler();

  /**
   * Returns the total number of compressed bytes input so far.
   * @return the total number of compressed bytes input so far
   * @throws IllegalStateException if the Inflater is closed
   */
  public int getTotalIn();

  /**
   * Returns the total number of compressed bytes input so far.
   * @return the total (non-negative) number of compressed bytes input so far
   * @throws IllegalStateException if the Inflater is closed
   */
  public long getBytesRead();

  /**
   * Returns the total number of uncompressed bytes output so far.
   * @return the total number of uncompressed bytes output so far
   * @throws IllegalStateException if the Inflater is closed
   */
  public int getTotalOut();

  /**
   * Returns the total number of uncompressed bytes output so far.
   * @return the total (non-negative) number of uncompressed bytes output so far
   * @throws IllegalStateException if the Inflater is closed
   */
  public long getBytesWritten();

  /**
   * Resets inflater so that a new set of input data can be processed.
   * @throws IllegalStateException if the Inflater is closed
   */
  public void reset();

  /**
   * Closes and releases the resources held by this `Inflater` and discards any unprocessed input.
   */
  public void end();

  /**
   * Closes and releases the resources held by this `Inflater` and discards any unprocessed input.
   */
  public void close();
}
