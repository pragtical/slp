import java.util.SimpleTimeZone;

/**
 * `SimpleTimeZone` is a concrete subclass of `TimeZone` that represents a time zone for use with a Gregorian calendar.
 */
public class SimpleTimeZone extends TimeZone {

  /**
   * Constructs a SimpleTimeZone with the given base time zone offset from GMT and time zone ID with no daylight saving time schedule.
   * @param rawOffset The base time zone offset in milliseconds to GMT.
   * @param ID The time zone name that is given to this instance.
   */
  public SimpleTimeZone(int rawOffset, String ID);

  /**
   * Constructs a SimpleTimeZone with the given base time zone offset from GMT, time zone ID, and rules for starting and ending the daylight time.
   * @param rawOffset The given base time zone offset from GMT.
   * @param ID The time zone ID which is given to this object.
   * @param startMonth The daylight saving time starting month. Month is a `MONTH` field value (0-based. e.g., 0 for January).
   * @param startDay The day of the month on which the daylight saving time starts. See the class description for the special cases of this parameter.
   * @param startDayOfWeek The daylight saving time starting day-of-week. See the class description for the special cases of this parameter.
   * @param startTime The daylight saving time starting time in local wall clock time (in milliseconds within the day), which is local standard time in this case.
   * @param endMonth The daylight saving time ending month. Month is a `MONTH` field value (0-based. e.g., 9 for October).
   * @param endDay The day of the month on which the daylight saving time ends. See the class description for the special cases of this parameter.
   * @param endDayOfWeek The daylight saving time ending day-of-week. See the class description for the special cases of this parameter.
   * @param endTime The daylight saving ending time in local wall clock time, (in milliseconds within the day) which is local daylight time in this case.
   * @throws IllegalArgumentException if the month, day, dayOfWeek, or time parameters are out of range for the start or end rule
   */
  public SimpleTimeZone(int rawOffset, String ID, int startMonth, int startDay, int startDayOfWeek, int startTime, int endMonth, int endDay, int endDayOfWeek, int endTime);

  /**
   * Constructs a SimpleTimeZone with the given base time zone offset from GMT, time zone ID, and rules for starting and ending the daylight time.
   * @param rawOffset The given base time zone offset from GMT.
   * @param ID The time zone ID which is given to this object.
   * @param startMonth The daylight saving time starting month. Month is a `MONTH` field value (0-based. e.g., 0 for January).
   * @param startDay The day of the month on which the daylight saving time starts. See the class description for the special cases of this parameter.
   * @param startDayOfWeek The daylight saving time starting day-of-week. See the class description for the special cases of this parameter.
   * @param startTime The daylight saving time starting time in local wall clock time, which is local standard time in this case.
   * @param endMonth The daylight saving time ending month. Month is a `MONTH` field value (0-based. e.g., 9 for October).
   * @param endDay The day of the month on which the daylight saving time ends. See the class description for the special cases of this parameter.
   * @param endDayOfWeek The daylight saving time ending day-of-week. See the class description for the special cases of this parameter.
   * @param endTime The daylight saving ending time in local wall clock time, which is local daylight time in this case.
   * @param dstSavings The amount of time in milliseconds saved during daylight saving time.
   * @throws IllegalArgumentException if the month, day, dayOfWeek, or time parameters are out of range for the start or end rule
   */
  public SimpleTimeZone(int rawOffset, String ID, int startMonth, int startDay, int startDayOfWeek, int startTime, int endMonth, int endDay, int endDayOfWeek, int endTime, int dstSavings);

  /**
   * Constructs a SimpleTimeZone with the given base time zone offset from GMT, time zone ID, and rules for starting and ending the daylight time.
   * @param rawOffset The given base time zone offset from GMT.
   * @param ID The time zone ID which is given to this object.
   * @param startMonth The daylight saving time starting month. Month is a `MONTH` field value (0-based. e.g., 0 for January).
   * @param startDay The day of the month on which the daylight saving time starts. See the class description for the special cases of this parameter.
   * @param startDayOfWeek The daylight saving time starting day-of-week. See the class description for the special cases of this parameter.
   * @param startTime The daylight saving time starting time in the time mode specified by `startTimeMode`.
   * @param startTimeMode The mode of the start time specified by startTime.
   * @param endMonth The daylight saving time ending month. Month is a `MONTH` field value (0-based. e.g., 9 for October).
   * @param endDay The day of the month on which the daylight saving time ends. See the class description for the special cases of this parameter.
   * @param endDayOfWeek The daylight saving time ending day-of-week. See the class description for the special cases of this parameter.
   * @param endTime The daylight saving ending time in time mode specified by `endTimeMode`.
   * @param endTimeMode The mode of the end time specified by endTime
   * @param dstSavings The amount of time in milliseconds saved during daylight saving time.
   * @throws IllegalArgumentException if the month, day, dayOfWeek, time more, or time parameters are out of range for the start or end rule, or if a time mode value is invalid.
   */
  public SimpleTimeZone(int rawOffset, String ID, int startMonth, int startDay, int startDayOfWeek, int startTime, int startTimeMode, int endMonth, int endDay, int endDayOfWeek, int endTime, int endTimeMode, int dstSavings);

