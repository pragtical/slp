import java.io.PrintStream;

/**
 * A `PrintStream` adds functionality to another output stream, namely the ability to print representations of various data values conveniently.
 */
public class PrintStream extends FilterOutputStream, Appendable, Closeable {

  /**
   * Creates a new print stream, without automatic line flushing, with the specified OutputStream.
   * @param out The output stream to which values and objects will be printed
   */
  public PrintStream(OutputStream out);

  /**
   * Creates a new print stream, with the specified OutputStream and line flushing.
   * @param out The output stream to which values and objects will be printed
   * @param autoFlush Whether the output buffer will be flushed whenever a byte array is written, one of the `println` methods is invoked, or a newline character or byte (`'\n'`) is written
   */
  public PrintStream(OutputStream out, boolean autoFlush);

  /**
   * Creates a new print stream, with the specified OutputStream, line flushing, and character encoding.
   * @param out The output stream to which values and objects will be printed
   * @param autoFlush Whether the output buffer will be flushed whenever a byte array is written, one of the `println` methods is invoked, or a newline character or byte (`'\n'`) is written
   * @param encoding The name of a supported character encoding
   * @throws UnsupportedEncodingException If the named encoding is not supported
   */
  public PrintStream(OutputStream out, boolean autoFlush, String encoding);

  /**
   * Creates a new print stream, with the specified OutputStream, line flushing and charset.
   * @param out The output stream to which values and objects will be printed
   * @param autoFlush Whether the output buffer will be flushed whenever a byte array is written, one of the `println` methods is invoked, or a newline character or byte (`'\n'`) is written
   * @param charset A `charset`
   */
  public PrintStream(OutputStream out, boolean autoFlush, Charset charset);

  /**
   * Creates a new print stream, without automatic line flushing, with the specified file name.
   * @param fileName The name of the file to use as the destination of this print stream. If the file exists, then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @throws FileNotFoundException If the given file object does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   */
  public PrintStream(String fileName);

  /**
   * Creates a new print stream, without automatic line flushing, with the specified file name and charset.
   * @param fileName The name of the file to use as the destination of this print stream. If the file exists, then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param csn The name of a supported `charset`
   * @throws FileNotFoundException If the given file object does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public PrintStream(String fileName, String csn);

  /**
   * Creates a new print stream, without automatic line flushing, with the specified file name and charset.
   * @param fileName The name of the file to use as the destination of this print stream. If the file exists, then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param charset A `charset`
   * @throws IOException if an I/O error occurs while opening or creating the file
   */
  public PrintStream(String fileName, Charset charset);

  /**
   * Creates a new print stream, without automatic line flushing, with the specified file.
   * @param file The file to use as the destination of this print stream. If the file exists, then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @throws FileNotFoundException If the given file object does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   */
  public PrintStream(File file);

  /**
   * Creates a new print stream, without automatic line flushing, with the specified file and charset.
   * @param file The file to use as the destination of this print stream. If the file exists, then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param csn The name of a supported `charset`
   * @throws FileNotFoundException If the given file object does not denote an existing, writable regular file and a new regular file of that name cannot be created, or if some other error occurs while opening or creating the file
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public PrintStream(File file, String csn);

  /**
   * Creates a new print stream, without automatic line flushing, with the specified file and charset.
   * @param file The file to use as the destination of this print stream. If the file exists, then it will be truncated to zero size; otherwise, a new file will be created. The output will be written to the file and is buffered.
   * @param charset A `charset`
   * @throws IOException if an I/O error occurs while opening or creating the file
   */
  public PrintStream(File file, Charset charset);

  /**
   * Flushes the stream.
   */
  public void flush();

  /**
   * Closes the stream.
   */
  public void close();

  /**
   * Flushes the stream if it's not closed and checks its error state.
   * @return `true` if and only if this stream has encountered an `IOException`, or the `setError` method has been invoked
   */
  public boolean checkError();

