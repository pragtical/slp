/**
 * A collection of static methods that provide convenient access to `System#in` and `System#out` for line-oriented input and output.
 */
public class IO {

  /**
   * Writes a string representation of the specified object and then writes a line separator to the standard output.
   * @param obj the object to print, may be `null`
   */
  public static void println(Object obj);

  /**
   * Writes a line separator to the standard output.
   */
  public static void println();

  /**
   * Writes a string representation of the specified object to the standard output.
   * @param obj the object to print, may be `null`
   */
  public static void print(Object obj);

  /**
   * Reads a single line of text from the standard input.
   * @return a string containing the line read from the standard input, not including any line separator characters. Returns `null` if an end of stream has been reached without having read any characters.
   * @throws IOError if an I/O error occurs
   */
  public static String readln();

  /**
   * Writes a prompt and then reads a line of input.
   * @param prompt the prompt string, may be `null`
   * @return a string containing the line read from the standard input, not including any line separator characters. Returns `null` if an end of stream has been reached without having read any characters.
   * @throws IOError if an I/O error occurs
   */
  public static String readln(String prompt);
}
