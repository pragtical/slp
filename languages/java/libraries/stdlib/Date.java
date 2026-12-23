import java.util.Date;

/**
 * The class `Date` represents a specific instant in time, with millisecond precision.
 */
public class Date extends Serializable, Cloneable, Comparable {

  /**
   * Allocates a `Date` object and initializes it so that it represents the time at which it was allocated, measured to the nearest millisecond.
   */
  public Date();

  /**
   * Allocates a `Date` object and initializes it to represent the specified number of milliseconds since the standard base time known as "the epoch", namely January 1, 1970, 00:00:00 GMT.
   * @param date the milliseconds since January 1, 1970, 00:00:00 GMT.
   */
  public Date(long date);

  /**
   * Allocates a `Date` object and initializes it so that it represents midnight, local time, at the beginning of the day specified by the `year`, `month`, and `date` arguments.
   * @param year the year minus 1900.
   * @param month the month between 0-11.
   * @param date the day of the month between 1-31.
   */
  public Date(int year, int month, int date);

  /**
   * Allocates a `Date` object and initializes it so that it represents the instant at the start of the minute specified by the `year`, `month`, `date`, `hrs`, and `min` arguments, in the local time zone.
   * @param year the year minus 1900.
   * @param month the month between 0-11.
   * @param date the day of the month between 1-31.
   * @param hrs the hours between 0-23.
   * @param min the minutes between 0-59.
   */
  public Date(int year, int month, int date, int hrs, int min);

  /**
   * Allocates a `Date` object and initializes it so that it represents the instant at the start of the second specified by the `year`, `month`, `date`, `hrs`, `min`, and `sec` arguments, in the local time zone.
   * @param year the year minus 1900.
   * @param month the month between 0-11.
   * @param date the day of the month between 1-31.
   * @param hrs the hours between 0-23.
   * @param min the minutes between 0-59.
   * @param sec the seconds between 0-59.
   */
  public Date(int year, int month, int date, int hrs, int min, int sec);

  /**
   * Allocates a `Date` object and initializes it so that it represents the date and time indicated by the string `s`, which is interpreted as if by the `Date#parse` method.
   * @param s a string representation of the date.
   * @throws IllegalArgumentException if `s` cannot be interpreted as a representation of a date and time.
   */
  public Date(String s);

  /**
   * Return a copy of this object.
   */
  public Object clone();

  /**
   * Determines the date and time based on the arguments.
   * @param year the year minus 1900.
   * @param month the month between 0-11.
   * @param date the day of the month between 1-31.
   * @param hrs the hours between 0-23.
   * @param min the minutes between 0-59.
   * @param sec the seconds between 0-59.
   * @return the number of milliseconds since January 1, 1970, 00:00:00 GMT for the date and time specified by the arguments.
   */
  public static long UTC(int year, int month, int date, int hrs, int min, int sec);

  /**
   * Attempts to interpret the string `s` as a representation of a date and time.
   * @param s a string to be parsed as a date.
   * @return the number of milliseconds since January 1, 1970, 00:00:00 GMT represented by the string argument.
   * @throws IllegalArgumentException if `s` cannot be interpreted as a representation of a date and time.
   */
  public static long parse(String s);

  /**
   * Returns a value that is the result of subtracting 1900 from the year that contains or begins with the instant in time represented by this `Date` object, as interpreted in the local time zone.
   * @return the year represented by this date, minus 1900.
   */
  public int getYear();

  /**
   * Sets the year of this `Date` object to be the specified value plus 1900.
   * @param year the year value.
   */
  public void setYear(int year);

  /**
   * Returns a number representing the month that contains or begins with the instant in time represented by this `Date` object.
   * @return the month represented by this date.
   */
  public int getMonth();

  /**
   * Sets the month of this date to the specified value.
   * @param month the month value between 0-11.
   */
  public void setMonth(int month);

  /**
   * Returns the day of the month represented by this `Date` object.
   * @return the day of the month represented by this date.
   */
  public int getDate();

