import java.nio.file.FileVisitOption;

/**
 * Defines the file tree traversal options.
 */
public class FileVisitOption {

  /**
   * Return the FileVisitOption constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static FileVisitOption[] values();

  /**
   * Look up a FileVisitOption constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static FileVisitOption valueOf(String name);

  /**
   * Follow symbolic links.
   */
  public static final FileVisitOption FOLLOW_LINKS;
}
