import java.text.DateFormatSymbols;

/**
 * `DateFormatSymbols` is a public class for encapsulating localizable date-time formatting data, such as the names of the months, the names of the days of the week, and the time zone data.
 */
public class DateFormatSymbols extends Serializable, Cloneable {

  /**
   * Construct a DateFormatSymbols object by loading format data from resources for the default `FORMAT` locale.
   * @throws java.util.MissingResourceException if the resources for the default locale cannot be found or cannot be loaded.
   */
  public DateFormatSymbols();

  /**
   * Construct a DateFormatSymbols object by loading format data from resources for the given locale.
   * @param locale the desired locale
   * @throws java.util.MissingResourceException if the resources for the specified locale cannot be found or cannot be loaded.
   * @throws NullPointerException if `locale` is null
   */
  public DateFormatSymbols(Locale locale);

  /**
   * Returns an array of all locales for which the `getInstance` methods of this class can return localized instances.
   * @return An array of locales for which localized `DateFormatSymbols` instances are available.
   */
  public static Locale[] getAvailableLocales();

  /**
   * Gets the `DateFormatSymbols` instance for the default locale.
   * @return a `DateFormatSymbols` instance.
   */
  public static DateFormatSymbols getInstance();

  /**
   * Gets the `DateFormatSymbols` instance for the specified locale.
   * @param locale the given locale.
   * @return a `DateFormatSymbols` instance.
   * @throws NullPointerException if `locale` is null
   */
  public static DateFormatSymbols getInstance(Locale locale);

  /**
   * Gets era strings.
   * @return the era strings.
   */
  public String[] getEras();

  /**
   * Sets era strings.
   * @param newEras the new era strings.
   */
  public void setEras(String[] newEras);

  /**
   * Gets month strings.
   * @return the month strings.
   */
  public String[] getMonths();

  /**
   * Sets month strings.
   * @param newMonths the new month strings. The array should be indexed by `Calendar.JANUARY`, `Calendar.FEBRUARY`, etc.
   */
  public void setMonths(String[] newMonths);

  /**
   * Gets short month strings.
   * @return the short month strings.
   */
  public String[] getShortMonths();

  /**
   * Sets short month strings.
   * @param newShortMonths the new short month strings. The array should be indexed by `Calendar.JANUARY`, `Calendar.FEBRUARY`, etc.
   */
  public void setShortMonths(String[] newShortMonths);

  /**
   * Gets weekday strings.
   * @return the weekday strings. Use `Calendar.SUNDAY`, `Calendar.MONDAY`, etc. to index the result array.
   */
  public String[] getWeekdays();

  /**
   * Sets weekday strings.
   * @param newWeekdays the new weekday strings. The array should be indexed by `Calendar.SUNDAY`, `Calendar.MONDAY`, etc.
   */
  public void setWeekdays(String[] newWeekdays);

  /**
   * Gets short weekday strings.
   * @return the short weekday strings. Use `Calendar.SUNDAY`, `Calendar.MONDAY`, etc. to index the result array.
   */
  public String[] getShortWeekdays();

  /**
   * Sets short weekday strings.
   * @param newShortWeekdays the new short weekday strings. The array should be indexed by `Calendar.SUNDAY`, `Calendar.MONDAY`, etc.
   */
  public void setShortWeekdays(String[] newShortWeekdays);

  /**
   * Gets ampm strings.
   * @return the ampm strings.
   */
  public String[] getAmPmStrings();

  /**
   * Sets ampm strings.
   * @param newAmpms the new ampm strings.
   */
  public void setAmPmStrings(String[] newAmpms);

  /**
   * Gets time zone strings.
   * @return the time zone strings.
   */
  public String[][] getZoneStrings();

  /**
   * Sets time zone strings.
   * @param newZoneStrings the new time zone strings.
   * @throws IllegalArgumentException if the length of any row in `newZoneStrings` is less than 5
   * @throws NullPointerException if `newZoneStrings` is null
   */
  public void setZoneStrings(String[][] newZoneStrings);

  /**
   * Gets localized date-time pattern characters.
   * @return the localized date-time pattern characters.
   */
  public String getLocalPatternChars();

  /**
   * Sets localized date-time pattern characters.
   * @param newLocalPatternChars the new localized date-time pattern characters.
   */
  public void setLocalPatternChars(String newLocalPatternChars);

  /**
   * Overrides Cloneable
   */
  public Object clone();

  /**
   * Returns the hash code for this `DateFormatSymbols`.
   */
  public int hashCode();

  /**
   * Compares the specified object with this `DateFormatSymbols` for equality.
   * @param obj object to be compared for equality
   * @return `true` if the specified object is equal to this `DateFormatSymbols`
   */
  public boolean equals(Object obj);
}
