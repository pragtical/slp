import java.nio.file.attribute.PosixFileAttributeView;

/**
 * A file attribute view that provides a view of the file attributes commonly associated with files on file systems used by operating systems that implement the Portable Operating System Interface (POSIX) family of standards.
 */
public interface PosixFileAttributeView extends BasicFileAttributeView, FileOwnerAttributeView {

  /**
   * Returns the name of the attribute view.
   */
  public String name();

  /**
   * Reads the basic file attributes as a bulk operation.
   * @return the file attributes
   * @throws IOException if an I/O error occurs
   */
  public PosixFileAttributes readAttributes();

  /**
   * Updates the file permissions.
   * @param perms the new set of permissions
   * @throws ClassCastException if the sets contains elements that are not of type `PosixFilePermission`
   * @throws IOException if an I/O error occurs
   */
  public void setPermissions(Set<PosixFilePermission> perms);

  /**
   * Updates the file group-owner.
   * @param group the new file group-owner
   * @throws IOException if an I/O error occurs
   */
  public void setGroup(GroupPrincipal group);
}
