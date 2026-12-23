import java.io.FileNotFoundException;

/**
 * Signals that an attempt to open the file denoted by a specified pathname has failed.
 */
public class FileNotFoundException extends IOException {

  /**
   * Constructs a `FileNotFoundException` with `null` as its error detail message.
   */
  public FileNotFoundException();

  /**
   * Constructs a `FileNotFoundException` with the specified detail message.
   * @param s the detail message.
   */
  public FileNotFoundException(String s);
}
