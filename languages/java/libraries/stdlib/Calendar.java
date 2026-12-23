import java.util.Calendar;

/**
 * The `Calendar` class is an abstract class that provides methods for converting between a specific instant in time and a set of `calendar fields` such as `YEAR`, `MONTH`, `DAY_OF_MONTH`, `HOUR`, and so on, and for manipulating the calendar fields, such as getting the date of the next week.
 */
public class Calendar extends Serializable, Cloneable, Comparable {

  /**
   * Field number for `get` and `set` indicating the era, e.g., AD or BC in the Julian calendar.
   */
  public static final int ERA;

  /**
   * Field number for `get` and `set` indicating the year.
   */
  public static final int YEAR;

  /**
   * Field number for `get` and `set` indicating the month.
   */
  public static final int MONTH;

  /**
   * Field number for `get` and `set` indicating the week number within the current year.
   */
  public static final int WEEK_OF_YEAR;

  /**
   * Field number for `get` and `set` indicating the week number within the current month.
   */
  public static final int WEEK_OF_MONTH;

  /**
   * Field number for `get` and `set` indicating the day of the month.
   */
  public static final int DATE;

  /**
   * Field number for `get` and `set` indicating the day of the month.
   */
  public static final int DAY_OF_MONTH;

  /**
   * Field number for `get` and `set` indicating the day number within the current year.
   */
  public static final int DAY_OF_YEAR;

  /**
   * Field number for `get` and `set` indicating the day of the week.
   */
  public static final int DAY_OF_WEEK;

  /**
   * Field number for `get` and `set` indicating the ordinal number of the day of the week within the current month.
   */
  public static final int DAY_OF_WEEK_IN_MONTH;

  /**
   * Field number for `get` and `set` indicating whether the `HOUR` is before or after noon.
   */
  public static final int AM_PM;

  /**
   * Field number for `get` and `set` indicating the hour of the morning or afternoon.
   */
  public static final int HOUR;

  /**
   * Field number for `get` and `set` indicating the hour of the day.
   */
  public static final int HOUR_OF_DAY;

  /**
   * Field number for `get` and `set` indicating the minute within the hour.
   */
  public static final int MINUTE;

  /**
   * Field number for `get` and `set` indicating the second within the minute.
   */
  public static final int SECOND;

  /**
   * Field number for `get` and `set` indicating the millisecond within the second.
   */
  public static final int MILLISECOND;

  /**
   * Field number for `get` and `set` indicating the raw offset from GMT in milliseconds.
   */
  public static final int ZONE_OFFSET;

  /**
   * Field number for `get` and `set` indicating the daylight saving offset in milliseconds.
   */
  public static final int DST_OFFSET;

  /**
   * The number of distinct fields recognized by `get` and `set`.
   */
  public static final int FIELD_COUNT;

  /**
   * Value of the `#DAY_OF_WEEK` field indicating Sunday.
   */
  public static final int SUNDAY;

  /**
   * Value of the `#DAY_OF_WEEK` field indicating Monday.
   */
  public static final int MONDAY;

  /**
   * Value of the `#DAY_OF_WEEK` field indicating Tuesday.
   */
  public static final int TUESDAY;

  /**
   * Value of the `#DAY_OF_WEEK` field indicating Wednesday.
   */
  public static final int WEDNESDAY;

  /**
   * Value of the `#DAY_OF_WEEK` field indicating Thursday.
   */
  public static final int THURSDAY;

  /**
   * Value of the `#DAY_OF_WEEK` field indicating Friday.
   */
  public static final int FRIDAY;

  /**
   * Value of the `#DAY_OF_WEEK` field indicating Saturday.
   */
  public static final int SATURDAY;

  /**
   * Value of the `#MONTH` field indicating the first month of the year in the Gregorian and Julian calendars.
   */
  public static final int JANUARY;

  /**
   * Value of the `#MONTH` field indicating the second month of the year in the Gregorian and Julian calendars.
   */
  public static final int FEBRUARY;

  /**
   * Value of the `#MONTH` field indicating the third month of the year in the Gregorian and Julian calendars.
   */
  public static final int MARCH;

  /**
   * Value of the `#MONTH` field indicating the fourth month of the year in the Gregorian and Julian calendars.
   */
  public static final int APRIL;

