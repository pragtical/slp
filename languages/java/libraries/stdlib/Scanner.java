import java.util.Scanner;

/**
 * A simple text scanner which can parse primitive types and strings using regular expressions.
 */
public class Scanner extends Iterator, Closeable {

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified source.
   * @param source A character source implementing the `Readable` interface
   */
  public Scanner(Readable source);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified input stream.
   * @param source An input stream to be scanned
   */
  public Scanner(InputStream source);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified input stream.
   * @param source An input stream to be scanned
   * @param charsetName The encoding type used to convert bytes from the stream into characters to be scanned
   * @throws IllegalArgumentException if the specified character set does not exist
   */
  public Scanner(InputStream source, String charsetName);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified input stream.
   * @param source an input stream to be scanned
   * @param charset the charset used to convert bytes from the file into characters to be scanned
   */
  public Scanner(InputStream source, Charset charset);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified file.
   * @param source A file to be scanned
   * @throws FileNotFoundException if source is not found
   */
  public Scanner(File source);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified file.
   * @param source A file to be scanned
   * @param charsetName The encoding type used to convert bytes from the file into characters to be scanned
   * @throws FileNotFoundException if source is not found
   * @throws IllegalArgumentException if the specified encoding is not found
   */
  public Scanner(File source, String charsetName);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified file.
   * @param source A file to be scanned
   * @param charset The charset used to convert bytes from the file into characters to be scanned
   * @throws IOException if an I/O error occurs opening the source
   */
  public Scanner(File source, Charset charset);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified file.
   * @param source the path to the file to be scanned
   * @throws IOException if an I/O error occurs opening source
   */
  public Scanner(Path source);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified file.
   * @param source the path to the file to be scanned
   * @param charsetName The encoding type used to convert bytes from the file into characters to be scanned
   * @throws IOException if an I/O error occurs opening source
   * @throws IllegalArgumentException if the specified encoding is not found
   */
  public Scanner(Path source, String charsetName);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified file.
   * @param source the path to the file to be scanned
   * @param charset the charset used to convert bytes from the file into characters to be scanned
   * @throws IOException if an I/O error occurs opening the source
   */
  public Scanner(Path source, Charset charset);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified string.
   * @param source A string to scan
   */
  public Scanner(String source);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified channel.
   * @param source A channel to scan
   */
  public Scanner(ReadableByteChannel source);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified channel.
   * @param source A channel to scan
   * @param charsetName The encoding type used to convert bytes from the channel into characters to be scanned
   * @throws IllegalArgumentException if the specified character set does not exist
   */
  public Scanner(ReadableByteChannel source, String charsetName);

  /**
   * Constructs a new `Scanner` that produces values scanned from the specified channel.
   * @param source a channel to scan
   * @param charset the encoding type used to convert bytes from the channel into characters to be scanned
   */
  public Scanner(ReadableByteChannel source, Charset charset);

  /**
   * Closes this scanner.
   */
  public void close();

  /**
   * Returns the `IOException` last thrown by this `Scanner`'s underlying `Readable`.
   * @return the last exception thrown by this scanner's readable
   */
  public IOException ioException();

  /**
   * Returns the `Pattern` this `Scanner` is currently using to match delimiters.
   * @return this scanner's delimiting pattern.
   */
  public Pattern delimiter();

  /**
   * Sets this scanner's delimiting pattern to the specified pattern.
   * @param pattern A delimiting pattern
   * @return this scanner
   */
  public Scanner useDelimiter(Pattern pattern);

  /**
   * Sets this scanner's delimiting pattern to a pattern constructed from the specified `String`.
   * @param pattern A string specifying a delimiting pattern
   * @return this scanner
   */
  public Scanner useDelimiter(String pattern);

  /**
   * Returns this scanner's locale.
   * @return this scanner's locale
   */
  public Locale locale();

  /**
   * Sets this scanner's locale to the specified locale.
   * @param locale A string specifying the locale to use
   * @return this scanner
   */
  public Scanner useLocale(Locale locale);

  /**
   * Returns this scanner's default radix.
   * @return the default radix of this scanner
   */
  public int radix();

  /**
   * Sets this scanner's default radix to the specified radix.
   * @param radix The radix to use when scanning numbers
   * @return this scanner
   * @throws IllegalArgumentException if radix is out of range
   */
  public Scanner useRadix(int radix);

  /**
   * Returns the match result of the last scanning operation performed by this scanner.
   * @return a match result for the last match operation
   * @throws IllegalStateException If no match result is available
   */
  public MatchResult match();

  /**
   * Returns the string representation of this `Scanner`.
   * @return The string representation of this scanner
   */
  public String toString();

  /**
   * Returns true if this scanner has another token in its input.
   * @return true if and only if this scanner has another token
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNext();

  /**
   * Finds and returns the next complete token from this scanner.
   * @return the next token
   * @throws NoSuchElementException if no more tokens are available
   * @throws IllegalStateException if this scanner is closed
   */
  public String next();

