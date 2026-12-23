import java.nio.file.attribute.DosFileAttributes;

/**
 * File attributes associated with a file in a file system that supports legacy "DOS" attributes.
 */
public interface DosFileAttributes extends BasicFileAttributes {

  /**
   * Returns the value of the read-only attribute.
   * @return the value of the read-only attribute
   */
  public boolean isReadOnly();

  /**
   * Returns the value of the hidden attribute.
   * @return the value of the hidden attribute
   */
  public boolean isHidden();

  /**
   * Returns the value of the archive attribute.
   * @return the value of the archive attribute
   */
  public boolean isArchive();

  /**
   * Returns the value of the system attribute.
   * @return the value of the system attribute
   */
  public boolean isSystem();
}
