import java.util.TimeZone;

/**
 * `TimeZone` represents a time zone offset, and also figures out daylight savings.
 */
public class TimeZone extends Serializable, Cloneable {

  /**
   * A style specifier for `getDisplayName()` indicating a short name, such as "PST."
   */
  public static final int SHORT;

  /**
   * A style specifier for `getDisplayName()` indicating a long name, such as "Pacific Standard Time."
   */
  public static final int LONG;

  /**
   * Gets the time zone offset, for current date, modified in case of daylight savings.
   * @param era the era of the given date.
   * @param year the year in the given date.
   * @param month the month in the given date. Month is 0-based. e.g., 0 for January.
   * @param day the day-in-month of the given date.
   * @param dayOfWeek the day-of-week of the given date.
   * @param milliseconds the milliseconds in day in standard local time.
   * @return the offset in milliseconds to add to GMT to get local time.
   */
  public int getOffset(int era, int year, int month, int day, int dayOfWeek, int milliseconds);

  /**
   * Returns the offset of this time zone from UTC at the specified date.
   * @param date the date represented in milliseconds since January 1, 1970 00:00:00 GMT
   * @return the amount of time in milliseconds to add to UTC to get local time.
   */
  public int getOffset(long date);

  /**
   * Sets the base time zone offset to GMT.
   * @param offsetMillis the given base time zone offset to GMT.
   */
  public void setRawOffset(int offsetMillis);

  /**
   * Returns the amount of time in milliseconds to add to UTC to get standard time in this time zone.
   * @return the amount of raw offset time in milliseconds to add to UTC.
   */
  public int getRawOffset();

  /**
   * Gets the ID of this time zone.
   * @return the ID of this time zone.
   */
  public String getID();

  /**
   * Sets the time zone ID.
   * @param ID the new time zone ID.
   * @throws NullPointerException This method may throw a `NullPointerException` if `ID` is `null`
   */
  public void setID(String ID);

  /**
   * Returns a long standard time name of this `TimeZone` suitable for presentation to the user in the default locale.
   * @return the human-readable name of this time zone in the default locale.
   */
  public String getDisplayName();

  /**
   * Returns a long standard time name of this `TimeZone` suitable for presentation to the user in the specified `locale`.
   * @param locale the locale in which to supply the display name.
   * @return the human-readable name of this time zone in the given locale.
   * @throws NullPointerException if `locale` is `null`.
   */
  public String getDisplayName(Locale locale);

  /**
   * Returns a name in the specified `style` of this `TimeZone` suitable for presentation to the user in the default locale.
   * @param daylight `true` specifying a Daylight Saving Time name, or `false` specifying a Standard Time name
   * @param style either `#LONG` or `#SHORT`
   * @return the human-readable name of this time zone in the default locale.
   * @throws IllegalArgumentException if `style` is invalid.
   */
  public String getDisplayName(boolean daylight, int style);

  /**
   * Returns a name in the specified `style` of this `TimeZone` suitable for presentation to the user in the specified `locale`.
   * @param daylight `true` specifying a Daylight Saving Time name, or `false` specifying a Standard Time name
   * @param style either `#LONG` or `#SHORT`
   * @param locale the locale in which to supply the display name.
   * @return the human-readable name of this time zone in the given locale.
   * @throws IllegalArgumentException This method may throw an `IllegalArgumentException` if `style` is invalid.
   * @throws NullPointerException This method may throw a `NullPointerException` if `ID` is `null`
   */
  public String getDisplayName(boolean daylight, int style, Locale locale);

  /**
   * Returns the amount of time to be added to local standard time to get local wall clock time.
   * @return the amount of saving time in milliseconds
   */
  public int getDSTSavings();

  /**
   * Queries if this `TimeZone` uses Daylight Saving Time.
   * @return `true` if this `TimeZone` uses Daylight Saving Time, `false`, otherwise.
   */
  public boolean useDaylightTime();

  /**
   * Returns `true` if this `TimeZone` is currently in Daylight Saving Time, or if a transition from Standard Time to Daylight Saving Time occurs at any future time.
   * @return `true` if this `TimeZone` is currently in Daylight Saving Time, or if a transition from Standard Time to Daylight Saving Time occurs at any future time; `false` otherwise.
   */
  public boolean observesDaylightTime();

  /**
   * Queries if the given `date` is in Daylight Saving Time in this time zone.
   * @param date the given Date.
   * @return `true` if the given date is in Daylight Saving Time, `false`, otherwise.
   * @throws NullPointerException This method may throw a `NullPointerException` if `date` is `null`
   */
  public boolean inDaylightTime(Date date);

  /**
   * Gets the `TimeZone` for the given ID.
   * @param ID the ID for a `TimeZone`, either an abbreviation such as "PST", a full name such as "America/Los_Angeles", or a custom ID such as "GMT-8:00". Note that the support of abbreviations is for JDK 1.1.x compatibility only and full names should be used.
   * @return the specified `TimeZone`, or the GMT zone if the given ID cannot be understood.
   * @throws NullPointerException if `ID` is `null`
   */
  public static TimeZone getTimeZone(String ID);

  /**
   * Gets the `TimeZone` for the given `zoneId`.
   * @param zoneId a `ZoneId` from which the time zone ID is obtained
   * @return the specified `TimeZone`, or the GMT zone if the given ID cannot be understood.
   * @throws NullPointerException if `zoneId` is `null`
   */
  public static TimeZone getTimeZone(ZoneId zoneId);

  /**
   * Converts this `TimeZone` object to a `ZoneId`.
   * @return a `ZoneId` representing the same time zone as this `TimeZone`
   */
  public ZoneId toZoneId();

  /**
   * Gets the available IDs according to the given time zone offset in milliseconds.
   * @param rawOffset the given time zone GMT offset in milliseconds.
   * @return an array of IDs, where the time zone for that ID has the specified GMT offset. For example, "America/Phoenix" and "America/Denver" both have GMT-07:00, but differ in daylight saving behavior.
   */
  public static String[] getAvailableIDs(int rawOffset);

  /**
   * Returns an array of the available IDs supported.
   */
  public static String[] getAvailableIDs();

  /**
   * Gets the available IDs according to the given time zone offset in milliseconds.
   * @param rawOffset the given time zone GMT offset in milliseconds.
   * @return a stream of IDs, where the time zone for that ID has the specified GMT offset. For example, "America/Phoenix" and "America/Denver" both have GMT-07:00, but differ in daylight saving behavior.
   */
  public static Stream<String> availableIDs(int rawOffset);

  /**
   * Returns a stream of the available IDs supported.
   */
  public static Stream<String> availableIDs();

  /**
   * Gets the default `TimeZone` of the Java virtual machine.
   * @return the default `TimeZone`
   */
  public static TimeZone getDefault();

  /**
   * Sets the `TimeZone` that is returned by the `getDefault` method.
   * @param zone the new default `TimeZone`, or null
   */
  public static void setDefault(TimeZone zone);

  /**
   * Returns true if this zone has the same rule and offset as another zone.
   * @param other the `TimeZone` object to be compared with
   * @return true if the other zone is not null and is the same as this one, with the possible exception of the ID
   */
  public boolean hasSameRules(TimeZone other);

  /**
   * Creates a copy of this `TimeZone`.
   * @return a clone of this `TimeZone`
   */
  public Object clone();
}
