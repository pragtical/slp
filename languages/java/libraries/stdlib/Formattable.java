import java.util.Formattable;

/**
 * The `Formattable` interface must be implemented by any class that needs to perform custom formatting using the `'s'` conversion specifier of `java.util.Formatter`.
 */
public interface Formattable {

  /**
   * Formats the object using the provided `formatter`.
   * @param formatter The `formatter`. Implementing classes may call `formatter.out()` or `formatter.locale()` to obtain the `Appendable` or `Locale` used by this `formatter` respectively.
   * @throws IllegalFormatException If any of the parameters are invalid. For specification of all possible formatting errors, see the Details section of the formatter class specification.
   */
  public void formatTo(Formatter formatter, int flags, int width, int precision);
}
