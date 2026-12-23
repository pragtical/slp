import java.text.DateFormat;

/**
 * `DateFormat` is an abstract class for date/time formatting subclasses which formats and parses dates or time in a language-independent manner.
 */
public class DateFormat extends Format {

  /**
   * Useful constant for ERA field alignment.
   */
  public static final int ERA_FIELD;

  /**
   * Useful constant for YEAR field alignment.
   */
  public static final int YEAR_FIELD;

  /**
   * Useful constant for MONTH field alignment.
   */
  public static final int MONTH_FIELD;

  /**
   * Useful constant for DATE field alignment.
   */
  public static final int DATE_FIELD;

  /**
   * Useful constant for one-based HOUR_OF_DAY field alignment.
   */
  public static final int HOUR_OF_DAY1_FIELD;

  /**
   * Useful constant for zero-based HOUR_OF_DAY field alignment.
   */
  public static final int HOUR_OF_DAY0_FIELD;

  /**
   * Useful constant for MINUTE field alignment.
   */
  public static final int MINUTE_FIELD;

  /**
   * Useful constant for SECOND field alignment.
   */
  public static final int SECOND_FIELD;

  /**
   * Useful constant for MILLISECOND field alignment.
   */
  public static final int MILLISECOND_FIELD;

  /**
   * Useful constant for DAY_OF_WEEK field alignment.
   */
  public static final int DAY_OF_WEEK_FIELD;

  /**
   * Useful constant for DAY_OF_YEAR field alignment.
   */
  public static final int DAY_OF_YEAR_FIELD;

  /**
   * Useful constant for DAY_OF_WEEK_IN_MONTH field alignment.
   */
  public static final int DAY_OF_WEEK_IN_MONTH_FIELD;

  /**
   * Useful constant for WEEK_OF_YEAR field alignment.
   */
  public static final int WEEK_OF_YEAR_FIELD;

  /**
   * Useful constant for WEEK_OF_MONTH field alignment.
   */
  public static final int WEEK_OF_MONTH_FIELD;

  /**
   * Useful constant for AM_PM field alignment.
   */
  public static final int AM_PM_FIELD;

  /**
   * Useful constant for one-based HOUR field alignment.
   */
  public static final int HOUR1_FIELD;

  /**
   * Useful constant for zero-based HOUR field alignment.
   */
  public static final int HOUR0_FIELD;

  /**
   * Useful constant for TIMEZONE field alignment.
   */
  public static final int TIMEZONE_FIELD;

  /**
   * Formats the given `Object` into a date-time string.
   * @param obj Must be a `Date` or a `Number` representing a millisecond offset from the Epoch.
   * @param toAppendTo The string buffer for the returning date-time string.
   * @return the string buffer passed in as `toAppendTo`, with formatted text appended.
   * @throws IllegalArgumentException if the `Format` cannot format the given `obj`.
   */
  public StringBuffer format(Object obj, StringBuffer toAppendTo, FieldPosition fieldPosition);

  /**
   * Formats a `Date` into a date-time string.
   * @param date a Date to be formatted into a date-time string.
   * @param toAppendTo the string buffer for the returning date-time string.
   * @return the string buffer passed in as `toAppendTo`, with formatted text appended.
   */
  public StringBuffer format(Date date, StringBuffer toAppendTo, FieldPosition fieldPosition);

  /**
   * Formats a `Date` into a date-time string.
   * @param date the time value to be formatted into a date-time string.
   * @return the formatted date-time string.
   */
  public String format(Date date);

  /**
   * Parses text from the beginning of the given string to produce a date.
   * @param source A `String` whose beginning should be parsed.
   * @return A `Date` parsed from the string.
   * @throws ParseException if the beginning of the specified string cannot be parsed.
   */
  public Date parse(String source);

  /**
   * Parse a date/time string according to the given parse position.
   * @param source The date/time string to be parsed
   * @param pos On input, the position at which to start parsing; on output, the position at which parsing terminated, or the start position if the parse failed.
   * @return A `Date`, or `null` if the input could not be parsed
   */
  public Date parse(String source, ParsePosition pos);

  /**
   * Parses text from a string to produce a `Date`.
   * @param source A `String`, part of which should be parsed.
   * @param pos A `ParsePosition` object with index and error index information as described above.
   * @return A `Date` parsed from the string. In case of error, returns null.
   * @throws NullPointerException if `source` or `pos` is null.
   */
  public Object parseObject(String source, ParsePosition pos);

  /**
   * Constant for full style pattern.
   */
  public static final int FULL;

  /**
   * Constant for long style pattern.
   */
  public static final int LONG;

  /**
   * Constant for medium style pattern.
   */
  public static final int MEDIUM;

