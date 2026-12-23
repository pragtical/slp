import java.nio.file.FileVisitor;

/**
 * A visitor of files.
 */
public interface FileVisitor {

  /**
   * Invoked for a directory before entries in the directory are visited.
   * @param dir a reference to the directory
   * @param attrs the directory's basic attributes
   * @return the visit result
   * @throws IOException if an I/O error occurs
   */
  public FileVisitResult preVisitDirectory(T dir, BasicFileAttributes attrs);

  /**
   * Invoked for a file in a directory.
   * @param file a reference to the file
   * @param attrs the file's basic attributes
   * @return the visit result
   * @throws IOException if an I/O error occurs
   */
  public FileVisitResult visitFile(T file, BasicFileAttributes attrs);

  /**
   * Invoked for a file that could not be visited.
   * @param file a reference to the file
   * @param exc the I/O exception that prevented the file from being visited
   * @return the visit result
   * @throws IOException if an I/O error occurs
   */
  public FileVisitResult visitFileFailed(T file, IOException exc);

  /**
   * Invoked for a directory after entries in the directory, and all of their descendants, have been visited.
   * @param dir a reference to the directory
   * @param exc `null` if the iteration of the directory completes without an error; otherwise the I/O exception that caused the iteration of the directory to complete prematurely
   * @return the visit result
   * @throws IOException if an I/O error occurs
   */
  public FileVisitResult postVisitDirectory(T dir, IOException exc);
}