  /**
   * Writes the specified byte to this stream.
   * @param b The byte to be written
   */
  public void write(int b);

  /**
   * Writes `len` bytes from the specified byte array starting at offset `off` to this stream.
   * @param buf A byte array
   * @param off Offset from which to start taking bytes
   * @param len Number of bytes to write
   */
  public void write(byte[] buf, int off, int len);

  /**
   * Writes all bytes from the specified byte array to this stream.
   * @param buf A byte array
   * @throws IOException If an I/O error occurs.
   */
  public void write(byte[] buf);

  /**
   * Writes all bytes from the specified byte array to this stream.
   * @param buf A byte array
   */
  public void writeBytes(byte[] buf);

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
   * Prints a boolean and then terminates the line.
   * @param x The `boolean` to be printed
   */
  public void println(boolean x);

  /**
   * Prints a character and then terminates the line.
   * @param x The `char` to be printed.
   */
  public void println(char x);

  /**
   * Prints an integer and then terminates the line.
   * @param x The `int` to be printed.
   */
  public void println(int x);

  /**
   * Prints a long and then terminates the line.
   * @param x a The `long` to be printed.
   */
  public void println(long x);

  /**
   * Prints a float and then terminates the line.
   * @param x The `float` to be printed.
   */
  public void println(float x);

  /**
   * Prints a double and then terminates the line.
   * @param x The `double` to be printed.
   */
  public void println(double x);

  /**
   * Prints an array of characters and then terminates the line.
   * @param x an array of chars to print.
   */
  public void println(char[] x);

  /**
   * Prints a String and then terminates the line.
   * @param x The `String` to be printed.
   */
  public void println(String x);

  /**
   * Prints an Object and then terminates the line.
   * @param x The `Object` to be printed.
   */
  public void println(Object x);

  /**
   * A convenience method to write a formatted string to this output stream using the specified format string and arguments.
   * @param format A format string as described in Format string syntax
   * @throws NullPointerException If the `format` is `null`
   * @return This output stream
   */
  public PrintStream printf(String format, Object... args);

  /**
   * A convenience method to write a formatted string to this output stream using the specified format string and arguments.
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @param format A format string as described in Format string syntax
   * @throws NullPointerException If the `format` is `null`
   * @return This output stream
   */
  public PrintStream printf(Locale l, String format, Object... args);

  /**
   * Writes a formatted string to this output stream using the specified format string and arguments.
   * @param format A format string as described in Format string syntax
   * @throws NullPointerException If the `format` is `null`
   * @return This output stream
   */
  public PrintStream format(String format, Object... args);

  /**
   * Writes a formatted string to this output stream using the specified format string and arguments.
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @param format A format string as described in Format string syntax
   * @throws NullPointerException If the `format` is `null`
   * @return This output stream
   */
  public PrintStream format(Locale l, String format, Object... args);

  /**
   * Appends the specified character sequence to this output stream.
   * @param csq The character sequence to append. If `csq` is `null`, then the four characters `"null"` are appended to this output stream.
   * @return This output stream
   */
  public PrintStream append(CharSequence csq);

  /**
   * Appends a subsequence of the specified character sequence to this output stream.
   * @param csq The character sequence from which a subsequence will be appended. If `csq` is `null`, then characters will be appended as if `csq` contained the four characters `"null"`.
   * @param start The index of the first character in the subsequence
   * @param end The index of the character following the last character in the subsequence
   * @return This output stream
   * @throws IndexOutOfBoundsException If `start` or `end` are negative, `start` is greater than `end`, or `end` is greater than `csq.length()`
   */
  public PrintStream append(CharSequence csq, int start, int end);

  /**
   * Appends the specified character to this output stream.
   * @param c The 16-bit character to append
   * @return This output stream
   */
  public PrintStream append(char c);

  /**
   * Returns the charset used in this `PrintStream` instance.
   */
  public Charset charset();
}
