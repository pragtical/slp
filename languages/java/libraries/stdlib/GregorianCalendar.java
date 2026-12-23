import java.util.GregorianCalendar;

/**
 * `GregorianCalendar` is a concrete subclass of `Calendar` and provides the standard calendar system used by most of the world.
 */
public class GregorianCalendar extends Calendar {

  /**
   * Value of the `ERA` field indicating the period before the common era (before Christ), also known as BCE.
   */
  public static final int BC;

  /**
   * Value of the `ERA` field indicating the common era (Anno Domini), also known as CE.
   */
  public static final int AD;

  /**
   * Constructs a default `GregorianCalendar` using the current time in the default time zone with the default `FORMAT` locale.
   */
  public GregorianCalendar();

  /**
   * Constructs a `GregorianCalendar` based on the current time in the given time zone with the default `FORMAT` locale.
   * @param zone the given time zone.
   * @throws NullPointerException if `zone` is `null`
   */
  public GregorianCalendar(TimeZone zone);

  /**
   * Constructs a `GregorianCalendar` based on the current time in the default time zone with the given locale.
   * @param aLocale the given locale.
   * @throws NullPointerException if `aLocale` is `null`
   */
  public GregorianCalendar(Locale aLocale);

  /**
   * Constructs a `GregorianCalendar` based on the current time in the given time zone with the given locale.
   * @param zone the given time zone.
   * @param aLocale the given locale.
   * @throws NullPointerException if `zone` or `aLocale` is `null`
   */
  public GregorianCalendar(TimeZone zone, Locale aLocale);

  /**
   * Constructs a `GregorianCalendar` with the given date set in the default time zone with the default locale.
   * @param year the value used to set the `YEAR` calendar field in the calendar.
   * @param month the value used to set the `MONTH` calendar field in the calendar. Month value is 0-based. e.g., 0 for January.
   * @param dayOfMonth the value used to set the `DAY_OF_MONTH` calendar field in the calendar.
   */
  public GregorianCalendar(int year, int month, int dayOfMonth);

  /**
   * Constructs a `GregorianCalendar` with the given date and time set for the default time zone with the default locale.
   * @param year the value used to set the `YEAR` calendar field in the calendar.
   * @param month the value used to set the `MONTH` calendar field in the calendar. Month value is 0-based. e.g., 0 for January.
   * @param dayOfMonth the value used to set the `DAY_OF_MONTH` calendar field in the calendar.
   * @param hourOfDay the value used to set the `HOUR_OF_DAY` calendar field in the calendar.
   * @param minute the value used to set the `MINUTE` calendar field in the calendar.
   */
  public GregorianCalendar(int year, int month, int dayOfMonth, int hourOfDay, int minute);

  /**
   * Constructs a GregorianCalendar with the given date and time set for the default time zone with the default locale.
   * @param year the value used to set the `YEAR` calendar field in the calendar.
   * @param month the value used to set the `MONTH` calendar field in the calendar. Month value is 0-based. e.g., 0 for January.
   * @param dayOfMonth the value used to set the `DAY_OF_MONTH` calendar field in the calendar.
   * @param hourOfDay the value used to set the `HOUR_OF_DAY` calendar field in the calendar.
   * @param minute the value used to set the `MINUTE` calendar field in the calendar.
   * @param second the value used to set the `SECOND` calendar field in the calendar.
   */
  public GregorianCalendar(int year, int month, int dayOfMonth, int hourOfDay, int minute, int second);

  /**
   * Sets the `GregorianCalendar` change date.
   * @param date the given Gregorian cutover date.
   */
  public void setGregorianChange(Date date);

  /**
   * Gets the Gregorian Calendar change date.
   * @return the Gregorian cutover date for this `GregorianCalendar` object.
   */
  public Date getGregorianChange();

  /**
   * Determines if the given year is a leap year.
   * @param year the given year.
   * @return `true` if the given year is a leap year; `false` otherwise.
   */
  public boolean isLeapYear(int year);

  /**
   * Returns `"gregory"` as the calendar type.
   * @return `"gregory"`
   */
  public String getCalendarType();

  /**
   * Compares this `GregorianCalendar` to the specified `Object`.
   * @param obj the object to compare with.
   * @return `true` if this object is equal to `obj`; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Generates the hash code for this `GregorianCalendar` object.
   */
  public int hashCode();

  /**
   * Adds the specified (signed) amount of time to the given calendar field, based on the calendar's rules.
   * @param field the calendar field.
   * @param amount the amount of date or time to be added to the field.
   * @throws IllegalArgumentException if `field` is `ZONE_OFFSET`, `DST_OFFSET`, or unknown, or if any calendar fields have out-of-range values in non-lenient mode.
   */
  public void add(int field, int amount);