  /**
   * Value of the `#MONTH` field indicating the fifth month of the year in the Gregorian and Julian calendars.
   */
  public static final int MAY;

  /**
   * Value of the `#MONTH` field indicating the sixth month of the year in the Gregorian and Julian calendars.
   */
  public static final int JUNE;

  /**
   * Value of the `#MONTH` field indicating the seventh month of the year in the Gregorian and Julian calendars.
   */
  public static final int JULY;

  /**
   * Value of the `#MONTH` field indicating the eighth month of the year in the Gregorian and Julian calendars.
   */
  public static final int AUGUST;

  /**
   * Value of the `#MONTH` field indicating the ninth month of the year in the Gregorian and Julian calendars.
   */
  public static final int SEPTEMBER;

  /**
   * Value of the `#MONTH` field indicating the tenth month of the year in the Gregorian and Julian calendars.
   */
  public static final int OCTOBER;

  /**
   * Value of the `#MONTH` field indicating the eleventh month of the year in the Gregorian and Julian calendars.
   */
  public static final int NOVEMBER;

  /**
   * Value of the `#MONTH` field indicating the twelfth month of the year in the Gregorian and Julian calendars.
   */
  public static final int DECEMBER;

  /**
   * Value of the `#MONTH` field indicating the thirteenth month of the year.
   */
  public static final int UNDECIMBER;

  /**
   * Value of the `#AM_PM` field indicating the period of the day from midnight to just before noon.
   */
  public static final int AM;

  /**
   * Value of the `#AM_PM` field indicating the period of the day from noon to just before midnight.
   */
  public static final int PM;

  /**
   * A style specifier for `getDisplayNames` indicating names in all styles, such as "January" and "Jan".
   */
  public static final int ALL_STYLES;

  /**
   * A style specifier for `getDisplayName` and `getDisplayNames` equivalent to `#SHORT_FORMAT`.
   */
  public static final int SHORT;

  /**
   * A style specifier for `getDisplayName` and `getDisplayNames` equivalent to `#LONG_FORMAT`.
   */
  public static final int LONG;

  /**
   * A style specifier for `getDisplayName` and `getDisplayNames` indicating a narrow name used for format.
   */
  public static final int NARROW_FORMAT;

  /**
   * A style specifier for `getDisplayName` and `getDisplayNames` indicating a narrow name independently.
   */
  public static final int NARROW_STANDALONE;

  /**
   * A style specifier for `getDisplayName` and `getDisplayNames` indicating a short name used for format.
   */
  public static final int SHORT_FORMAT;

  /**
   * A style specifier for `getDisplayName` and `getDisplayNames` indicating a long name used for format.
   */
  public static final int LONG_FORMAT;

  /**
   * A style specifier for `getDisplayName` and `getDisplayNames` indicating a short name used independently, such as a month abbreviation as calendar headers.
   */
  public static final int SHORT_STANDALONE;

  /**
   * A style specifier for `getDisplayName` and `getDisplayNames` indicating a long name used independently, such as a month name as calendar headers.
   */
  public static final int LONG_STANDALONE;

  /**
   * Gets a calendar using the default time zone and locale.
   * @return a Calendar.
   */
  public static Calendar getInstance();

  /**
   * Gets a calendar using the specified time zone and default locale.
   * @param zone the time zone to use
   * @return a Calendar.
   * @throws NullPointerException if `zone` is `null`
   */
  public static Calendar getInstance(TimeZone zone);

  /**
   * Gets a calendar using the default time zone and specified locale.
   * @param aLocale the locale for the week data
   * @return a Calendar.
   * @throws NullPointerException if `aLocale` is `null`
   */
  public static Calendar getInstance(Locale aLocale);

  /**
   * Gets a calendar with the specified time zone and locale.
   * @param zone the time zone to use
   * @param aLocale the locale for the week data
   * @return a Calendar.
   * @throws NullPointerException if `zone` or `aLocale` is `null`
   */
  public static Calendar getInstance(TimeZone zone, Locale aLocale);

  /**
   * Returns an array of all locales for which the `getInstance` methods of this class can return localized instances.
   * @return An array of locales for which localized `Calendar` instances are available.
   */
  public static Locale[] getAvailableLocales();