  /**
   * Sets the daylight saving time starting year.
   * @param year The daylight saving starting year.
   */
  public void setStartYear(int year);

  /**
   * Sets the daylight saving time start rule.
   * @param startMonth The daylight saving time starting month. Month is a `MONTH` field value (0-based. e.g., 0 for January).
   * @param startDay The day of the month on which the daylight saving time starts. See the class description for the special cases of this parameter.
   * @param startDayOfWeek The daylight saving time starting day-of-week. See the class description for the special cases of this parameter.
   * @param startTime The daylight saving time starting time in local wall clock time, which is local standard time in this case.
   * @throws IllegalArgumentException if the `startMonth`, `startDay`, `startDayOfWeek`, or `startTime` parameters are out of range
   */
  public void setStartRule(int startMonth, int startDay, int startDayOfWeek, int startTime);

  /**
   * Sets the daylight saving time start rule to a fixed date within a month.
   * @param startMonth The daylight saving time starting month. Month is a `MONTH` field value (0-based. e.g., 0 for January).
   * @param startDay The day of the month on which the daylight saving time starts.
   * @param startTime The daylight saving time starting time in local wall clock time, which is local standard time in this case. See the class description for the special cases of this parameter.
   * @throws IllegalArgumentException if the `startMonth`, `startDayOfMonth`, or `startTime` parameters are out of range
   */
  public void setStartRule(int startMonth, int startDay, int startTime);

  /**
   * Sets the daylight saving time start rule to a weekday before or after the given date within a month, e.g., the first Monday on or after the 8th.
   * @param startMonth The daylight saving time starting month. Month is a `MONTH` field value (0-based. e.g., 0 for January).
   * @param startDay The day of the month on which the daylight saving time starts.
   * @param startDayOfWeek The daylight saving time starting day-of-week.
   * @param startTime The daylight saving time starting time in local wall clock time, which is local standard time in this case.
   * @param after If true, this rule selects the first `dayOfWeek` on or after `dayOfMonth`. If false, this rule selects the last `dayOfWeek` on or before `dayOfMonth`.
   * @throws IllegalArgumentException if the `startMonth`, `startDay`, `startDayOfWeek`, or `startTime` parameters are out of range
   */
  public void setStartRule(int startMonth, int startDay, int startDayOfWeek, int startTime, boolean after);

  /**
   * Sets the daylight saving time end rule.
   * @param endMonth The daylight saving time ending month. Month is a `MONTH` field value (0-based. e.g., 9 for October).
   * @param endDay The day of the month on which the daylight saving time ends. See the class description for the special cases of this parameter.
   * @param endDayOfWeek The daylight saving time ending day-of-week. See the class description for the special cases of this parameter.
   * @param endTime The daylight saving ending time in local wall clock time, (in milliseconds within the day) which is local daylight time in this case.
   * @throws IllegalArgumentException if the `endMonth`, `endDay`, `endDayOfWeek`, or `endTime` parameters are out of range
   */
  public void setEndRule(int endMonth, int endDay, int endDayOfWeek, int endTime);

  /**
   * Sets the daylight saving time end rule to a fixed date within a month.
   * @param endMonth The daylight saving time ending month. Month is a `MONTH` field value (0-based. e.g., 9 for October).
   * @param endDay The day of the month on which the daylight saving time ends.
   * @param endTime The daylight saving ending time in local wall clock time, (in milliseconds within the day) which is local daylight time in this case.
   * @throws IllegalArgumentException the `endMonth`, `endDay`, or `endTime` parameters are out of range
   */
  public void setEndRule(int endMonth, int endDay, int endTime);

