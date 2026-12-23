import java.nio.file.attribute.UserDefinedFileAttributeView;

/**
 * A file attribute view that provides a view of a file's user-defined attributes, sometimes known as extended attributes.
 */
public interface UserDefinedFileAttributeView extends FileAttributeView {

  /**
   * Returns the name of this attribute view.
   */
  public String name();

  /**
   * Returns a list containing the names of the user-defined attributes.
   * @return An unmodifiable list containing the names of the file's user-defined
   * @throws IOException If an I/O error occurs
   */
  public List<String> list();

  /**
   * Returns the size of the value of a user-defined attribute.
   * @param name The attribute name
   * @return The size of the attribute value, in bytes.
   * @throws ArithmeticException If the size of the attribute is larger than `Integer#MAX_VALUE`
   * @throws IOException If an I/O error occurs
   */
  public int size(String name);

  /**
   * Read the value of a user-defined attribute into a buffer.
   * @param name The attribute name
   * @param dst The destination buffer
   * @return The number of bytes read, possibly zero
   * @throws IllegalArgumentException If the destination buffer is read-only
   * @throws IOException If an I/O error occurs or there is insufficient space in the destination buffer for the attribute value
   */
  public int read(String name, ByteBuffer dst);

  /**
   * Writes the value of a user-defined attribute from a buffer.
   * @param name The attribute name
   * @param src The buffer containing the attribute value
   * @return The number of bytes written, possibly zero
   * @throws IOException If an I/O error occurs
   */
  public int write(String name, ByteBuffer src);

  /**
   * Deletes a user-defined attribute.
   * @param name The attribute name
   * @throws IOException If an I/O error occurs or the attribute does not exist
   */
  public void delete(String name);
}