  /**
   * Constant for short style pattern.
   */
  public static final int SHORT;

  /**
   * Constant for default style pattern.
   */
  public static final int DEFAULT;

  /**
   * Gets the time formatter with the default formatting style for the default `FORMAT` locale.
   * @return a time formatter.
   */
  public static DateFormat getTimeInstance();

  /**
   * Gets the time formatter with the given formatting style for the default `FORMAT` locale.
   * @param style the given formatting style. For example, SHORT for "h:mm a" in the US locale.
   * @return a time formatter.
   */
  public static DateFormat getTimeInstance(int style);

  /**
   * Gets the time formatter with the given formatting style for the given locale.
   * @param style the given formatting style. For example, SHORT for "h:mm a" in the US locale.
   * @param aLocale the given locale.
   * @return a time formatter.
   */
  public static DateFormat getTimeInstance(int style, Locale aLocale);

  /**
   * Gets the date formatter with the default formatting style for the default `FORMAT` locale.
   * @return a date formatter.
   */
  public static DateFormat getDateInstance();

  /**
   * Gets the date formatter with the given formatting style for the default `FORMAT` locale.
   * @param style the given formatting style. For example, SHORT for "M/d/yy" in the US locale.
   * @return a date formatter.
   */
  public static DateFormat getDateInstance(int style);

  /**
   * Gets the date formatter with the given formatting style for the given locale.
   * @param style the given formatting style. For example, SHORT for "M/d/yy" in the US locale.
   * @param aLocale the given locale.
   * @return a date formatter.
   */
  public static DateFormat getDateInstance(int style, Locale aLocale);

  /**
   * Gets the date/time formatter with the default formatting style for the default `FORMAT` locale.
   * @return a date/time formatter.
   */
  public static DateFormat getDateTimeInstance();

  /**
   * Gets the date/time formatter with the given date and time formatting styles for the default `FORMAT` locale.
   * @param dateStyle the given date formatting style. For example, SHORT for "M/d/yy" in the US locale.
   * @param timeStyle the given time formatting style. For example, SHORT for "h:mm a" in the US locale.
   * @return a date/time formatter.
   */
  public static DateFormat getDateTimeInstance(int dateStyle, int timeStyle);

  /**
   * Gets the date/time formatter with the given formatting styles for the given locale.
   * @param dateStyle the given date formatting style.
   * @param timeStyle the given time formatting style.
   * @param aLocale the given locale.
   * @return a date/time formatter.
   */
  public static DateFormat getDateTimeInstance(int dateStyle, int timeStyle, Locale aLocale);

  /**
   * Get a default date/time formatter that uses the SHORT style for both the date and the time.
   * @return a date/time formatter
   */
  public static DateFormat getInstance();

  /**
   * Returns an array of all locales for which the `get*Instance` methods of this class can return localized instances.
   * @return An array of locales for which localized `DateFormat` instances are available.
   */
  public static Locale[] getAvailableLocales();

  /**
   * Set the calendar to be used by this date format.
   * @param newCalendar the new `Calendar` to be used by the date format
   */
  public void setCalendar(Calendar newCalendar);

  /**
   * Gets the calendar associated with this date/time formatter.
   * @return the calendar associated with this date/time formatter.
   */
  public Calendar getCalendar();

  /**
   * Allows you to set the number formatter.
   * @param newNumberFormat the given new NumberFormat.
   */
  public void setNumberFormat(NumberFormat newNumberFormat);

  /**
   * Gets the number formatter which this date/time formatter uses to format and parse a time.
   * @return the number formatter which this date/time formatter uses.
   */
  public NumberFormat getNumberFormat();

  /**
   * Sets the time zone for the calendar of this `DateFormat` object.
   * @param zone the given new time zone.
   */
  public void setTimeZone(TimeZone zone);

  /**
   * Gets the time zone.
   * @return the time zone associated with the calendar of DateFormat.
   */
  public TimeZone getTimeZone();

  /**
   * Specify whether or not date/time parsing is to be lenient.
   * @param lenient when `true`, parsing is lenient
   */
  public void setLenient(boolean lenient);

  /**
   * Tell whether date/time parsing is to be lenient.
   * @return `true` if the `#calendar` is lenient; `false` otherwise.
   */
  public boolean isLenient();

  /**
   * Returns the hash code for this `DateFormat`.
   */
  public int hashCode();

  /**
   * Compares the specified object with this `DateFormat` for equality.
   * @param obj object to be compared for equality
   * @return `true` if the specified object is equal to this `DateFormat`
   */
  public boolean equals(Object obj);

  /**
   * Overrides Cloneable
   */
  public Object clone();
}
