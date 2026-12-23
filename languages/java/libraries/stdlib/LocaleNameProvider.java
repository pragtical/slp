import java.util.spi.LocaleNameProvider;

/**
 * An abstract class for service providers that provide localized names for the `Locale` class.
 */
public class LocaleNameProvider extends LocaleServiceProvider {

  /**
   * Returns a localized name for the given IETF BCP47 language code and the given locale that is appropriate for display to the user.
   * @param languageCode the language code string in the form of two to eight lower-case letters between 'a' (U+0061) and 'z' (U+007A)
   * @param locale the desired locale
   * @return the name of the given language code for the specified locale, or null if it's not available.
   * @throws NullPointerException if `languageCode` or `locale` is null
   * @throws IllegalArgumentException if `languageCode` is not in the form of two or three lower-case letters, or `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public String getDisplayLanguage(String languageCode, Locale locale);

  /**
   * Returns a localized name for the given IETF BCP47 script code and the given locale that is appropriate for display to the user.
   * @param scriptCode the four letter script code string in the form of title-case letters (the first letter is upper-case character between 'A' (U+0041) and 'Z' (U+005A) followed by three lower-case character between 'a' (U+0061) and 'z' (U+007A)).
   * @param locale the desired locale
   * @return the name of the given script code for the specified locale, or null if it's not available.
   * @throws NullPointerException if `scriptCode` or `locale` is null
   * @throws IllegalArgumentException if `scriptCode` is not in the form of four title case letters, or `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public String getDisplayScript(String scriptCode, Locale locale);

  /**
   * Returns a localized name for the given IETF BCP47 region code (either ISO 3166 country code or UN M.49 area codes) and the given locale that is appropriate for display to the user.
   * @param countryCode the country(region) code string in the form of two upper-case letters between 'A' (U+0041) and 'Z' (U+005A) or the UN M.49 area code in the form of three digit letters between '0' (U+0030) and '9' (U+0039).
   * @param locale the desired locale
   * @return the name of the given country code for the specified locale, or null if it's not available.
   * @throws NullPointerException if `countryCode` or `locale` is null
   * @throws IllegalArgumentException if `countryCode` is not in the form of two upper-case letters or three digit letters, or `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public String getDisplayCountry(String countryCode, Locale locale);

  /**
   * Returns a localized name for the given variant code and the given locale that is appropriate for display to the user.
   * @param variant the variant string
   * @param locale the desired locale
   * @return the name of the given variant string for the specified locale, or null if it's not available.
   * @throws NullPointerException if `variant` or `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public String getDisplayVariant(String variant, Locale locale);

  /**
   * Returns a localized name for the given `Unicode extension` key, and the given locale that is appropriate for display to the user.
   * @param key the Unicode Extension key, not null.
   * @param locale the desired locale, not null.
   * @return the name of the given key string for the specified locale, or null if it's not available.
   * @throws NullPointerException if `key` or `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public String getDisplayUnicodeExtensionKey(String key, Locale locale);

  /**
   * Returns a localized name for the given `Unicode extension` type, and the given locale that is appropriate for display to the user.
   * @param type the Unicode Extension type, not null.
   * @param key the Unicode Extension key for this `type`, not null.
   * @param locale the desired locale, not null.
   * @return the name of the given type string for the specified locale, or null if it's not available.
   * @throws NullPointerException if `key`, `type` or `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public String getDisplayUnicodeExtensionType(String type, String key, Locale locale);
}
