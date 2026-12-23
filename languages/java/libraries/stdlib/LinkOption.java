import java.nio.file.LinkOption;

/**
 * Defines the options as to how symbolic links are handled.
 */
public class LinkOption extends OpenOption, CopyOption {

  /**
   * Return the LinkOption constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static LinkOption[] values();

  /**
   * Look up a LinkOption constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static LinkOption valueOf(String name);

  /**
   * Do not follow symbolic links.
   */
  public static final LinkOption NOFOLLOW_LINKS;
}
