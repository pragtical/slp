import java.time.temporal.WeekFields;

/**
 * Localized definitions of the day-of-week, week-of-month and week-of-year fields.
 */
public class WeekFields extends Serializable {

  /**
   * The ISO-8601 definition, where a week starts on Monday and the first week has a minimum of 4 days.
   */
  public static final WeekFields ISO;

  /**
   * The common definition of a week that starts on Sunday and the first week has a minimum of 1 day.
   */
  public static final WeekFields SUNDAY_START;

  /**
   * The unit that represents week-based-years for the purpose of addition and subtraction.
   */
  public static final TemporalUnit WEEK_BASED_YEARS;

  /**
   * Obtains an instance of `WeekFields` appropriate for a locale.
   * @param locale the locale to use, not null
   * @return the week-definition, not null
   */
  public static WeekFields of(Locale locale);

  /**
   * Obtains an instance of `WeekFields` from the first day-of-week and minimal days.
   * @param firstDayOfWeek the first day of the week, not null
   * @param minimalDaysInFirstWeek the minimal number of days in the first week, from 1 to 7
   * @return the week-definition, not null
   * @throws IllegalArgumentException if the minimal days value is less than one or greater than 7
   */
  public static WeekFields of(DayOfWeek firstDayOfWeek, int minimalDaysInFirstWeek);

  /**
   * Gets the first day-of-week.
   * @return the first day-of-week, not null
   */
  public DayOfWeek getFirstDayOfWeek();

  /**
   * Gets the minimal number of days in the first week.
   * @return the minimal number of days in the first week of a month or year, from 1 to 7
   */
  public int getMinimalDaysInFirstWeek();

  /**
   * Returns a field to access the day of week based on this `WeekFields`.
   * @return a field providing access to the day-of-week with localized numbering, not null
   */
  public TemporalField dayOfWeek();

  /**
   * Returns a field to access the week of month based on this `WeekFields`.
   * @return a field providing access to the week-of-month, not null
   */
  public TemporalField weekOfMonth();

  /**
   * Returns a field to access the week of year based on this `WeekFields`.
   * @return a field providing access to the week-of-year, not null
   */
  public TemporalField weekOfYear();

  /**
   * Returns a field to access the week of a week-based-year based on this `WeekFields`.
   * @return a field providing access to the week-of-week-based-year, not null
   */
  public TemporalField weekOfWeekBasedYear();

  /**
   * Returns a field to access the year of a week-based-year based on this `WeekFields`.
   * @return a field providing access to the week-based-year, not null
   */
  public TemporalField weekBasedYear();

  /**
   * Checks if this `WeekFields` is equal to the specified object.
   * @param object the other rules to compare to, null returns false
   * @return true if this is equal to the specified rules
   */
  public boolean equals(Object object);

  /**
   * A hash code for this `WeekFields`.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * A string representation of this `WeekFields` instance.
   * @return the string representation, not null
   */
  public String toString();
}
