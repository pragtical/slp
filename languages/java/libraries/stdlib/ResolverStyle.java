import java.time.format.ResolverStyle;

/**
 * Enumeration of different ways to resolve dates and times.
 */
public class ResolverStyle {

  /**
   * Return the ResolverStyle constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static ResolverStyle[] values();

  /**
   * Look up a ResolverStyle constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static ResolverStyle valueOf(String name);

  /**
   * Style to resolve dates and times strictly.
   */
  public static final ResolverStyle STRICT;

  /**
   * Style to resolve dates and times in a smart, or intelligent, manner.
   */
  public static final ResolverStyle SMART;

  /**
   * Style to resolve dates and times leniently.
   */
  public static final ResolverStyle LENIENT;
}
