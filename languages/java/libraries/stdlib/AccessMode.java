import java.nio.file.AccessMode;

/**
 * Defines access modes used to test the accessibility of a file.
 */
public class AccessMode {

  /**
   * Return the AccessMode constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static AccessMode[] values();

  /**
   * Look up a AccessMode constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static AccessMode valueOf(String name);

  /**
   * Test read access.
   */
  public static final AccessMode READ;

  /**
   * Test write access.
   */
  public static final AccessMode WRITE;

  /**
   * Test execute access.
   */
  public static final AccessMode EXECUTE;
}