  /**
   * Returns a `Date` object representing this `Calendar`'s time value (millisecond offset from the Epoch").
   * @return a `Date` representing the time value.
   */
  public Date getTime();

  /**
   * Sets this Calendar's time with the given `Date`.
   * @param date the given Date.
   * @throws NullPointerException if `date` is `null`
   */
  public void setTime(Date date);

  /**
   * Returns this Calendar's time value in milliseconds.
   * @return the current time as UTC milliseconds from the epoch.
   */
  public long getTimeInMillis();

  /**
   * Sets this Calendar's current time from the given long value.
   * @param millis the new time in UTC milliseconds from the epoch.
   */
  public void setTimeInMillis(long millis);

  /**
   * Returns the value of the given calendar field.
   * @param field the given calendar field.
   * @return the value for the given calendar field.
   * @throws IllegalArgumentException if this `Calendar` is non-lenient and any of the calendar fields have invalid values.
   */
  public int get(int field);

  /**
   * Sets the given calendar field to the given value.
   * @param field the given calendar field.
   * @param value the value to be set for the given calendar field.
   */
  public void set(int field, int value);

  /**
   * Sets the values for the calendar fields `YEAR`, `MONTH`, and `DAY_OF_MONTH`.
   * @param year the value used to set the `YEAR` calendar field.
   * @param month the value used to set the `MONTH` calendar field. Month value is 0-based. e.g., 0 for January.
   * @param date the value used to set the `DAY_OF_MONTH` calendar field.
   */
  public void set(int year, int month, int date);

  /**
   * Sets the values for the calendar fields `YEAR`, `MONTH`, `DAY_OF_MONTH`, `HOUR_OF_DAY`, and `MINUTE`.
   * @param year the value used to set the `YEAR` calendar field.
   * @param month the value used to set the `MONTH` calendar field. Month value is 0-based. e.g., 0 for January.
   * @param date the value used to set the `DAY_OF_MONTH` calendar field.
   * @param hourOfDay the value used to set the `HOUR_OF_DAY` calendar field.
   * @param minute the value used to set the `MINUTE` calendar field.
   */
  public void set(int year, int month, int date, int hourOfDay, int minute);

  /**
   * Sets the values for the fields `YEAR`, `MONTH`, `DAY_OF_MONTH`, `HOUR_OF_DAY`, `MINUTE`, and `SECOND`.
   * @param year the value used to set the `YEAR` calendar field.
   * @param month the value used to set the `MONTH` calendar field. Month value is 0-based. e.g., 0 for January.
   * @param date the value used to set the `DAY_OF_MONTH` calendar field.
   * @param hourOfDay the value used to set the `HOUR_OF_DAY` calendar field.
   * @param minute the value used to set the `MINUTE` calendar field.
   * @param second the value used to set the `SECOND` calendar field.
   */
  public void set(int year, int month, int date, int hourOfDay, int minute, int second);

  /**
   * Sets all the calendar field values and the time value (millisecond offset from the Epoch) of this `Calendar` undefined.
   */
  public void clear();

  /**
   * Sets the given calendar field value and the time value (millisecond offset from the Epoch) of this `Calendar` undefined.
   * @param field the calendar field to be cleared.
   */
  public void clear(int field);

  /**
   * Determines if the given calendar field has a value set, including cases that the value has been set by internal fields calculations triggered by a `get` method call.
   * @param field the calendar field to test
   * @return `true` if the given calendar field has a value set; `false` otherwise.
   */
  public boolean isSet(int field);

  /**
   * Returns the string representation of the calendar `field` value in the given `style` and `locale`.
   * @param field the calendar field for which the string representation is returned
   * @param style the style applied to the string representation; one of `#SHORT_FORMAT` (`#SHORT`), `#SHORT_STANDALONE`, `#LONG_FORMAT` (`#LONG`), `#LONG_STANDALONE`, `#NARROW_FORMAT`, or `#NARROW_STANDALONE`.
   * @param locale the locale for the string representation (any calendar types specified by `locale` are ignored)
   * @return the string representation of the given `field` in the given `style`, or `null` if no string representation is applicable.
   * @throws IllegalArgumentException if `field` or `style` is invalid, or if this `Calendar` is non-lenient and any of the calendar fields have invalid values
   * @throws NullPointerException if `locale` is null
   */
  public String getDisplayName(int field, int style, Locale locale);

