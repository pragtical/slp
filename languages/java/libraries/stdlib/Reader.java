import java.io.Reader;

/**
 * Abstract class for reading character streams.
 */
public class Reader extends Readable, Closeable {

  /**
   * Returns a new `Reader` that reads no characters.
   * @return a `Reader` which reads no characters
   */
  public static Reader nullReader();

  /**
   * Returns a `Reader` that reads characters from a `CharSequence`.
   * @param cs `CharSequence` providing the character stream.
   * @return a `Reader` which reads characters from `cs`
   * @throws NullPointerException if `cs` is `null`
   */
  public static Reader of(CharSequence cs);

  /**
   * Attempts to read characters into the specified character buffer.
   * @param target the buffer to read characters into
   * @return The number of characters added to the buffer, possibly zero, or -1 if this source of characters is at its end
   * @throws IOException if an I/O error occurs
   * @throws NullPointerException if target is null
   * @throws java.nio.ReadOnlyBufferException if target is a read only buffer, even if its length is zero
   */
  public int read(CharBuffer target);

  /**
   * Reads a single character.
   * @return The character read, as an integer in the range 0 to 65535 (`0x00-0xffff`), or -1 if the end of the stream has been reached
   * @throws IOException If an I/O error occurs
   */
  public int read();

  /**
   * Reads characters into an array.
   * @param cbuf Destination buffer
   * @return The number of characters read, or -1 if the end of the stream has been reached
   * @throws IOException If an I/O error occurs
   */
  public int read(char[] cbuf);

  /**
   * Reads characters into a portion of an array.
   * @param cbuf Destination buffer
   * @param off Offset at which to start storing characters
   * @param len Maximum number of characters to read
   * @return The number of characters read, or -1 if the end of the stream has been reached
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `len` is greater than `cbuf.length - off`
   * @throws IOException If an I/O error occurs
   */
  public int read(char[] cbuf, int off, int len);

  /**
   * Reads all remaining characters as lines of text.
   * @return the remaining characters as lines of text stored in an unmodifiable `List` of `String`s in the order they are read
   * @throws IOException If an I/O error occurs
   * @throws OutOfMemoryError If the number of remaining characters exceeds the implementation limit for `String`.
   */
  public List<String> readAllLines();

  /**
   * Reads all remaining characters into a string.
   * @return a `String` containing all remaining characters
   * @throws IOException If an I/O error occurs
   * @throws OutOfMemoryError If the number of remaining characters exceeds the implementation limit for `String`.
   */
  public String readAllAsString();

  /**
   * Skips characters.
   * @param n The number of characters to skip
   * @return The number of characters actually skipped
   * @throws IllegalArgumentException If `n` is negative.
   * @throws IOException If an I/O error occurs
   */
  public long skip(long n);

  /**
   * Tells whether this stream is ready to be read.
   * @return True if the next read() is guaranteed not to block for input, false otherwise. Note that returning false does not guarantee that the next read will block.
   * @throws IOException If an I/O error occurs
   */
  public boolean ready();

  /**
   * Tells whether this stream supports the mark() operation.
   * @return true if and only if this stream supports the mark operation.
   */
  public boolean markSupported();

  /**
   * Marks the present position in the stream.
   * @param readAheadLimit Limit on the number of characters that may be read while still preserving the mark. After reading this many characters, attempting to reset the stream may fail.
   * @throws IOException If the stream does not support mark(), or if some other I/O error occurs
   */
  public void mark(int readAheadLimit);

  /**
   * Resets the stream.
   * @throws IOException If the stream has not been marked, or if the mark has been invalidated, or if the stream does not support reset(), or if some other I/O error occurs
   */
  public void reset();

  /**
   * Closes the stream and releases any system resources associated with it.
   * @throws IOException If an I/O error occurs
   */
  public void close();

  /**
   * Reads all characters from this reader and writes the characters to the given writer in the order that they are read.
   * @param out the writer, non-null
   * @return the number of characters transferred
   * @throws IOException if an I/O error occurs when reading or writing
   * @throws NullPointerException if `out` is `null`
   */
  public long transferTo(Writer out);
}
