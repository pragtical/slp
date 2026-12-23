import java.util.Locale;

/**
 * A `Locale` represents a specific geographical, political, or cultural region.
 */
public class Locale extends Cloneable, Serializable {

  /**
   * Useful constant for language.
   */
  public static final Locale ENGLISH;

  /**
   * Useful constant for language.
   */
  public static final Locale FRENCH;

  /**
   * Useful constant for language.
   */
  public static final Locale GERMAN;

  /**
   * Useful constant for language.
   */
  public static final Locale ITALIAN;

  /**
   * Useful constant for language.
   */
  public static final Locale JAPANESE;

  /**
   * Useful constant for language.
   */
  public static final Locale KOREAN;

  /**
   * Useful constant for language.
   */
  public static final Locale CHINESE;

  /**
   * Useful constant for language.
   */
  public static final Locale SIMPLIFIED_CHINESE;

  /**
   * Useful constant for language.
   */
  public static final Locale TRADITIONAL_CHINESE;

  /**
   * Useful constant for country.
   */
  public static final Locale FRANCE;

  /**
   * Useful constant for country.
   */
  public static final Locale GERMANY;

  /**
   * Useful constant for country.
   */
  public static final Locale ITALY;

  /**
   * Useful constant for country.
   */
  public static final Locale JAPAN;

  /**
   * Useful constant for country.
   */
  public static final Locale KOREA;

  /**
   * Useful constant for country.
   */
  public static final Locale UK;

  /**
   * Useful constant for country.
   */
  public static final Locale US;

  /**
   * Useful constant for country.
   */
  public static final Locale CANADA;

  /**
   * Useful constant for country.
   */
  public static final Locale CANADA_FRENCH;

  /**
   * Useful constant for the root locale.
   */
  public static final Locale ROOT;

  /**
   * Useful constant for country.
   */
  public static final Locale CHINA;

  /**
   * Useful constant for country.
   */
  public static final Locale PRC;

  /**
   * Useful constant for country.
   */
  public static final Locale TAIWAN;

  /**
   * The key for the private use extension ('x').
   */
  public static final char PRIVATE_USE_EXTENSION;

  /**
   * The key for Unicode locale extension ('u').
   */
  public static final char UNICODE_LOCALE_EXTENSION;

  /**
   * Construct a locale from language, country and variant.
   * @param language An ISO 639 alpha-2 or alpha-3 language code, or a language subtag up to 8 characters in length. See the `Locale` class description about valid language values.
   * @param country An ISO 3166 alpha-2 country code or a UN M.49 numeric-3 area code. See the `Locale` class description about valid country values.
   * @param variant Any arbitrary value used to indicate a variation of a `Locale`. See the `Locale` class description for the details.
   * @throws NullPointerException thrown if any argument is null.
   */
  public Locale(String language, String country, String variant);

  /**
   * Construct a locale from language and country.
   * @param language An ISO 639 alpha-2 or alpha-3 language code, or a language subtag up to 8 characters in length. See the `Locale` class description about valid language values.
   * @param country An ISO 3166 alpha-2 country code or a UN M.49 numeric-3 area code. See the `Locale` class description about valid country values.
   * @throws NullPointerException thrown if either argument is null.
   */
  public Locale(String language, String country);

  /**
   * Construct a locale from a language code.
   * @param language An ISO 639 alpha-2 or alpha-3 language code, or a language subtag up to 8 characters in length. See the `Locale` class description about valid language values.
   * @throws NullPointerException thrown if argument is null.
   */
  public Locale(String language);

  /**
   * Obtains a locale from language, country and variant.
   * @param language A language code. See the `Locale` class description of `language` values.
   * @param country A country code. See the `Locale` class description of `country` values.
   * @param variant Any arbitrary value used to indicate a variation of a `Locale`. See the `Locale` class description of `variant` values.
   * @throws NullPointerException thrown if any argument is null.
   * @return A `Locale` object
   */
  public static Locale of(String language, String country, String variant);

  /**
   * Obtains a locale from language and country.
   * @param language A language code. See the `Locale` class description of `language` values.
   * @param country A country code. See the `Locale` class description of `country` values.
   * @throws NullPointerException thrown if either argument is null.
   * @return A `Locale` object
   */
  public static Locale of(String language, String country);

