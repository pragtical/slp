import java.util.jar.JarException;

/**
 * Signals that an error of some sort has occurred while reading from or writing to a JAR file.
 */
public class JarException extends ZipException {

  /**
   * Constructs a JarException with no detail message.
   */
  public JarException();

  /**
   * Constructs a JarException with the specified detail message.
   * @param s the detail message
   */
  public JarException(String s);
}
