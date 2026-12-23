import java.nio.file.SimpleFileVisitor;

/**
 * A simple visitor of files with default behavior to visit all files and to re-throw I/O errors.
 */
public class SimpleFileVisitor extends FileVisitor {

  /**
   * Invoked for a directory before entries in the directory are visited.
   */
  public FileVisitResult preVisitDirectory(T dir, BasicFileAttributes attrs);

  /**
   * Invoked for a file in a directory.
   */
  public FileVisitResult visitFile(T file, BasicFileAttributes attrs);

  /**
   * Invoked for a file that could not be visited.
   */
  public FileVisitResult visitFileFailed(T file, IOException exc);

  /**
   * Invoked for a directory after entries in the directory, and all of their descendants, have been visited.
   */
  public FileVisitResult postVisitDirectory(T dir, IOException exc);
}
