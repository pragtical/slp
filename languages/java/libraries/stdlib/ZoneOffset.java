import java.time.ZoneOffset;

/**
 * A time-zone offset from Greenwich/UTC, such as `+02:00`.
 */
public class ZoneOffset extends ZoneId, TemporalAccessor, TemporalAdjuster, Comparable, Serializable {

  /**
   * The time-zone offset for UTC, with an ID of 'Z'.
   */
  public static final ZoneOffset UTC;

  /**
   * Constant for the minimum supported offset.
   */
  public static final ZoneOffset MIN;

  /**
   * Constant for the maximum supported offset.
   */
  public static final ZoneOffset MAX;

  /**
   * Obtains an instance of `ZoneOffset` using the ID.
   * @param offsetId the offset ID, not null
   * @return the zone-offset, not null
   * @throws DateTimeException if the offset ID is invalid
   */
  public static ZoneOffset of(String offsetId);

  /**
   * Obtains an instance of `ZoneOffset` using an offset in hours.
   * @param hours the time-zone offset in hours, from -18 to +18
   * @return the zone-offset, not null
   * @throws DateTimeException if the offset is not in the required range
   */
  public static ZoneOffset ofHours(int hours);

  /**
   * Obtains an instance of `ZoneOffset` using an offset in hours and minutes.
   * @param hours the time-zone offset in hours, from -18 to +18
   * @param minutes the time-zone offset in minutes, from 0 to &plusmn;59, sign matches hours
   * @return the zone-offset, not null
   * @throws DateTimeException if the offset is not in the required range
   */
  public static ZoneOffset ofHoursMinutes(int hours, int minutes);

  /**
   * Obtains an instance of `ZoneOffset` using an offset in hours, minutes and seconds.
   * @param hours the time-zone offset in hours, from -18 to +18
   * @param minutes the time-zone offset in minutes, from 0 to &plusmn;59, sign matches hours and seconds
   * @param seconds the time-zone offset in seconds, from 0 to &plusmn;59, sign matches hours and minutes
   * @return the zone-offset, not null
   * @throws DateTimeException if the offset is not in the required range
   */
  public static ZoneOffset ofHoursMinutesSeconds(int hours, int minutes, int seconds);

  /**
   * Obtains an instance of `ZoneOffset` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the zone-offset, not null
   * @throws DateTimeException if unable to convert to an `ZoneOffset`
   */
  public static ZoneOffset from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `ZoneOffset` specifying the total offset in seconds
   * @param totalSeconds the total time-zone offset in seconds, from -64,800 to +64,800
   * @return the ZoneOffset, not null
   * @throws DateTimeException if the offset is not in the required range
   */
  public static ZoneOffset ofTotalSeconds(int totalSeconds);

  /**
   * Gets the total zone offset in seconds.
   * @return the total zone offset amount in seconds
   */
  public int getTotalSeconds();

  /**
   * Gets the normalized zone offset ID.
   * @return the zone offset ID, not null
   */
  public String getId();

  /**
   * Gets the associated time-zone rules.
   * @return the rules, not null
   */
  public ZoneRules getRules();

  /**
   * Normalizes the time-zone ID, returning a `ZoneOffset` where possible.
   * @return the time-zone unique ID, not null
   */
  public ZoneId normalized();

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this offset, false if not
   */
  public boolean isSupported(TemporalField field);

  /**
   * Gets the range of valid values for the specified field.
   * @param field the field to query the range for, not null
   * @return the range of valid values for the field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   */
  public ValueRange range(TemporalField field);

  /**
   * Gets the value of the specified field from this offset as an `int`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this offset as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Queries this offset using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have the same offset as this object.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Compares this offset to another offset in descending order.
   * @param other the other date to compare to, not null
   * @return the comparator value, that is less than zero if this totalSeconds is less than `other` totalSeconds, zero if they are equal, greater than zero if this totalSeconds is greater than `other` totalSeconds
   * @throws NullPointerException if `other` is null
   */
  public int compareTo(ZoneOffset other);

  /**
   * Checks if this offset is equal to another offset.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other offset
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this offset.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this offset as a `String`, using the normalized ID.
   * @return a string representation of this offset, not null
   */
  public String toString();
}
