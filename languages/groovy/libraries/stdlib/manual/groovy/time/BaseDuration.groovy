import groovy.time.BaseDuration;

/** Use `groovy.time.BaseDuration` to access these members. */
class BaseDuration {

  /** Compares this duration with another by their millisecond values. */
  int compareTo(BaseDuration otherDuration);

  /** Returns the computed date relative to now. */
  Date getNow();

  /** Returns the computed date relative to today. */
  Date getToday();

  /** Returns the date represented by this duration ago. */
  Date getAgo();

  /** Returns the day component. */
  int getDays();

  /** Returns a helper for computing dates relative to now. */
  BaseDuration.From getFrom();

  /** Returns the hour component. */
  int getHours();

  /** Returns the millisecond component. */
  int getMillis();

  /** Returns the minute component. */
  int getMinutes();

  /** Returns the month component. */
  int getMonths();

  /** Returns the second component. */
  int getSeconds();

  /** Returns the year component. */
  int getYears();

  /** Adds this duration to the supplied date. */
  Date plus(Date date);

  /** Converts this duration to milliseconds. */
  long toMilliseconds();

  /** Returns a human-readable representation of this duration. */
  String toString();

}
