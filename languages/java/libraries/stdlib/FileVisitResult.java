import java.nio.file.FileVisitResult;

/**
 * The result type of a `FileVisitor`.
 */
public class FileVisitResult {

  /**
   * Return the FileVisitResult constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static FileVisitResult[] values();

  /**
   * Look up a FileVisitResult constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static FileVisitResult valueOf(String name);

  /**
   * Continue.
   */
  public static final FileVisitResult CONTINUE;

  /**
   * Terminate.
   */
  public static final FileVisitResult TERMINATE;

  /**
   * Continue without visiting the entries in this directory.
   */
  public static final FileVisitResult SKIP_SUBTREE;

  /**
   * Continue without visiting the siblings of this file or directory.
   */
  public static final FileVisitResult SKIP_SIBLINGS;
}
