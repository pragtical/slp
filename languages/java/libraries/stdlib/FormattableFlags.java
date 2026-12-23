import java.util.FormattableFlags;

/**
 * FormattableFlags are passed to the `Formattable.formatTo()` method and modify the output format for `Formattables`.
 */
public class FormattableFlags {

  /**
   * Left-justifies the output.
   */
  public static final int LEFT_JUSTIFY;

  /**
   * Converts the output to upper case according to the rules of the `locale` given during creation of the `formatter` argument of the `formatTo()` method.
   */
  public static final int UPPERCASE;

  /**
   * Requires the output to use an alternate form.
   */
  public static final int ALTERNATE;
}
