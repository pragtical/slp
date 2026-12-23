import java.nio.file.attribute.BasicFileAttributes;

/**
 * Basic attributes associated with a file in a file system.
 */
public interface BasicFileAttributes {

  /**
   * Returns the time of last modification.
   * @return a `FileTime` representing the time the file was last modified
   */
  public FileTime lastModifiedTime();

  /**
   * Returns the time of last access.
   * @return a `FileTime` representing the time of last access
   */
  public FileTime lastAccessTime();

  /**
   * Returns the creation time.
   * @return a `FileTime` representing the time the file was created
   */
  public FileTime creationTime();

  /**
   * Tells whether the file is a regular file with opaque content.
   * @return `true` if the file is a regular file with opaque content
   */
  public boolean isRegularFile();

  /**
   * Tells whether the file is a directory.
   * @return `true` if the file is a directory
   */
  public boolean isDirectory();

  /**
   * Tells whether the file is a symbolic link.
   * @return `true` if the file is a symbolic link
   */
  public boolean isSymbolicLink();

  /**
   * Tells whether the file is something other than a regular file, directory, or symbolic link.
   * @return `true` if the file something other than a regular file, directory or symbolic link
   */
  public boolean isOther();

  /**
   * Returns the size of the file (in bytes).
   * @return the file size, in bytes
   */
  public long size();

  /**
   * Returns an object that uniquely identifies the given file, or `null` if a file key is not available.
   * @return an object that uniquely identifies the given file, or `null`
   */
  public Object fileKey();
}
