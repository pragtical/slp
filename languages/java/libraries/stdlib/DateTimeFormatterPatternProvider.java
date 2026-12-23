import java.time.format.DateTimeFormatterPatternProvider;

/**
 * Service Provider Interface for retrieving localized patterns used by `DateTimeFormatter` and `DateTimeFormatterBuilder` classes.
 */
public class DateTimeFormatterPatternProvider extends LocaleServiceProvider {

  /**
   * {@return the localized pattern string for the date style, time style, calendar type, and locale}
   * @param dateStyle `FormatStyle` representing date style. `null` for time-only pattern
   * @param timeStyle `FormatStyle` representing time style. `null` for date-only pattern
   * @param locale `Locale` used to obtain the localized pattern. Non-null.
   * @param calType Non-null `String` representing a CLDR/LDML calendar type, such as "japanese", "iso8601".
   * @throws IllegalArgumentException if both `dateStyle` and `timeStyle` are `null`.
   * @throws DateTimeException if no formatting pattern is available for the specified arguments.
   * @throws NullPointerException if `calType` or `locale` is `null`.
   */
  public String getDateTimeFormatterPattern(FormatStyle dateStyle, FormatStyle timeStyle, String calType, Locale locale);

  /**
   * {@return the localized pattern string for the requested template, calendar type, and locale}
   * @param requestedTemplate requested template, Non-null.
   * @param calType Non-null `String` representing a CLDR/LDML calendar type, such as "japanese", "iso8601".
   * @param locale the `Locale` used to obtain the localized pattern. Non-null.
   * @throws IllegalArgumentException if `requestedTemplate` does not match the regular expression syntax described in `appendLocalized(String)`.
   * @throws DateTimeException if no formatting pattern is available for the specified arguments.
   * @throws NullPointerException if `requestedTemplate`, `calType`, or `locale` is `null`.
   */
  public String getDateTimeFormatterPattern(String requestedTemplate, String calType, Locale locale);
}
