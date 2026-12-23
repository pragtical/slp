import java.nio.file.attribute.BasicFileAttributeView;

/**
 * A file attribute view that provides a view of a basic set of file attributes common to many file systems.
 */
public interface BasicFileAttributeView extends FileAttributeView {

  /**
   * Returns the name of the attribute view.
   */
  public String name();

  /**
   * Reads the basic file attributes as a bulk operation.
   * @return the file attributes
   * @throws IOException if an I/O error occurs
   */
  public BasicFileAttributes readAttributes();

  /**
   * Updates any or all of the file's last modified time, last access time, and create time attributes.
   * @param lastModifiedTime the new last modified time, or `null` to not change the value
   * @param lastAccessTime the last access time, or `null` to not change the value
   * @param createTime the file's create time, or `null` to not change the value
   * @throws IOException if an I/O error occurs
   */
  public void setTimes(FileTime lastModifiedTime, FileTime lastAccessTime, FileTime createTime);
}
