import java.util.spi.TimeZoneNameProvider;

/**
 * An abstract class for service providers that provide localized time zone names for the `TimeZone` class.
 */
public class TimeZoneNameProvider extends LocaleServiceProvider {

  /**
   * Returns a name for the given time zone ID that's suitable for presentation to the user in the specified locale.
   * @param ID a time zone ID string
   * @param daylight if true, return the daylight saving name.
   * @param style either `TimeZone.LONG` or `TimeZone.SHORT`
   * @param locale the desired locale
   * @return the human-readable name of the given time zone in the given locale, or null if it's not available.
   * @throws IllegalArgumentException if `style` is invalid, or `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @throws NullPointerException if `ID` or `locale` is null
   */
  public String getDisplayName(String ID, boolean daylight, int style, Locale locale);

  /**
   * Returns a generic name for the given time zone `ID` that's suitable for presentation to the user in the specified `locale`.
   * @param ID a time zone ID string
   * @param style either `TimeZone.LONG` or `TimeZone.SHORT`
   * @param locale the desired locale
   * @return the human-readable generic name of the given time zone in the given locale, or `null` if it's not available.
   * @throws IllegalArgumentException if `style` is invalid, or `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @throws NullPointerException if `ID` or `locale` is `null`
   */
  public String getGenericDisplayName(String ID, int style, Locale locale);
}
