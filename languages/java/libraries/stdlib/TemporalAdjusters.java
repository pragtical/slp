import java.time.temporal.TemporalAdjusters;

/**
 * Common and useful TemporalAdjusters.
 */
public class TemporalAdjusters {

  /**
   * Obtains a `TemporalAdjuster` that wraps a date adjuster.
   * @param dateBasedAdjuster the date-based adjuster, not null
   * @return the temporal adjuster wrapping on the date adjuster, not null
   */
  public static TemporalAdjuster ofDateAdjuster(UnaryOperator<LocalDate> dateBasedAdjuster);

  /**
   * Returns the "first day of month" adjuster, which returns a new date set to the first day of the current month.
   * @return the first day-of-month adjuster, not null
   */
  public static TemporalAdjuster firstDayOfMonth();

  /**
   * Returns the "last day of month" adjuster, which returns a new date set to the last day of the current month.
   * @return the last day-of-month adjuster, not null
   */
  public static TemporalAdjuster lastDayOfMonth();

  /**
   * Returns the "first day of next month" adjuster, which returns a new date set to the first day of the next month.
   * @return the first day of next month adjuster, not null
   */
  public static TemporalAdjuster firstDayOfNextMonth();

  /**
   * Returns the "first day of year" adjuster, which returns a new date set to the first day of the current year.
   * @return the first day-of-year adjuster, not null
   */
  public static TemporalAdjuster firstDayOfYear();

  /**
   * Returns the "last day of year" adjuster, which returns a new date set to the last day of the current year.
   * @return the last day-of-year adjuster, not null
   */
  public static TemporalAdjuster lastDayOfYear();

  /**
   * Returns the "first day of next year" adjuster, which returns a new date set to the first day of the next year.
   * @return the first day of next month adjuster, not null
   */
  public static TemporalAdjuster firstDayOfNextYear();

  /**
   * Returns the first in month adjuster, which returns a new date in the same month with the first matching day-of-week.
   * @param dayOfWeek the day-of-week, not null
   * @return the first in month adjuster, not null
   */
  public static TemporalAdjuster firstInMonth(DayOfWeek dayOfWeek);

  /**
   * Returns the last in month adjuster, which returns a new date in the same month with the last matching day-of-week.
   * @param dayOfWeek the day-of-week, not null
   * @return the first in month adjuster, not null
   */
  public static TemporalAdjuster lastInMonth(DayOfWeek dayOfWeek);

  /**
   * Returns the day-of-week in month adjuster, which returns a new date with the ordinal day-of-week based on the month.
   * @param ordinal the week within the month, unbounded but typically from -5 to 5
   * @param dayOfWeek the day-of-week, not null
   * @return the day-of-week in month adjuster, not null
   */
  public static TemporalAdjuster dayOfWeekInMonth(int ordinal, DayOfWeek dayOfWeek);

  /**
   * Returns the next day-of-week adjuster, which adjusts the date to the first occurrence of the specified day-of-week after the date being adjusted.
   * @param dayOfWeek the day-of-week to move the date to, not null
   * @return the next day-of-week adjuster, not null
   */
  public static TemporalAdjuster next(DayOfWeek dayOfWeek);

  /**
   * Returns the next-or-same day-of-week adjuster, which adjusts the date to the first occurrence of the specified day-of-week after the date being adjusted unless it is already on that day in which case the same object is returned.
   * @param dayOfWeek the day-of-week to check for or move the date to, not null
   * @return the next-or-same day-of-week adjuster, not null
   */
  public static TemporalAdjuster nextOrSame(DayOfWeek dayOfWeek);

  /**
   * Returns the previous day-of-week adjuster, which adjusts the date to the first occurrence of the specified day-of-week before the date being adjusted.
   * @param dayOfWeek the day-of-week to move the date to, not null
   * @return the previous day-of-week adjuster, not null
   */
  public static TemporalAdjuster previous(DayOfWeek dayOfWeek);

  /**
   * Returns the previous-or-same day-of-week adjuster, which adjusts the date to the first occurrence of the specified day-of-week before the date being adjusted unless it is already on that day in which case the same object is returned.
   * @param dayOfWeek the day-of-week to check for or move the date to, not null
   * @return the previous-or-same day-of-week adjuster, not null
   */
  public static TemporalAdjuster previousOrSame(DayOfWeek dayOfWeek);
}
