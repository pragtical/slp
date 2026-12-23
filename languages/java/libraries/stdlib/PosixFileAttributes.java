import java.nio.file.attribute.PosixFileAttributes;

/**
 * File attributes associated with files on file systems used by operating systems that implement the Portable Operating System Interface (POSIX) family of standards.
 */
public interface PosixFileAttributes extends BasicFileAttributes {

  /**
   * Returns the owner of the file.
   * @return the file owner
   */
  public UserPrincipal owner();

  /**
   * Returns the group owner of the file.
   * @return the file group owner
   */
  public GroupPrincipal group();

  /**
   * Returns the permissions of the file.
   * @return the file permissions
   */
  public Set<PosixFilePermission> permissions();
}