  /**
   * The remove operation is not supported by this implementation of `Iterator`.
   * @throws UnsupportedOperationException if this method is invoked.
   */
  public void remove();

  /**
   * Returns true if the next token matches the pattern constructed from the specified string.
   * @param pattern a string specifying the pattern to scan
   * @return true if and only if this scanner has another token matching the specified pattern
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNext(String pattern);

  /**
   * Returns the next token if it matches the pattern constructed from the specified string.
   * @param pattern a string specifying the pattern to scan
   * @return the next token
   * @throws NoSuchElementException if no such tokens are available
   * @throws IllegalStateException if this scanner is closed
   */
  public String next(String pattern);

  /**
   * Returns true if the next complete token matches the specified pattern.
   * @param pattern the pattern to scan for
   * @return true if and only if this scanner has another token matching the specified pattern
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNext(Pattern pattern);

  /**
   * Returns the next token if it matches the specified pattern.
   * @param pattern the pattern to scan for
   * @return the next token
   * @throws NoSuchElementException if no more tokens are available
   * @throws IllegalStateException if this scanner is closed
   */
  public String next(Pattern pattern);

  /**
   * Returns true if there is another line in the input of this scanner.
   * @return true if there is a line separator in the remaining input or if the input has other remaining characters
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextLine();

  /**
   * Advances this scanner past the current line and returns the input that was skipped.
   * @return the line that was skipped
   * @throws NoSuchElementException if no line was found
   * @throws IllegalStateException if this scanner is closed
   */
  public String nextLine();

  /**
   * Attempts to find the next occurrence of a pattern constructed from the specified string, ignoring delimiters.
   * @param pattern a string specifying the pattern to search for
   * @return the text that matched the specified pattern
   * @throws IllegalStateException if this scanner is closed
   */
  public String findInLine(String pattern);

  /**
   * Attempts to find the next occurrence of the specified pattern ignoring delimiters.
   * @param pattern the pattern to scan for
   * @return the text that matched the specified pattern
   * @throws IllegalStateException if this scanner is closed
   */
  public String findInLine(Pattern pattern);

  /**
   * Attempts to find the next occurrence of a pattern constructed from the specified string, ignoring delimiters.
   * @param pattern a string specifying the pattern to search for
   * @param horizon the search horizon
   * @return the text that matched the specified pattern
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if horizon is negative
   */
  public String findWithinHorizon(String pattern, int horizon);

  /**
   * Attempts to find the next occurrence of the specified pattern.
   * @param pattern the pattern to scan for
   * @param horizon the search horizon
   * @return the text that matched the specified pattern
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if horizon is negative
   */
  public String findWithinHorizon(Pattern pattern, int horizon);

  /**
   * Skips input that matches the specified pattern, ignoring delimiters.
   * @param pattern the pattern to skip over
   * @return this scanner
   * @throws NoSuchElementException if the specified pattern is not found
   * @throws IllegalStateException if this scanner is closed
   */
  public Scanner skip(Pattern pattern);

  /**
   * Skips input that matches a pattern constructed from the specified string.
   * @param pattern a string specifying the pattern to skip over
   * @return this scanner
   * @throws IllegalStateException if this scanner is closed
   */
  public Scanner skip(String pattern);

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a boolean value using a case insensitive pattern created from the string "true|false".
   * @return true if and only if this scanner's next token is a valid boolean value
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextBoolean();

  /**
   * Scans the next token of the input into a boolean value and returns that value.
   * @return the boolean scanned from the input
   * @throws InputMismatchException if the next token is not a valid boolean
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean nextBoolean();

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a byte value in the default radix using the `#nextByte` method.
   * @return true if and only if this scanner's next token is a valid byte value
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextByte();

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a byte value in the specified radix using the `#nextByte` method.
   * @param radix the radix used to interpret the token as a byte value
   * @return true if and only if this scanner's next token is a valid byte value
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public boolean hasNextByte(int radix);

  /**
   * Scans the next token of the input as a `byte`.
   * @return the `byte` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   */
  public byte nextByte();

  /**
   * Scans the next token of the input as a `byte`.
   * @param radix the radix used to interpret the token as a byte value
   * @return the `byte` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public byte nextByte(int radix);

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a short value in the default radix using the `#nextShort` method.
   * @return true if and only if this scanner's next token is a valid short value in the default radix
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextShort();

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a short value in the specified radix using the `#nextShort` method.
   * @param radix the radix used to interpret the token as a short value
   * @return true if and only if this scanner's next token is a valid short value in the specified radix
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public boolean hasNextShort(int radix);

  /**
   * Scans the next token of the input as a `short`.
   * @return the `short` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   */
  public short nextShort();

