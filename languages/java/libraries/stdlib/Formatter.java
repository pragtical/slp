import java.util.Formatter;

/**
 * An interpreter for printf-style format strings.
 */
public class Formatter extends Closeable, Flushable {

  /**
   * Constructs a new formatter.
   */
  public Formatter();

  /**
   * Constructs a new formatter with the specified destination.
   * @param a Destination for the formatted output. If `a` is `null` then a `StringBuilder` will be created.
   */
  public Formatter(Appendable a);

  /**
   * Constructs a new formatter with the specified locale.
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   */
  public Formatter(Locale l);

  /**
   * Constructs a new formatter with the specified destination and locale.
   * @param a Destination for the formatted output. If `a` is `null` then a `StringBuilder` will be created.
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   */
  public Formatter(Appendable a, Locale l);

  /**
   * Constructs a new formatter with the specified file name.
   * @param fileName The name of the file to use as the destination of this formatter. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @throws FileNotFoundException If the given file name does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   */
  public Formatter(String fileName);

  /**
   * Constructs a new formatter with the specified file name and charset.
   * @param fileName The name of the file to use as the destination of this formatter. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param csn The name of a supported `charset`
   * @throws FileNotFoundException If the given file name does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public Formatter(String fileName, String csn);

  /**
   * Constructs a new formatter with the specified file name, charset, and locale.
   * @param fileName The name of the file to use as the destination of this formatter. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param csn The name of a supported `charset`
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @throws FileNotFoundException If the given file name does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public Formatter(String fileName, String csn, Locale l);

  /**
   * Constructs a new formatter with the specified file name, charset, and locale.
   * @param fileName The name of the file to use as the destination of this formatter. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param charset A `charset`
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @throws IOException if an I/O error occurs while opening or creating the file
   * @throws NullPointerException if `fileName` or `charset` is `null`.
   */
  public Formatter(String fileName, Charset charset, Locale l);

  /**
   * Constructs a new formatter with the specified file.
   * @param file The file to use as the destination of this formatter. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @throws FileNotFoundException If the given file object does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   */
  public Formatter(File file);

  /**
   * Constructs a new formatter with the specified file and charset.
   * @param file The file to use as the destination of this formatter. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param csn The name of a supported `charset`
   * @throws FileNotFoundException If the given file object does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public Formatter(File file, String csn);

  /**
   * Constructs a new formatter with the specified file, charset, and locale.
   * @param file The file to use as the destination of this formatter. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param csn The name of a supported `charset`
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @throws FileNotFoundException If the given file object does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public Formatter(File file, String csn, Locale l);

  /**
   * Constructs a new formatter with the specified file, charset, and locale.
   * @param file The file to use as the destination of this formatter. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param charset A `charset`
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @throws IOException if an I/O error occurs while opening or creating the file
   * @throws NullPointerException if `file` or `charset` is `null`.
   */
  public Formatter(File file, Charset charset, Locale l);

  /**
   * Constructs a new formatter with the specified print stream.
   * @param ps The stream to use as the destination of this formatter.
   */
  public Formatter(PrintStream ps);

  /**
   * Constructs a new formatter with the specified output stream.
   * @param os The output stream to use as the destination of this formatter. The output will be buffered.
   */
  public Formatter(OutputStream os);

  /**
   * Constructs a new formatter with the specified output stream and charset.
   * @param os The output stream to use as the destination of this formatter. The output will be buffered.
   * @param csn The name of a supported `charset`
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public Formatter(OutputStream os, String csn);

  /**
   * Constructs a new formatter with the specified output stream, charset, and locale.
   * @param os The output stream to use as the destination of this formatter. The output will be buffered.
   * @param csn The name of a supported `charset`
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public Formatter(OutputStream os, String csn, Locale l);

  /**
   * Constructs a new formatter with the specified output stream, charset, and locale.
   * @param os The output stream to use as the destination of this formatter. The output will be buffered.
   * @param charset A `charset`
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @throws NullPointerException if `os` or `charset` is `null`.
   */
  public Formatter(OutputStream os, Charset charset, Locale l);

  /**
   * Returns the locale set by the construction of this formatter.
   * @return `null` if no localization is applied, otherwise a locale
   * @throws FormatterClosedException If this formatter has been closed by invoking its `#close()` method
   */
  public Locale locale();

  /**
   * Returns the destination for the output.
   * @return The destination for the output
   * @throws FormatterClosedException If this formatter has been closed by invoking its `#close()` method
   */
  public Appendable out();

  /**
   * Returns the result of invoking `toString()` on the destination for the output.
   * @return The result of invoking `toString()` on the destination for the output
   * @throws FormatterClosedException If this formatter has been closed by invoking its `#close()` method
   */
  public String toString();

  /**
   * Flushes this formatter.
   * @throws FormatterClosedException If this formatter has been closed by invoking its `#close()` method
   */
  public void flush();

  /**
   * Closes this formatter.
   */
  public void close();

  /**
   * Returns the `IOException` last thrown by this formatter's `Appendable`.
   * @return The last exception thrown by the Appendable or `null` if no such exception exists.
   */
  public IOException ioException();

  /**
   * Writes a formatted string to this object's destination using the specified format string and arguments.
   * @param format A format string as described in Format string syntax.
   * @throws FormatterClosedException If this formatter has been closed by invoking its `#close()` method
   * @return This formatter
   */
  public Formatter format(String format, Object... args);

  /**
   * Writes a formatted string to this object's destination using the specified locale, format string, and arguments.
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied. This does not change this object's locale that was set during construction.
   * @param format A format string as described in Format string syntax
   * @throws FormatterClosedException If this formatter has been closed by invoking its `#close()` method
   * @return This formatter
   */
  public Formatter format(Locale l, String format, Object... args);
}
