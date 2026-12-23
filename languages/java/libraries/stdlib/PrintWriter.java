import java.io.PrintWriter;

/**
 * Prints formatted representations of objects to a text-output stream.
 */
public class PrintWriter extends Writer {

  /**
   * Creates a new PrintWriter, without automatic line flushing.
   * @param out A character-output stream
   */
  public PrintWriter(Writer out);

  /**
   * Creates a new PrintWriter.
   * @param out A character-output stream
   * @param autoFlush A boolean; if true, the `println`, `printf`, or `format` methods will flush the output buffer
   */
  public PrintWriter(Writer out, boolean autoFlush);

  /**
   * Creates a new PrintWriter, without automatic line flushing, from an existing OutputStream.
   * @param out An output stream
   */
  public PrintWriter(OutputStream out);

  /**
   * Creates a new PrintWriter from an existing OutputStream.
   * @param out An output stream
   * @param autoFlush A boolean; if true, the `println`, `printf`, or `format` methods will flush the output buffer
   */
  public PrintWriter(OutputStream out, boolean autoFlush);

  /**
   * Creates a new PrintWriter from an existing OutputStream.
   * @param out An output stream
   * @param autoFlush A boolean; if true, the `println`, `printf`, or `format` methods will flush the output buffer
   * @param charset A `charset`
   */
  public PrintWriter(OutputStream out, boolean autoFlush, Charset charset);

  /**
   * Creates a new PrintWriter, without automatic line flushing, with the specified file name.
   * @param fileName The name of the file to use as the destination of this writer. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @throws FileNotFoundException If the given string does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   */
  public PrintWriter(String fileName);

  /**
   * Creates a new PrintWriter, without automatic line flushing, with the specified file name and charset.
   * @param fileName The name of the file to use as the destination of this writer. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param csn The name of a supported `charset`
   * @throws FileNotFoundException If the given string does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public PrintWriter(String fileName, String csn);

  /**
   * Creates a new PrintWriter, without automatic line flushing, with the specified file name and charset.
   * @param fileName The name of the file to use as the destination of this writer. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param charset A `charset`
   * @throws IOException if an I/O error occurs while opening or creating the file
   */
  public PrintWriter(String fileName, Charset charset);

  /**
   * Creates a new PrintWriter, without automatic line flushing, with the specified file.
   * @param file The file to use as the destination of this writer. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @throws FileNotFoundException If the given file object does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   */
  public PrintWriter(File file);

  /**
   * Creates a new PrintWriter, without automatic line flushing, with the specified file and charset.
   * @param file The file to use as the destination of this writer. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param csn The name of a supported `charset`
   * @throws FileNotFoundException If the given file object does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public PrintWriter(File file, String csn);

  /**
   * Creates a new PrintWriter, without automatic line flushing, with the specified file and charset.
   * @param file The file to use as the destination of this writer. If the file exists then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param charset A `charset`
   * @throws IOException if an I/O error occurs while opening or creating the file
   */
  public PrintWriter(File file, Charset charset);

  /**
   * Flushes the stream.
   */
  public void flush();

  /**
   * Closes the stream and releases any system resources associated with it.
   */
  public void close();

  /**
   * Flushes the stream if it's not closed and checks its error state.
   * @return `true` if and only if this stream has encountered an `IOException`, or the `setError` method has been invoked
   */
  public boolean checkError();

  /**
   * Writes a single character.
   * @param c int specifying a character to be written.
   */
  public void write(int c);

  /**
   * Writes A Portion of an array of characters.
   * @param buf Array of characters
   * @param off Offset from which to start writing characters
   * @param len Number of characters to write
   * @throws IndexOutOfBoundsException If the values of the `off` and `len` parameters cause the corresponding method of the underlying `Writer` to throw an `IndexOutOfBoundsException`
   */
  public void write(char[] buf, int off, int len);

  /**
   * Writes an array of characters.
   * @param buf Array of characters to be written
   */
  public void write(char[] buf);

  /**
   * Writes a portion of a string.
   * @param s A String
   * @param off Offset from which to start writing characters
   * @param len Number of characters to write
   * @throws IndexOutOfBoundsException If the values of the `off` and `len` parameters cause the corresponding method of the underlying `Writer` to throw an `IndexOutOfBoundsException`
   */
  public void write(String s, int off, int len);

