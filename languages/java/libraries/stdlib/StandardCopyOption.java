import java.nio.file.StandardCopyOption;

/**
 * Defines the standard copy options.
 */
public class StandardCopyOption extends CopyOption {

  /**
   * Return the StandardCopyOption constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static StandardCopyOption[] values();

  /**
   * Look up a StandardCopyOption constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static StandardCopyOption valueOf(String name);

  /**
   * Replace an existing file if it exists.
   */
  public static final StandardCopyOption REPLACE_EXISTING;

  /**
   * Copy attributes to the new file.
   */
  public static final StandardCopyOption COPY_ATTRIBUTES;

  /**
   * Move the file as an atomic file system operation.
   */
  public static final StandardCopyOption ATOMIC_MOVE;
}
