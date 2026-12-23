import java.text.spi.DateFormatProvider;

/**
 * An abstract class for service providers that provide concrete implementations of the `DateFormat` class.
 */
public class DateFormatProvider extends LocaleServiceProvider {

  /**
   * Returns a new `DateFormat` instance which formats time with the given formatting style for the specified locale.
   * @param style the given formatting style. Either one of `DateFormat.SHORT`, `DateFormat.MEDIUM`, `DateFormat.LONG`, or `DateFormat.FULL`.
   * @param locale the desired locale.
   * @throws IllegalArgumentException if `style` is invalid, or if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @throws NullPointerException if `locale` is null
   * @return a time formatter.
   */
  public DateFormat getTimeInstance(int style, Locale locale);

  /**
   * Returns a new `DateFormat` instance which formats date with the given formatting style for the specified locale.
   * @param style the given formatting style. Either one of `DateFormat.SHORT`, `DateFormat.MEDIUM`, `DateFormat.LONG`, or `DateFormat.FULL`.
   * @param locale the desired locale.
   * @throws IllegalArgumentException if `style` is invalid, or if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @throws NullPointerException if `locale` is null
   * @return a date formatter.
   */
  public DateFormat getDateInstance(int style, Locale locale);

  /**
   * Returns a new `DateFormat` instance which formats date and time with the given formatting style for the specified locale.
   * @param dateStyle the given date formatting style. Either one of `DateFormat.SHORT`, `DateFormat.MEDIUM`, `DateFormat.LONG`, or `DateFormat.FULL`.
   * @param timeStyle the given time formatting style. Either one of `DateFormat.SHORT`, `DateFormat.MEDIUM`, `DateFormat.LONG`, or `DateFormat.FULL`.
   * @param locale the desired locale.
   * @throws IllegalArgumentException if `dateStyle` or `timeStyle` is invalid, or if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @throws NullPointerException if `locale` is null
   * @return a date/time formatter.
   */
  public DateFormat getDateTimeInstance(int dateStyle, int timeStyle, Locale locale);
}