  /**
   * Sets the day of the month of this `Date` object to the specified value.
   * @param date the day of the month value between 1-31.
   */
  public void setDate(int date);

  /**
   * Returns the day of the week represented by this date.
   * @return the day of the week represented by this date.
   */
  public int getDay();

  /**
   * Returns the hour represented by this `Date` object.
   * @return the hour represented by this date.
   */
  public int getHours();

  /**
   * Sets the hour of this `Date` object to the specified value.
   * @param hours the hour value.
   */
  public void setHours(int hours);

  /**
   * Returns the number of minutes past the hour represented by this date, as interpreted in the local time zone.
   * @return the number of minutes past the hour represented by this date.
   */
  public int getMinutes();

  /**
   * Sets the minutes of this `Date` object to the specified value.
   * @param minutes the value of the minutes.
   */
  public void setMinutes(int minutes);

  /**
   * Returns the number of seconds past the minute represented by this date.
   * @return the number of seconds past the minute represented by this date.
   */
  public int getSeconds();

  /**
   * Sets the seconds of this `Date` to the specified value.
   * @param seconds the seconds value.
   */
  public void setSeconds(int seconds);

  /**
   * Returns the number of milliseconds since January 1, 1970, 00:00:00 GMT represented by this `Date` object.
   * @return the number of milliseconds since January 1, 1970, 00:00:00 GMT represented by this date.
   */
  public long getTime();

  /**
   * Sets this `Date` object to represent a point in time that is `time` milliseconds after January 1, 1970 00:00:00 GMT.
   * @param time the number of milliseconds.
   */
  public void setTime(long time);

  /**
   * Tests if this date is before the specified date.
   * @param when a date.
   * @return `true` if and only if the instant of time represented by this `Date` object is strictly earlier than the instant represented by `when`; `false` otherwise.
   * @throws NullPointerException if `when` is null.
   */
  public boolean before(Date when);

  /**
   * Tests if this date is after the specified date.
   * @param when a date.
   * @return `true` if and only if the instant represented by this `Date` object is strictly later than the instant represented by `when`; `false` otherwise.
   * @throws NullPointerException if `when` is null.
   */
  public boolean after(Date when);

  /**
   * Compares two dates for equality.
   * @param obj the object to compare with.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Compares two Dates for ordering.
   * @param anotherDate the `Date` to be compared.
   * @return the value `0` if the argument Date is equal to this Date; a value less than `0` if this Date is before the Date argument; and a value greater than `0` if this Date is after the Date argument.
   * @throws NullPointerException if `anotherDate` is null.
   */
  public int compareTo(Date anotherDate);

  /**
   * Returns a hash code value for this object.
   * @return a hash code value for this object.
   */
  public int hashCode();

  /**
   * Converts this `Date` object to a `String` of the form: <blockquote>
   * @return a string representation of this date.
   */
  public String toString();

  /**
   * Creates a string representation of this `Date` object in an implementation-dependent form.
   * @return a string representation of this date, using the locale conventions.
   */
  public String toLocaleString();

  /**
   * Creates a string representation of this `Date` object of the form: <blockquote>
   * @return a string representation of this date, using the Internet GMT conventions.
   */
  public String toGMTString();

  /**
   * Returns the offset, measured in minutes, for the local time zone relative to UTC that is appropriate for the time represented by this `Date` object.
   * @return the time-zone offset, in minutes, for the current time zone.
   */
  public int getTimezoneOffset();

  /**
   * Obtains an instance of `Date` from an `Instant` object.
   * @param instant the instant to convert
   * @return a `Date` representing the same point on the time-line as the provided instant
   * @throws NullPointerException if `instant` is null.
   * @throws IllegalArgumentException if the instant is too large to represent as a `Date`
   */
  public static Date from(Instant instant);

  /**
   * Converts this `Date` object to an `Instant`.
   * @return an instant representing the same point on the time-line as this `Date` object
   */
  public Instant toInstant();
}