  /**
   * Obtains a locale from a language code.
   * @param language A language code. See the `Locale` class description of `language` values.
   * @throws NullPointerException thrown if argument is null.
   * @return A `Locale` object
   */
  public static Locale of(String language);

  /**
   * Gets the current value of the `default locale` for this instance of the Java Virtual Machine.
   * @return the default locale for this instance of the Java Virtual Machine
   */
  public static Locale getDefault();

  /**
   * Gets the current value of the `default locale` for the specified Category for this instance of the Java Virtual Machine.
   * @param category the specified category to get the default locale
   * @throws NullPointerException if category is null
   * @return the default locale for the specified Category for this instance of the Java Virtual Machine
   */
  public static Locale getDefault(Locale.Category category);

  /**
   * Sets the `default locale` for this instance of the Java Virtual Machine.
   * @throws NullPointerException if `newLocale` is null
   * @param newLocale the new default locale
   */
  public static void setDefault(Locale newLocale);

  /**
   * Sets the `default locale` for the specified Category for this instance of the Java Virtual Machine.
   * @param category the specified category to set the default locale
   * @param newLocale the new default locale
   * @throws NullPointerException if category and/or newLocale is null
   */
  public static void setDefault(Locale.Category category, Locale newLocale);

  /**
   * Returns an array of available locales.
   */
  public static Locale[] getAvailableLocales();

  /**
   * Returns a stream of available locales.
   */
  public static Stream<Locale> availableLocales();

  /**
   * Returns a list of all 2-letter country codes defined in ISO 3166.
   * @return An array of ISO 3166 two-letter country codes.
   */
  public static String[] getISOCountries();

  /**
   * Returns an unmodifiable `Set` of ISO3166 country codes for the specified type.
   * @param type `Locale.IsoCountryCode` specified ISO code type.
   * @throws NullPointerException if type is null
   */
  public static Set<String> getISOCountries(IsoCountryCode type);

  /**
   * Returns a list of all 2-letter language codes defined in ISO 639.
   * @return An array of ISO 639 two-letter language codes.
   */
  public static String[] getISOLanguages();

  /**
   * Returns the language code of this Locale.
   * @return The language code, or the empty string if none is defined.
   */
  public String getLanguage();

  /**
   * Returns the script for this locale, which should either be the empty string or an ISO 15924 4-letter script code.
   * @return The script code, or the empty string if none is defined.
   */
  public String getScript();

  /**
   * Returns the country/region code for this locale, which should either be the empty string, an uppercase ISO 3166 2-letter code, or a UN M.49 3-digit code.
   * @return The country/region code, or the empty string if none is defined.
   */
  public String getCountry();

  /**
   * Returns the variant code for this locale.
   * @return The variant code, or the empty string if none is defined.
   */
  public String getVariant();

  /**
   * Returns `true` if this `Locale` has any `extensions`.
   * @return `true` if this `Locale` has any extensions
   */
  public boolean hasExtensions();

  /**
   * Returns a copy of this `Locale` with no `extensions`.
   * @return a copy of this `Locale` with no extensions, or `this` if `this` has no extensions
   */
  public Locale stripExtensions();

  /**
   * Returns the extension (or private use) value associated with the specified key, or null if there is no extension associated with the key.
   * @param key the extension key
   * @return The extension, or null if this locale defines no extension for the specified key.
   * @throws IllegalArgumentException if key is not well-formed
   */
  public String getExtension(char key);

  /**
   * Returns the set of extension keys associated with this locale, or the empty set if it has no extensions.
   * @return The set of extension keys, or the empty set if this locale has no extensions.
   */
  public Set<Character> getExtensionKeys();

  /**
   * Returns the set of unicode locale attributes associated with this locale, or the empty set if it has no attributes.
   * @return The set of attributes.
   */
  public Set<String> getUnicodeLocaleAttributes();

  /**
   * Returns the Unicode locale type associated with the specified Unicode locale key for this locale.
   * @param key the Unicode locale key
   * @return The Unicode locale type associated with the key, or null if the locale does not define the key.
   * @throws IllegalArgumentException if the key is not well-formed
   * @throws NullPointerException if `key` is null
   */
  public String getUnicodeLocaleType(String key);