  /**
   * Writes a string.
   * @param s String to be written
   */
  public void write(String s);

  /**
   * Prints a boolean value.
   * @param b The `boolean` to be printed
   */
  public void print(boolean b);

  /**
   * Prints a character.
   * @param c The `char` to be printed
   */
  public void print(char c);

  /**
   * Prints an integer.
   * @param i The `int` to be printed
   */
  public void print(int i);

  /**
   * Prints a long integer.
   * @param l The `long` to be printed
   */
  public void print(long l);

  /**
   * Prints a floating-point number.
   * @param f The `float` to be printed
   */
  public void print(float f);

  /**
   * Prints a double-precision floating-point number.
   * @param d The `double` to be printed
   */
  public void print(double d);

  /**
   * Prints an array of characters.
   * @param s The array of chars to be printed
   * @throws NullPointerException If `s` is `null`
   */
  public void print(char[] s);

  /**
   * Prints a string.
   * @param s The `String` to be printed
   */
  public void print(String s);

  /**
   * Prints an object.
   * @param obj The `Object` to be printed
   */
  public void print(Object obj);

  /**
   * Terminates the current line by writing the line separator string.
   */
  public void println();

  /**
   * Prints a boolean value and then terminates the line.
   * @param x the `boolean` value to be printed
   */
  public void println(boolean x);

  /**
   * Prints a character and then terminates the line.
   * @param x the `char` value to be printed
   */
  public void println(char x);

  /**
   * Prints an integer and then terminates the line.
   * @param x the `int` value to be printed
   */
  public void println(int x);

  /**
   * Prints a long integer and then terminates the line.
   * @param x the `long` value to be printed
   */
  public void println(long x);

  /**
   * Prints a floating-point number and then terminates the line.
   * @param x the `float` value to be printed
   */
  public void println(float x);

  /**
   * Prints a double-precision floating-point number and then terminates the line.
   * @param x the `double` value to be printed
   */
  public void println(double x);

  /**
   * Prints an array of characters and then terminates the line.
   * @param x the array of `char` values to be printed
   */
  public void println(char[] x);

  /**
   * Prints a String and then terminates the line.
   * @param x the `String` value to be printed
   */
  public void println(String x);

  /**
   * Prints an Object and then terminates the line.
   * @param x The `Object` to be printed.
   */
  public void println(Object x);

  /**
   * A convenience method to write a formatted string to this writer using the specified format string and arguments.
   * @param format A format string as described in Format string syntax.
   * @throws NullPointerException If the `format` is `null`
   * @return This writer
   */
  public PrintWriter printf(String format, Object... args);

  /**
   * A convenience method to write a formatted string to this writer using the specified format string and arguments.
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @param format A format string as described in Format string syntax.
   * @throws NullPointerException If the `format` is `null`
   * @return This writer
   */
  public PrintWriter printf(Locale l, String format, Object... args);

  /**
   * Writes a formatted string to this writer using the specified format string and arguments.
   * @param format A format string as described in Format string syntax.
   * @throws NullPointerException If the `format` is `null`
   * @return This writer
   */
  public PrintWriter format(String format, Object... args);

  /**
   * Writes a formatted string to this writer using the specified format string and arguments.
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @param format A format string as described in Format string syntax.
   * @throws NullPointerException If the `format` is `null`
   * @return This writer
   */
  public PrintWriter format(Locale l, String format, Object... args);

  /**
   * Appends the specified character sequence to this writer.
   * @param csq The character sequence to append. If `csq` is `null`, then the four characters `"null"` are appended to this writer.
   * @return This writer
   */
  public PrintWriter append(CharSequence csq);

  /**
   * Appends a subsequence of the specified character sequence to this writer.
   * @param csq The character sequence from which a subsequence will be appended. If `csq` is `null`, then characters will be appended as if `csq` contained the four characters `"null"`.
   * @param start The index of the first character in the subsequence
   * @param end The index of the character following the last character in the subsequence
   * @return This writer
   * @throws IndexOutOfBoundsException If `start` or `end` are negative, `start` is greater than `end`, or `end` is greater than `csq.length()`
   */
  public PrintWriter append(CharSequence csq, int start, int end);

  /**
   * Appends the specified character to this writer.
   * @param c The 16-bit character to append
   * @return This writer
   */
  public PrintWriter append(char c);
}
