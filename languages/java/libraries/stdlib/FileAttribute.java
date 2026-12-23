import java.nio.file.attribute.FileAttribute;

/**
 * An object that encapsulates the value of a file attribute that can be set atomically when creating a new file or directory by invoking the `createFile` or `createDirectory` methods.
 */
public interface FileAttribute {

  /**
   * Returns the attribute name.
   * @return The attribute name
   */
  public String name();

  /**
   * Returns the attribute value.
   * @return The attribute value
   */
  public T value();
}
