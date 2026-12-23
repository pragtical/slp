import java.io.Console;

/**
 * Methods to access the character-based console device, if any, associated with the current Java virtual machine.
 */
public class Console extends Flushable {

  /**
   * Retrieves the unique `PrintWriter` object associated with this console.
   * @return The printwriter associated with this console
   */
  public PrintWriter writer();

  /**
   * Retrieves the unique `Reader` object associated with this console.
   * @return The reader associated with this console
   */
  public Reader reader();

  /**
   * Writes a formatted string to this console's output stream using the specified format string and arguments with the `default format locale`.
   * @param format A format string as described in `Format string syntax`.
   * @return This console
   */
  public Console format(String format, Object... args);

  /**
   * Writes a formatted string to this console's output stream using the specified format string and arguments with the specified `locale`.
   * @param locale The `locale` to apply during formatting. If `locale` is `null` then no localization is applied.
   * @param format A format string as described in `Format string syntax`.
   * @return This console
   */
  public Console format(Locale locale, String format, Object... args);

  /**
   * A convenience method to write a formatted string to this console's output stream using the specified format string and arguments with the `default format locale`.
   * @param format A format string as described in `Format string syntax`.
   * @return This console
   */
  public Console printf(String format, Object... args);

  /**
   * A convenience method to write a formatted string to this console's output stream using the specified format string and arguments with the specified `locale`.
   * @param locale The `locale` to apply during formatting. If `locale` is `null` then no localization is applied.
   * @param format A format string as described in `Format string syntax`.
   * @return This console
   */
  public Console printf(Locale locale, String format, Object... args);

  /**
   * Provides a formatted prompt using the `default format locale`, then reads a single line of text from the console.
   * @param format A format string as described in `Format string syntax`.
   * @throws IOError If an I/O error occurs.
   * @return A string containing the line read from the console, not including any line-termination characters, or `null` if an end of stream has been reached.
   */
  public String readLine(String format, Object... args);

  /**
   * Provides a formatted prompt using the specified `locale`, then reads a single line of text from the console.
   * @param locale The `locale` to apply during formatting. If `locale` is `null` then no localization is applied.
   * @param format A format string as described in `Format string syntax`.
   * @throws IOError If an I/O error occurs.
   * @return A string containing the line read from the console, not including any line-termination characters, or `null` if an end of stream has been reached.
   */
  public String readLine(Locale locale, String format, Object... args);

  /**
   * Reads a single line of text from the console.
   * @throws IOError If an I/O error occurs.
   * @return A string containing the line read from the console, not including any line-termination characters, or `null` if an end of stream has been reached.
   */
  public String readLine();

  /**
   * Provides a formatted prompt using the `default format locale`, then reads a password or passphrase from the console with echoing disabled.
   * @param format A format string as described in `Format string syntax` for the prompt text.
   * @throws IOError If an I/O error occurs.
   * @return A character array containing the password or passphrase read from the console, not including any line-termination characters, or `null` if an end of stream has been reached.
   */
  public char[] readPassword(String format, Object... args);

  /**
   * Provides a formatted prompt using the specified `locale`, then reads a password or passphrase from the console with echoing disabled.
   * @param locale The `locale` to apply during formatting. If `locale` is `null` then no localization is applied.
   * @param format A format string as described in `Format string syntax` for the prompt text.
   * @throws IOError If an I/O error occurs.
   * @return A character array containing the password or passphrase read from the console, not including any line-termination characters, or `null` if an end of stream has been reached.
   */
  public char[] readPassword(Locale locale, String format, Object... args);

  /**
   * Reads a password or passphrase from the console with echoing disabled.
   * @throws IOError If an I/O error occurs.
   * @return A character array containing the password or passphrase read from the console, not including any line-termination characters, or `null` if an end of stream has been reached.
   */
  public char[] readPassword();

  /**
   * Flushes the console and forces any buffered output to be written immediately.
   */
  public void flush();

  /**
   * {@return the `Charset` object used for the write operations on this `Console`}
   */
  public Charset charset();

  /**
   * Returns `true` if the `Console` instance is a terminal.
   */
  public boolean isTerminal();
}
