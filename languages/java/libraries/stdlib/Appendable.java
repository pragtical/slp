/**
 * An object to which `char` sequences and values can be appended.
 */
public interface Appendable {

  /**
   * Appends the specified character sequence to this `Appendable`.
   * @param csq The character sequence to append. If `csq` is `null`, then the four characters `"null"` are appended to this Appendable.
   * @return A reference to this `Appendable`
   * @throws IOException If an I/O error occurs
   */
  public Appendable append(CharSequence csq);

  /**
   * Appends a subsequence of the specified character sequence to this `Appendable`.
   * @param csq The character sequence from which a subsequence will be appended. If `csq` is `null`, then characters will be appended as if `csq` contained the four characters `"null"`.
   * @param start The index of the first character in the subsequence
   * @param end The index of the character following the last character in the subsequence
   * @return A reference to this `Appendable`
   * @throws IndexOutOfBoundsException If `start` or `end` are negative, `start` is greater than `end`, or `end` is greater than `csq.length()`
   * @throws IOException If an I/O error occurs
   */
  public Appendable append(CharSequence csq, int start, int end);

  /**
   * Appends the specified character to this `Appendable`.
   * @param c The character to append
   * @return A reference to this `Appendable`
   * @throws IOException If an I/O error occurs
   */
  public Appendable append(char c);
}
