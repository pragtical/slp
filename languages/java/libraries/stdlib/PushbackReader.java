import java.io.PushbackReader;

/**
 * A character-stream reader that allows characters to be pushed back into the stream.
 */
public class PushbackReader extends FilterReader {

  /**
   * Creates a new pushback reader with a pushback buffer of the given size.
   * @param in The reader from which characters will be read
   * @param size The size of the pushback buffer
   * @throws IllegalArgumentException if `size <= 0`
   */
  public PushbackReader(Reader in, int size);

  /**
   * Creates a new pushback reader with a one-character pushback buffer.
   * @param in The reader from which characters will be read
   */
  public PushbackReader(Reader in);

  /**
   * Reads a single character.
   * @return The character read, or -1 if the end of the stream has been reached
   * @throws IOException If an I/O error occurs
   */
  public int read();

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
   * Pushes back a single character by copying it to the front of the pushback buffer.
   * @param c The int value representing a character to be pushed back
   * @throws IOException If the pushback buffer is full, or if some other I/O error occurs
   */
  public void unread(int c);

  /**
   * Pushes back a portion of an array of characters by copying it to the front of the pushback buffer.
   * @param cbuf Character array
   * @param off Offset of first character to push back
   * @param len Number of characters to push back
   * @throws IOException If there is insufficient room in the pushback buffer, or if some other I/O error occurs
   */
  public void unread(char[] cbuf, int off, int len);

  /**
   * Pushes back an array of characters by copying it to the front of the pushback buffer.
   * @param cbuf Character array to push back
   * @throws IOException If there is insufficient room in the pushback buffer, or if some other I/O error occurs
   */
  public void unread(char[] cbuf);

  /**
   * Tells whether this stream is ready to be read.
   * @throws IOException If an I/O error occurs
   */
  public boolean ready();

  /**
   * Marks the present position in the stream.
   * @throws IOException Always, since mark is not supported
   */
  public void mark(int readAheadLimit);

  /**
   * Resets the stream.
   * @throws IOException Always, since reset is not supported
   */
  public void reset();

  /**
   * Tells whether this stream supports the mark() operation, which it does not.
   */
  public boolean markSupported();

  /**
   * Closes the stream and releases any system resources associated with it.
   * @throws IOException If an I/O error occurs
   */
  public void close();

  /**
   * Skips characters.
   * @param n The number of characters to skip
   * @return The number of characters actually skipped
   * @throws IllegalArgumentException If `n` is negative.
   * @throws IOException If an I/O error occurs
   */
  public long skip(long n);
}