  /**
   * Returns the set of Unicode locale keys defined by this locale, or the empty set if this locale has none.
   * @return The set of Unicode locale keys, or the empty set if this locale has no Unicode locale keywords.
   */
  public Set<String> getUnicodeLocaleKeys();

  /**
   * Returns a string representation of this `Locale` object, consisting of language, country, variant, script, and extensions as below: <blockquote> language + "_" + country + "_" + (variant + "_#" | "#") + script + "_" + extensions </blockquote> Language is always lower case, country is always upper case, script is always title case, and extensions are always lower case.
   * @return A string representation of the Locale, for debugging.
   */
  public String toString();

  /**
   * Returns a well-formed IETF BCP 47 language tag representing this locale.
   * @return a BCP47 language tag representing the locale
   */
  public String toLanguageTag();

  /**
   * Returns a case folded IETF BCP 47 language tag.
   * @param languageTag the IETF BCP 47 language tag.
   * @throws IllformedLocaleException if `languageTag` is not well-formed
   * @throws NullPointerException if `languageTag` is `null`
   */
  public static String caseFoldLanguageTag(String languageTag);

  /**
   * Returns a locale for the specified IETF BCP 47 language tag string.
   * @param languageTag the language tag
   * @return The locale that best represents the language tag.
   * @throws NullPointerException if `languageTag` is `null`
   */
  public static Locale forLanguageTag(String languageTag);

  /**
   * Returns a three-letter abbreviation of this locale's language.
   * @throws MissingResourceException Throws MissingResourceException if three-letter language abbreviation is not available for this locale.
   */
  public String getISO3Language();

  /**
   * Returns a three-letter abbreviation of this locale's country.
   * @throws MissingResourceException Throws MissingResourceException if the three-letter country abbreviation is not available for this locale.
   */
  public String getISO3Country();

  /**
   * Returns a name for `this` locale's language that is appropriate for display to the user.
   * @return The name of the display language appropriate to the default `DISPLAY` locale.
   */
  public String getDisplayLanguage();

  /**
   * Returns a name for `this` locale's language that is appropriate for display to the user.
   * @param inLocale The locale in which to localize the display language.
   * @return The name of the display language appropriate to the given locale.
   * @throws NullPointerException if `inLocale` is `null`
   */
  public String getDisplayLanguage(Locale inLocale);

  /**
   * Returns a name for `this` locale's script that is appropriate for display to the user.
   * @return The display name of the script code appropriate to the default `DISPLAY` locale.
   */
  public String getDisplayScript();

  /**
   * Returns a name for `this` locale's script that is appropriate for display to the user.
   * @param inLocale The locale in which to localize the display script.
   * @return The display name of the script code appropriate to the given locale.
   * @throws NullPointerException if `inLocale` is `null`
   */
  public String getDisplayScript(Locale inLocale);

  /**
   * Returns a name for `this` locale's country that is appropriate for display to the user.
   * @return The name of the country appropriate to the default `DISPLAY` locale.
   */
  public String getDisplayCountry();

  /**
   * Returns a name for `this` locale's country that is appropriate for display to the user.
   * @param inLocale The locale in which to localize the display country.
   * @return The name of the country appropriate to the given locale.
   * @throws NullPointerException if `inLocale` is `null`
   */
  public String getDisplayCountry(Locale inLocale);

  /**
   * Returns a name for `this` locale's variant code that is appropriate for display to the user.
   * @return The name of the display variant code appropriate to the default `DISPLAY` locale.
   */
  public String getDisplayVariant();

  /**
   * Returns a name for `this` locale's variant code that is appropriate for display to the user.
   * @param inLocale The locale in which to localize the display variant code.
   * @return The name of the display variant code appropriate to the given locale.
   * @throws NullPointerException if `inLocale` is `null`
   */
  public String getDisplayVariant(Locale inLocale);

  /**
   * Returns a name for `this` locale that is appropriate for display to the user.
   * @return The display name appropriate to the default `DISPLAY` locale.
   */
  public String getDisplayName();

  /**
   * Returns a name for `this` locale that is appropriate for display to the user.
   * @param inLocale The locale in which to localize the display name.
   * @return The display name appropriate to the given locale.
   * @throws NullPointerException if `inLocale` is `null`
   */
  public String getDisplayName(Locale inLocale);