  /**
   * Adds or subtracts (up/down) a single unit of time on the given time field without changing larger fields.
   * @param up indicates if the value of the specified calendar field is to be rolled up or rolled down. Use `true` if rolling up, `false` otherwise.
   * @throws IllegalArgumentException if `field` is `ZONE_OFFSET`, `DST_OFFSET`, or unknown, or if any calendar fields have out-of-range values in non-lenient mode.
   */
  public void roll(int field, boolean up);

  /**
   * Adds a signed amount to the specified calendar field without changing larger fields.
   * @param field the calendar field.
   * @param amount the signed amount to add to `field`.
   * @throws IllegalArgumentException if `field` is `ZONE_OFFSET`, `DST_OFFSET`, or unknown, or if any calendar fields have out-of-range values in non-lenient mode.
   */
  public void roll(int field, int amount);

  /**
   * Returns the minimum value for the given calendar field of this `GregorianCalendar` instance.
   * @param field the calendar field.
   * @return the minimum value for the given calendar field.
   */
  public int getMinimum(int field);

  /**
   * Returns the maximum value for the given calendar field of this `GregorianCalendar` instance.
   * @param field the calendar field.
   * @return the maximum value for the given calendar field.
   */
  public int getMaximum(int field);

  /**
   * Returns the highest minimum value for the given calendar field of this `GregorianCalendar` instance.
   * @param field the calendar field.
   * @return the highest minimum value for the given calendar field.
   */
  public int getGreatestMinimum(int field);

  /**
   * Returns the lowest maximum value for the given calendar field of this `GregorianCalendar` instance.
   * @param field the calendar field
   * @return the lowest maximum value for the given calendar field.
   */
  public int getLeastMaximum(int field);

  /**
   * Returns the minimum value that this calendar field could have, taking into consideration the given time value and the current values of the `getFirstDayOfWeek`, `getMinimalDaysInFirstWeek`, `getGregorianChange` and `getTimeZone` methods.
   * @param field the calendar field
   * @return the minimum of the given field for the time value of this `GregorianCalendar`
   */
  public int getActualMinimum(int field);

  /**
   * Returns the maximum value that this calendar field could have, taking into consideration the given time value and the current values of the `getFirstDayOfWeek`, `getMinimalDaysInFirstWeek`, `getGregorianChange` and `getTimeZone` methods.
   * @param field the calendar field
   * @return the maximum of the given field for the time value of this `GregorianCalendar`
   */
  public int getActualMaximum(int field);

  /**
   * Creates and returns a copy of this object.
   * @return a copy of this object.
   */
  public Object clone();

  /**
   * Gets the time zone.
   * @return the time zone object associated with this calendar.
   */
  public TimeZone getTimeZone();

  /**
   * Use `zone` when converting between a time instant and calendar fields. The same instant can represent a different local date.
   */
  public void setTimeZone(TimeZone zone);

  /**
   * Returns `true` indicating this `GregorianCalendar` supports week dates.
   * @return `true` (always)
   */
  public boolean isWeekDateSupported();

  /**
   * Returns the week year represented by this `GregorianCalendar`.
   * @return the week year represented by this `GregorianCalendar`. If the `ERA` value is `#BC`, the year is represented by 0 or a negative number: BC 1 is 0, BC 2 is -1, BC 3 is -2, and so on.
   * @throws IllegalArgumentException if any of the calendar fields is invalid in non-lenient mode.
   */
  public int getWeekYear();

  /**
   * Sets this `GregorianCalendar` to the date given by the date specifiers - `weekYear`, `weekOfYear`, and `dayOfWeek`.
   * @param weekYear the week year
   * @param weekOfYear the week number based on `weekYear`
   * @param dayOfWeek the day of week value: one of the constants for the `DAY_OF_WEEK` field: `SUNDAY`, ..., `SATURDAY`.
   * @throws IllegalArgumentException if any of the given date specifiers is invalid, or if any of the calendar fields are inconsistent with the given date specifiers in non-lenient mode
   */
  public void setWeekDate(int weekYear, int weekOfYear, int dayOfWeek);

  /**
   * Returns the number of weeks in the week year represented by this `GregorianCalendar`.
   * @return the number of weeks in the week year.
   */
  public int getWeeksInWeekYear();

  /**
   * Converts this object to a `ZonedDateTime` that represents the same point on the time-line as this `GregorianCalendar`.
   * @return a zoned date-time representing the same point on the time-line as this gregorian calendar
   */
  public ZonedDateTime toZonedDateTime();

  /**
   * Obtains an instance of `GregorianCalendar` with the default locale from a `ZonedDateTime` object.
   * @param zdt the zoned date-time object to convert
   * @return the gregorian calendar representing the same point on the time-line as the zoned date-time provided
   * @throws NullPointerException if `zdt` is null
   * @throws IllegalArgumentException if the zoned date-time is too large to represent as a `GregorianCalendar`
   */
  public static GregorianCalendar from(ZonedDateTime zdt);
}
