/**
 * A `Readable` is a source of characters.
 */
public interface Readable {

  /**
   * Attempts to read characters into the specified character buffer.
   * @param cb the buffer to read characters into
   * @return The number of `char` values added to the buffer, possibly zero, or -1 if this source of characters is at its end
   * @throws IOException if an I/O error occurs
   * @throws NullPointerException if cb is null
   * @throws java.nio.ReadOnlyBufferException if cb is a read only buffer, even if its length is zero
   */
  public int read(CharBuffer cb);
}