  /**
   * Scans the next token of the input as a `short`.
   * @param radix the radix used to interpret the token as a short value
   * @return the `short` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public short nextShort(int radix);

  /**
   * Returns true if the next token in this scanner's input can be interpreted as an int value in the default radix using the `#nextInt` method.
   * @return true if and only if this scanner's next token is a valid int value
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextInt();

  /**
   * Returns true if the next token in this scanner's input can be interpreted as an int value in the specified radix using the `#nextInt` method.
   * @param radix the radix used to interpret the token as an int value
   * @return true if and only if this scanner's next token is a valid int value
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public boolean hasNextInt(int radix);

  /**
   * Scans the next token of the input as an `int`.
   * @return the `int` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   */
  public int nextInt();

  /**
   * Scans the next token of the input as an `int`.
   * @param radix the radix used to interpret the token as an int value
   * @return the `int` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public int nextInt(int radix);

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a long value in the default radix using the `#nextLong` method.
   * @return true if and only if this scanner's next token is a valid long value
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextLong();

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a long value in the specified radix using the `#nextLong` method.
   * @param radix the radix used to interpret the token as a long value
   * @return true if and only if this scanner's next token is a valid long value
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public boolean hasNextLong(int radix);

  /**
   * Scans the next token of the input as a `long`.
   * @return the `long` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   */
  public long nextLong();

  /**
   * Scans the next token of the input as a `long`.
   * @param radix the radix used to interpret the token as an int value
   * @return the `long` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public long nextLong(int radix);

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a float value using the `#nextFloat` method.
   * @return true if and only if this scanner's next token is a valid float value
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextFloat();

  /**
   * Scans the next token of the input as a `float`.
   * @return the `float` scanned from the input
   * @throws InputMismatchException if the next token does not match the Float regular expression, or is out of range
   * @throws NoSuchElementException if input is exhausted
   * @throws IllegalStateException if this scanner is closed
   */
  public float nextFloat();

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a double value using the `#nextDouble` method.
   * @return true if and only if this scanner's next token is a valid double value
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextDouble();

  /**
   * Scans the next token of the input as a `double`.
   * @return the `double` scanned from the input
   * @throws InputMismatchException if the next token does not match the Float regular expression, or is out of range
   * @throws NoSuchElementException if the input is exhausted
   * @throws IllegalStateException if this scanner is closed
   */
  public double nextDouble();

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a `BigInteger` in the default radix using the `#nextBigInteger` method.
   * @return true if and only if this scanner's next token is a valid `BigInteger`
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextBigInteger();

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a `BigInteger` in the specified radix using the `#nextBigInteger` method.
   * @param radix the radix used to interpret the token as an integer
   * @return true if and only if this scanner's next token is a valid `BigInteger`
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public boolean hasNextBigInteger(int radix);

  /**
   * Scans the next token of the input as a `BigInteger`.
   * @return the `BigInteger` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if the input is exhausted
   * @throws IllegalStateException if this scanner is closed
   */
  public BigInteger nextBigInteger();

  /**
   * Scans the next token of the input as a `BigInteger`.
   * @param radix the radix used to interpret the token
   * @return the `BigInteger` scanned from the input
   * @throws InputMismatchException if the next token does not match the Integer regular expression, or is out of range
   * @throws NoSuchElementException if the input is exhausted
   * @throws IllegalStateException if this scanner is closed
   * @throws IllegalArgumentException if the radix is out of range
   */
  public BigInteger nextBigInteger(int radix);

  /**
   * Returns true if the next token in this scanner's input can be interpreted as a `BigDecimal` using the `#nextBigDecimal` method.
   * @return true if and only if this scanner's next token is a valid `BigDecimal`
   * @throws IllegalStateException if this scanner is closed
   */
  public boolean hasNextBigDecimal();

  /**
   * Scans the next token of the input as a `BigDecimal`.
   * @return the `BigDecimal` scanned from the input
   * @throws InputMismatchException if the next token does not match the Decimal regular expression, or is out of range
   * @throws NoSuchElementException if the input is exhausted
   * @throws IllegalStateException if this scanner is closed
   */
  public BigDecimal nextBigDecimal();

  /**
   * Resets this scanner.
   * @return this scanner
   */
  public Scanner reset();

  /**
   * Returns a stream of delimiter-separated tokens from this scanner.
   * @return a sequential stream of token strings
   * @throws IllegalStateException if this scanner is closed
   */
  public Stream<String> tokens();

  /**
   * Returns a stream of match results from this scanner.
   * @param pattern the pattern to be matched
   * @return a sequential stream of match results
   * @throws NullPointerException if pattern is null
   * @throws IllegalStateException if this scanner is closed
   */
  public Stream<MatchResult> findAll(Pattern pattern);

  /**
   * Returns a stream of match results that match the provided pattern string.
   * @param patString the pattern string
   * @return a sequential stream of match results
   * @throws NullPointerException if patString is null
   * @throws IllegalStateException if this scanner is closed
   * @throws PatternSyntaxException if the regular expression's syntax is invalid
   */
  public Stream<MatchResult> findAll(String patString);
}