  /**
   * Sets the daylight saving time end rule to a weekday before or after the given date within a month, e.g., the first Monday on or after the 8th.
   * @param endMonth The daylight saving time ending month. Month is a `MONTH` field value (0-based. e.g., 9 for October).
   * @param endDay The day of the month on which the daylight saving time ends.
   * @param endDayOfWeek The daylight saving time ending day-of-week.
   * @param endTime The daylight saving ending time in local wall clock time, (in milliseconds within the day) which is local daylight time in this case.
   * @param after If true, this rule selects the first `endDayOfWeek` on or after `endDay`. If false, this rule selects the last `endDayOfWeek` on or before `endDay` of the month.
   * @throws IllegalArgumentException the `endMonth`, `endDay`, `endDayOfWeek`, or `endTime` parameters are out of range
   */
  public void setEndRule(int endMonth, int endDay, int endDayOfWeek, int endTime, boolean after);

  /**
   * Returns the offset of this time zone from UTC at the given time.
   * @param date the time at which the time zone offset is found
   * @return the amount of time in milliseconds to add to UTC to get local time.
   */
  public int getOffset(long date);

  /**
   * Returns the difference in milliseconds between local time and UTC, taking into account both the raw offset and the effect of daylight saving, for the specified date and time.
   * @param era The era of the given date.
   * @param year The year in the given date.
   * @param month The month in the given date. Month is 0-based. e.g., 0 for January.
   * @param day The day-in-month of the given date.
   * @param dayOfWeek The day-of-week of the given date.
   * @param millis The milliseconds in day in standard local time.
   * @return The milliseconds to add to UTC to get local time.
   * @throws IllegalArgumentException the `era`, `month`, `day`, `dayOfWeek`, or `millis` parameters are out of range
   */
  public int getOffset(int era, int year, int month, int day, int dayOfWeek, int millis);

  /**
   * Gets the GMT offset for this time zone.
   * @return the GMT offset value in milliseconds
   */
  public int getRawOffset();

  /**
   * Sets the base time zone offset to GMT.
   */
  public void setRawOffset(int offsetMillis);

  /**
   * Sets the amount of time in milliseconds that the clock is advanced during daylight saving time.
   * @param millisSavedDuringDST the number of milliseconds the time is advanced with respect to standard time when the daylight saving time rules are in effect. A positive number, typically one hour (3600000).
   */
  public void setDSTSavings(int millisSavedDuringDST);

  /**
   * Returns the amount of time in milliseconds that the clock is advanced during daylight saving time.
   * @return the number of milliseconds the time is advanced with respect to standard time when the daylight saving rules are in effect, or 0 (zero) if this time zone doesn't observe daylight saving time.
   */
  public int getDSTSavings();

  /**
   * Queries if this time zone uses daylight saving time.
   * @return true if this time zone uses daylight saving time; false otherwise.
   */
  public boolean useDaylightTime();

  /**
   * Returns `true` if this `SimpleTimeZone` observes Daylight Saving Time.
   * @return `true` if this `SimpleTimeZone` observes Daylight Saving Time; `false` otherwise.
   */
  public boolean observesDaylightTime();

  /**
   * Queries if the given date is in daylight saving time.
   * @return true if daylight saving time is in effective at the given date; false otherwise.
   * @throws NullPointerException This method may throw a `NullPointerException` if `date` is `null`
   */
  public boolean inDaylightTime(Date date);

  /**
   * Returns a clone of this `SimpleTimeZone` instance.
   * @return a clone of this instance.
   */
  public Object clone();

  /**
   * Generates the hash code for the SimpleTimeZone object.
   * @return the hash code for this object
   */
  public int hashCode();

  /**
   * Compares the equality of two `SimpleTimeZone` objects.
   * @param obj The `SimpleTimeZone` object to be compared with.
   * @return True if the given `obj` is the same as this `SimpleTimeZone` object; false otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns `true` if this zone has the same rules and offset as another zone.
   * @param other the TimeZone object to be compared with
   * @return `true` if the given zone is a SimpleTimeZone and has the same rules and offset as this one
   */
  public boolean hasSameRules(TimeZone other);

  /**
   * Returns a string representation of this time zone.
   * @return a string representation of this time zone.
   */
  public String toString();

  /**
   * Constant for a mode of start or end time specified as wall clock time.
   */
  public static final int WALL_TIME;

  /**
   * Constant for a mode of start or end time specified as standard time.
   */
  public static final int STANDARD_TIME;

  /**
   * Constant for a mode of start or end time specified as UTC.
   */
  public static final int UTC_TIME;
}