  /**
   * Returns a `Map` containing all names of the calendar `field` in the given `style` and `locale` and their corresponding field values.
   * @param field the calendar field for which the display names are returned
   * @param style the style applied to the string representation; one of `#SHORT_FORMAT` (`#SHORT`), `#SHORT_STANDALONE`, `#LONG_FORMAT` (`#LONG`), `#LONG_STANDALONE`, `#NARROW_FORMAT`, or `#NARROW_STANDALONE`
   * @param locale the locale for the display names
   * @return a `Map` containing all display names in `style` and `locale` and their field values, or `null` if no display names are defined for `field`
   * @throws IllegalArgumentException if `field` or `style` is invalid
   * @throws NullPointerException if `locale` is null
   */
  public Map<String, Integer> getDisplayNames(int field, int style, Locale locale);

  /**
   * Returns an unmodifiable `Set` containing all calendar types supported by `Calendar` in the runtime environment.
   * @return an unmodifiable `Set` containing all available calendar types
   */
  public static Set<String> getAvailableCalendarTypes();

  /**
   * Returns the calendar type of this `Calendar`.
   * @return the LDML-defined calendar type or the class name of this `Calendar` instance
   */
  public String getCalendarType();

  /**
   * Compares this `Calendar` to the specified `Object`.
   * @param obj the object to compare with.
   * @return `true` if this object is equal to `obj`; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hash code for this calendar.
   * @return a hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns whether this `Calendar` represents a time before the time represented by the specified `Object`.
   * @param when the `Object` to be compared
   * @return `true` if the time of this `Calendar` is before the time represented by `when`; `false` otherwise.
   */
  public boolean before(Object when);

  /**
   * Returns whether this `Calendar` represents a time after the time represented by the specified `Object`.
   * @param when the `Object` to be compared
   * @return `true` if the time of this `Calendar` is after the time represented by `when`; `false` otherwise.
   */
  public boolean after(Object when);

  /**
   * Compares the time values (millisecond offsets from the Epoch) represented by two `Calendar` objects.
   * @param anotherCalendar the `Calendar` to be compared.
   * @throws NullPointerException if the specified `Calendar` is `null`.
   * @throws IllegalArgumentException if the time value of the specified `Calendar` object can't be obtained due to any invalid calendar values.
   */
  public int compareTo(Calendar anotherCalendar);

  /**
   * Adds or subtracts the specified amount of time to the given calendar field, based on the calendar's rules.
   * @param field the calendar field.
   * @param amount the amount of date or time to be added to the field.
   * @throws IllegalArgumentException if this `Calendar` is non-lenient and any of the calendar fields have invalid values or if `field` is `ZONE_OFFSET`, `DST_OFFSET`, or unknown.
   */
  public void add(int field, int amount);

  /**
   * Adds or subtracts (up/down) a single unit of time on the given time field without changing larger fields.
   * @param field the time field.
   * @param up indicates if the value of the specified time field is to be rolled up or rolled down. Use true if rolling up, false otherwise.
   * @throws IllegalArgumentException if this `Calendar` is non-lenient and any of the calendar fields have invalid values or if `field` is `ZONE_OFFSET`, `DST_OFFSET`, or unknown.
   */
  public void roll(int field, boolean up);

  /**
   * Adds the specified (signed) amount to the specified calendar field without changing larger fields.
   * @param field the calendar field.
   * @param amount the signed amount to add to the calendar `field`.
   * @throws IllegalArgumentException if this `Calendar` is non-lenient and any of the calendar fields have invalid values or if `field` is `ZONE_OFFSET`, `DST_OFFSET`, or unknown.
   */
  public void roll(int field, int amount);

  /**
   * Sets the time zone with the given time zone value.
   * @param value the given time zone.
   */
  public void setTimeZone(TimeZone value);

  /**
   * Gets the time zone.
   * @return the time zone object associated with this calendar.
   */
  public TimeZone getTimeZone();

  /**
   * Specifies whether or not date/time interpretation is to be lenient.
   * @param lenient `true` if the lenient mode is to be turned on; `false` if it is to be turned off.
   */
  public void setLenient(boolean lenient);