  /**
   * Overrides Cloneable.
   */
  public Object clone();

  /**
   * Override hashCode.
   */
  public int hashCode();

  /**
   * Returns true if this Locale is equal to another object.
   * @return true if this Locale is equal to the specified object.
   */
  public boolean equals(Object obj);

  /**
   * Returns a list of matching `Locale` instances using the filtering mechanism defined in RFC 4647.
   * @param priorityList user's Language Priority List in which each language tag is sorted in descending order based on priority or weight
   * @param locales `Locale` instances used for matching
   * @param mode filtering mode
   * @return a list of `Locale` instances for matching language tags sorted in descending order based on priority or weight, or an empty list if nothing matches. The list is modifiable.
   * @throws NullPointerException if `priorityList` or `locales` are `null`. `NullPointerException` may be thrown if any elements within either `Collection` are `null`.
   * @throws IllegalArgumentException if one or more extended language ranges are included in the given list when `FilteringMode#REJECT_EXTENDED_RANGES` is specified
   */
  public static List<Locale> filter(List<LanguageRange> priorityList, Collection<Locale> locales, FilteringMode mode);

  /**
   * Returns a list of matching `Locale` instances using the filtering mechanism defined in RFC 4647.
   * @param priorityList user's Language Priority List in which each language tag is sorted in descending order based on priority or weight
   * @param locales `Locale` instances used for matching
   * @return a list of `Locale` instances for matching language tags sorted in descending order based on priority or weight, or an empty list if nothing matches. The list is modifiable.
   * @throws NullPointerException if `priorityList` or `locales` are `null`. `NullPointerException` may be thrown if any elements within either `Collection` are `null`.
   */
  public static List<Locale> filter(List<LanguageRange> priorityList, Collection<Locale> locales);

  /**
   * Returns a list of matching languages tags using the basic filtering mechanism defined in RFC 4647.
   * @param priorityList user's Language Priority List in which each language tag is sorted in descending order based on priority or weight
   * @param tags language tags
   * @param mode filtering mode
   * @return a list of matching language tags sorted in descending order based on priority or weight, or an empty list if nothing matches. The list is modifiable.
   * @throws NullPointerException if `priorityList` or `tags` are `null`. `NullPointerException` may be thrown if any elements within either `Collection` are `null`.
   * @throws IllegalArgumentException if one or more extended language ranges are included in the given list when `FilteringMode#REJECT_EXTENDED_RANGES` is specified
   */
  public static List<String> filterTags(List<LanguageRange> priorityList, Collection<String> tags, FilteringMode mode);

  /**
   * Returns a list of matching languages tags using the basic filtering mechanism defined in RFC 4647.
   * @param priorityList user's Language Priority List in which each language tag is sorted in descending order based on priority or weight
   * @param tags language tags
   * @return a list of matching language tags sorted in descending order based on priority or weight, or an empty list if nothing matches. The list is modifiable.
   * @throws NullPointerException if `priorityList` or `tags` are `null`. `NullPointerException` may be thrown if any elements within either `Collection` are `null`.
   */
  public static List<String> filterTags(List<LanguageRange> priorityList, Collection<String> tags);

  /**
   * Returns a `Locale` instance for the best-matching language tag using the lookup mechanism defined in RFC 4647.
   * @param priorityList user's Language Priority List in which each language tag is sorted in descending order based on priority or weight
   * @param locales `Locale` instances used for matching
   * @return the best matching `Locale` instance chosen based on priority or weight, or `null` if nothing matches.
   * @throws NullPointerException if `priorityList` or `locales` are `null`. `NullPointerException` may be thrown if any elements within either `Collection` are `null`.
   */
  public static Locale lookup(List<LanguageRange> priorityList, Collection<Locale> locales);

  /**
   * Returns the best-matching language tag using the lookup mechanism defined in RFC 4647.
   * @param priorityList user's Language Priority List in which each language tag is sorted in descending order based on priority or weight
   * @param tags language tags used for matching
   * @return the best matching language tag chosen based on priority or weight, or `null` if nothing matches.
   * @throws NullPointerException if `priorityList` or `tags` are `null`. `NullPointerException` may be thrown if any elements within either `Collection` are `null`.
   */
  public static String lookupTag(List<LanguageRange> priorityList, Collection<String> tags);
}
