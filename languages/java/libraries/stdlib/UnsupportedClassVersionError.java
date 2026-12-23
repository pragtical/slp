/**
 * Thrown when the Java Virtual Machine attempts to read a class file and determines that the major and minor version numbers in the file are not supported.
 */
public class UnsupportedClassVersionError extends ClassFormatError {

  /**
   * Constructs a `UnsupportedClassVersionError` with no detail message.
   */
  public UnsupportedClassVersionError();

  /**
   * Constructs a `UnsupportedClassVersionError` with the specified detail message.
   * @param s the detail message.
   */
  public UnsupportedClassVersionError(String s);
}