  /**
   * Tells whether date/time interpretation is to be lenient.
   * @return `true` if the interpretation mode of this calendar is lenient; `false` otherwise.
   */
  public boolean isLenient();

  /**
   * Sets what the first day of the week is; e.g., `SUNDAY` in the U.S., `MONDAY` in France.
   * @param value the given first day of the week.
   */
  public void setFirstDayOfWeek(int value);

  /**
   * Gets what the first day of the week is; e.g., `SUNDAY` in the U.S., `MONDAY` in France.
   * @return the first day of the week.
   */
  public int getFirstDayOfWeek();

  /**
   * Sets what the minimal days required in the first week of the year are; For example, if the first week is defined as one that contains the first day of the first month of a year, call this method with value 1.
   * @param value the given minimal days required in the first week of the year.
   */
  public void setMinimalDaysInFirstWeek(int value);

  /**
   * Gets what the minimal days required in the first week of the year are; e.g., if the first week is defined as one that contains the first day of the first month of a year, this method returns 1.
   * @return the minimal days required in the first week of the year.
   */
  public int getMinimalDaysInFirstWeek();

  /**
   * Returns whether this `Calendar` supports week dates.
   * @return `true` if this `Calendar` supports week dates; `false` otherwise.
   */
  public boolean isWeekDateSupported();

  /**
   * Returns the week year represented by this `Calendar`.
   * @return the week year of this `Calendar`
   * @throws UnsupportedOperationException if any week year numbering isn't supported in this `Calendar`.
   */
  public int getWeekYear();

  /**
   * Sets the date of this `Calendar` with the given date specifiers - week year, week of year, and day of week.
   * @param weekYear the week year
   * @param weekOfYear the week number based on `weekYear`
   * @param dayOfWeek the day of week value: one of the constants for the `#DAY_OF_WEEK` field: `#SUNDAY`, ..., `#SATURDAY`.
   * @throws IllegalArgumentException if any of the given date specifiers is invalid or any of the calendar fields are inconsistent with the given date specifiers in non-lenient mode
   * @throws UnsupportedOperationException if any week year numbering isn't supported in this `Calendar`.
   */
  public void setWeekDate(int weekYear, int weekOfYear, int dayOfWeek);

  /**
   * Returns the number of weeks in the week year represented by this `Calendar`.
   * @return the number of weeks in the week year.
   * @throws UnsupportedOperationException if any week year numbering isn't supported in this `Calendar`.
   */
  public int getWeeksInWeekYear();

  /**
   * Returns the minimum value for the given calendar field of this `Calendar` instance.
   * @param field the calendar field.
   * @return the minimum value for the given calendar field.
   */
  public int getMinimum(int field);

  /**
   * Returns the maximum value for the given calendar field of this `Calendar` instance.
   * @param field the calendar field.
   * @return the maximum value for the given calendar field.
   */
  public int getMaximum(int field);

  /**
   * Returns the highest minimum value for the given calendar field of this `Calendar` instance.
   * @param field the calendar field.
   * @return the highest minimum value for the given calendar field.
   */
  public int getGreatestMinimum(int field);

  /**
   * Returns the lowest maximum value for the given calendar field of this `Calendar` instance.
   * @param field the calendar field.
   * @return the lowest maximum value for the given calendar field.
   */
  public int getLeastMaximum(int field);

  /**
   * Returns the minimum value that the specified calendar field could have, given the time value of this `Calendar`.
   * @param field the calendar field
   * @return the minimum of the given calendar field for the time value of this `Calendar`
   */
  public int getActualMinimum(int field);

  /**
   * Returns the maximum value that the specified calendar field could have, given the time value of this `Calendar`.
   * @param field the calendar field
   * @return the maximum of the given calendar field for the time value of this `Calendar`
   */
  public int getActualMaximum(int field);

  /**
   * Creates and returns a copy of this object.
   * @return a copy of this object.
   */
  public Object clone();

  /**
   * Return a string representation of this calendar.
   * @return a string representation of this calendar.
   */
  public String toString();

  /**
   * Converts this object to an `Instant`.
   * @return the instant representing the same point on the time-line
   */
  public Instant toInstant();
}
