import java.nio.file.attribute.DosFileAttributeView;

/**
 * A file attribute view that provides a view of the legacy "DOS" file attributes.
 */
public interface DosFileAttributeView extends BasicFileAttributeView {

  /**
   * Returns the name of the attribute view.
   */
  public String name();

  /**
   * Reads the basic file attributes as a bulk operation.
   * @return the file attributes
   * @throws IOException if an I/O error occurs
   */
  public DosFileAttributes readAttributes();

  /**
   * Updates the value of the read-only attribute.
   * @param value the new value of the attribute
   * @throws IOException if an I/O error occurs
   */
  public void setReadOnly(boolean value);

  /**
   * Updates the value of the hidden attribute.
   * @param value the new value of the attribute
   * @throws IOException if an I/O error occurs
   */
  public void setHidden(boolean value);

  /**
   * Updates the value of the system attribute.
   * @param value the new value of the attribute
   * @throws IOException if an I/O error occurs
   */
  public void setSystem(boolean value);

  /**
   * Updates the value of the archive attribute.
   * @param value the new value of the attribute
   * @throws IOException if an I/O error occurs
   */
  public void setArchive(boolean value);
}
