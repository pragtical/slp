import java.time.zone.ZoneOffsetTransitionRule;

/**
 * A rule expressing how to create a transition.
 */
public class ZoneOffsetTransitionRule extends Serializable {

  /**
   * Obtains an instance defining the yearly rule to create transitions between two offsets.
   * @param month the month of the month-day of the first day of the cutover week, not null
   * @param dayOfMonthIndicator the day of the month-day of the cutover week, positive if the week is that day or later, negative if the week is that day or earlier, counting from the last day of the month, from -28 to 31 excluding 0
   * @param dayOfWeek the required day-of-week, null if the month-day should not be changed
   * @param time the cutover time in the 'before' offset, not null
   * @param timeEndOfDay whether the time is midnight at the end of day
   * @param timeDefinition how to interpret the cutover
   * @param standardOffset the standard offset in force at the cutover, not null
   * @param offsetBefore the offset before the cutover, not null
   * @param offsetAfter the offset after the cutover, not null
   * @return the rule, not null
   * @throws IllegalArgumentException if the day of month indicator is invalid
   * @throws IllegalArgumentException if the end of day flag is true when the time is not midnight
   * @throws IllegalArgumentException if `time.getNano()` returns non-zero value
   */
  public static ZoneOffsetTransitionRule of(Month month, int dayOfMonthIndicator, DayOfWeek dayOfWeek, LocalTime time, boolean timeEndOfDay, TimeDefinition timeDefinition, ZoneOffset standardOffset, ZoneOffset offsetBefore, ZoneOffset offsetAfter);

  /**
   * Gets the month of the transition.
   * @return the month of the transition, not null
   */
  public Month getMonth();

  /**
   * Gets the indicator of the day-of-month of the transition.
   * @return the day-of-month indicator, from -28 to 31 excluding 0
   */
  public int getDayOfMonthIndicator();

  /**
   * Gets the day-of-week of the transition.
   * @return the day-of-week that the transition occurs, null if the rule defines an exact date
   */
  public DayOfWeek getDayOfWeek();

  /**
   * Gets the local time of day of the transition which must be checked with `#isMidnightEndOfDay()`.
   * @return the local time of day of the transition, not null
   */
  public LocalTime getLocalTime();

  /**
   * Is the transition local time midnight at the end of day.
   * @return whether a local time of midnight is at the start or end of the day
   */
  public boolean isMidnightEndOfDay();

  /**
   * Gets the time definition, specifying how to convert the time to an instant.
   * @return the time definition, not null
   */
  public TimeDefinition getTimeDefinition();

  /**
   * Gets the standard offset in force at the transition.
   * @return the standard offset, not null
   */
  public ZoneOffset getStandardOffset();

  /**
   * Gets the offset before the transition.
   * @return the offset before, not null
   */
  public ZoneOffset getOffsetBefore();

  /**
   * Gets the offset after the transition.
   * @return the offset after, not null
   */
  public ZoneOffset getOffsetAfter();

  /**
   * Creates a transition instance for the specified year.
   * @param year the year to create a transition for, not null
   * @return the transition instance, not null
   */
  public ZoneOffsetTransition createTransition(int year);

  /**
   * Checks if this object equals another.
   * @param otherRule the other object to compare to, null returns false
   * @return true if equal
   */
  public boolean equals(Object otherRule);

  /**
   * Returns a suitable hash code.
   * @return the hash code
   */
  public int hashCode();

  /**
   * Returns a string describing this object.
   * @return a string for debugging, not null
   */
  public String toString();
}
