import java.time.chrono.ChronoLocalDateTime;

/**
 * A date-time without a time-zone in an arbitrary chronology, intended for advanced globalization use cases.
 */
public interface ChronoLocalDateTime extends Temporal, TemporalAdjuster, Comparable {

  /**
   * Gets a comparator that compares `ChronoLocalDateTime` in time-line order ignoring the chronology.
   * @return a comparator that compares in time-line order ignoring the chronology
   */
  public static Comparator<ChronoLocalDateTime<?>> timeLineOrder();

  /**
   * Obtains an instance of `ChronoLocalDateTime` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the date-time, not null
   * @throws DateTimeException if unable to convert to a `ChronoLocalDateTime`
   */
  public static ChronoLocalDateTime<?> from(TemporalAccessor temporal);

  /**
   * Gets the chronology of this date-time.
   * @return the chronology, not null
   */
  public Chronology getChronology();

  /**
   * Gets the local date part of this date-time.
   * @return the date part of this date-time, not null
   */
  public D toLocalDate();

  /**
   * Gets the local time part of this date-time.
   * @return the time part of this date-time, not null
   */
  public LocalTime toLocalTime();

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field can be queried, false if not
   */
  public boolean isSupported(TemporalField field);

  /**
   * Checks if the specified unit is supported.
   * @param unit the unit to check, null returns false
   * @return true if the unit can be added/subtracted, false if not
   */
  public boolean isSupported(TemporalUnit unit);

  /**
   * Returns an adjusted object of the same type as this object with the adjustment made.
   * @param adjuster the adjuster to use, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDateTime<D> with(TemporalAdjuster adjuster);

  /**
   * Returns an object of the same type as this object with the specified field altered.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return an object of the same type with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDateTime<D> with(TemporalField field, long newValue);

  /**
   * Returns an object of the same type as this object with an amount added.
   * @param amount the amount to add, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDateTime<D> plus(TemporalAmount amount);

  /**
   * Returns an object of the same type as this object with the specified period added.
   * @param amountToAdd the amount of the specified unit to add, may be negative
   * @param unit the unit of the amount to add, not null
   * @return an object of the same type with the specified period added, not null
   * @throws DateTimeException if the unit cannot be added
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDateTime<D> plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns an object of the same type as this object with an amount subtracted.
   * @param amount the amount to subtract, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDateTime<D> minus(TemporalAmount amount);

  /**
   * Returns an object of the same type as this object with the specified period subtracted.
   * @param amountToSubtract the amount of the specified unit to subtract, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return an object of the same type with the specified period subtracted, not null
   * @throws DateTimeException if the unit cannot be subtracted
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDateTime<D> minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Queries this date-time using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have the same date and time as this object.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Formats this date-time using the specified formatter.
   * @param formatter the formatter to use, not null
   * @return the formatted date-time string, not null
   * @throws DateTimeException if an error occurs during printing
   */
  public String format(DateTimeFormatter formatter);

  /**
   * Combines this time with a time-zone to create a `ChronoZonedDateTime`.
   * @param zone the time-zone to use, not null
   * @return the zoned date-time formed from this date-time, not null
   */
  public ChronoZonedDateTime<D> atZone(ZoneId zone);

  /**
   * Converts this date-time to an `Instant`.
   * @param offset the offset to use for the conversion, not null
   * @return an `Instant` representing the same instant, not null
   */
  public Instant toInstant(ZoneOffset offset);

  /**
   * Converts this date-time to the number of seconds from the epoch of 1970-01-01T00:00:00Z.
   * @param offset the offset to use for the conversion, not null
   * @return the number of seconds from the epoch of 1970-01-01T00:00:00Z
   */
  public long toEpochSecond(ZoneOffset offset);

  /**
   * Compares this date-time to another date-time, including the chronology.
   * @param other the other date-time to compare to, not null
   * @return the comparator value, that is the comparison of this local date-time with the `other` local date-time and this chronology with the `other` chronology, in order, returning the first non-zero result, and otherwise returning zero
   */
  public int compareTo(ChronoLocalDateTime<?> other);

  /**
   * Checks if this date-time is after the specified date-time ignoring the chronology.
   * @param other the other date-time to compare to, not null
   * @return true if this is after the specified date-time
   */
  public boolean isAfter(ChronoLocalDateTime<?> other);

  /**
   * Checks if this date-time is before the specified date-time ignoring the chronology.
   * @param other the other date-time to compare to, not null
   * @return true if this is before the specified date-time
   */
  public boolean isBefore(ChronoLocalDateTime<?> other);

  /**
   * Checks if this date-time is equal to the specified date-time ignoring the chronology.
   * @param other the other date-time to compare to, not null
   * @return true if the underlying date-time is equal to the specified date-time on the timeline
   */
  public boolean isEqual(ChronoLocalDateTime<?> other);

  /**
   * Checks if this date-time is equal to another date-time, including the chronology.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other date
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this date-time.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this date-time as a `String`.
   * @return a string representation of this date-time, not null
   */
  public String toString();
}
