import java.time.chrono.ChronoZonedDateTime;

/**
 * A date-time with a time-zone in an arbitrary chronology, intended for advanced globalization use cases.
 */
public interface ChronoZonedDateTime extends Temporal, Comparable {

  /**
   * Gets a comparator that compares `ChronoZonedDateTime` in time-line order ignoring the chronology.
   * @return a comparator that compares in time-line order ignoring the chronology
   */
  public static Comparator<ChronoZonedDateTime<?>> timeLineOrder();

  /**
   * Obtains an instance of `ChronoZonedDateTime` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the date-time, not null
   * @throws DateTimeException if unable to convert to a `ChronoZonedDateTime`
   */
  public static ChronoZonedDateTime<?> from(TemporalAccessor temporal);

  /**
   * Gets the range of valid values for the specified field.
   * @param field the field to query the range for, not null
   * @return the range of valid values for the field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   */
  public ValueRange range(TemporalField field);

  /**
   * Gets the value of the specified field as an `int`.
   * @param field the field to get, not null
   * @return the value for the field, within the valid range of values
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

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
   * Gets the local date-time part of this date-time.
   * @return the local date-time part of this date-time, not null
   */
  public ChronoLocalDateTime<D> toLocalDateTime();

  /**
   * Gets the chronology of this date-time.
   * @return the chronology, not null
   */
  public Chronology getChronology();

  /**
   * Gets the zone offset, such as '+01:00'.
   * @return the zone offset, not null
   */
  public ZoneOffset getOffset();

  /**
   * Gets the zone ID, such as 'Europe/Paris'.
   * @return the zone ID, not null
   */
  public ZoneId getZone();

  /**
   * Returns a copy of this date-time changing the zone offset to the earlier of the two valid offsets at a local time-line overlap.
   * @return a `ChronoZonedDateTime` based on this date-time with the earlier offset, not null
   * @throws DateTimeException if no rules can be found for the zone
   * @throws DateTimeException if no rules are valid for this date-time
   */
  public ChronoZonedDateTime<D> withEarlierOffsetAtOverlap();

  /**
   * Returns a copy of this date-time changing the zone offset to the later of the two valid offsets at a local time-line overlap.
   * @return a `ChronoZonedDateTime` based on this date-time with the later offset, not null
   * @throws DateTimeException if no rules can be found for the zone
   * @throws DateTimeException if no rules are valid for this date-time
   */
  public ChronoZonedDateTime<D> withLaterOffsetAtOverlap();

  /**
   * Returns a copy of this date-time with a different time-zone, retaining the local date-time if possible.
   * @param zone the time-zone to change to, not null
   * @return a `ChronoZonedDateTime` based on this date-time with the requested zone, not null
   */
  public ChronoZonedDateTime<D> withZoneSameLocal(ZoneId zone);

  /**
   * Returns a copy of this date-time with a different time-zone, retaining the instant.
   * @param zone the time-zone to change to, not null
   * @return a `ChronoZonedDateTime` based on this date-time with the requested zone, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ChronoZonedDateTime<D> withZoneSameInstant(ZoneId zone);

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
  public ChronoZonedDateTime<D> with(TemporalAdjuster adjuster);

  /**
   * Returns an object of the same type as this object with the specified field altered.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return an object of the same type with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoZonedDateTime<D> with(TemporalField field, long newValue);

  /**
   * Returns an object of the same type as this object with an amount added.
   * @param amount the amount to add, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoZonedDateTime<D> plus(TemporalAmount amount);

  /**
   * Returns an object of the same type as this object with the specified period added.
   * @param amountToAdd the amount of the specified unit to add, may be negative
   * @param unit the unit of the amount to add, not null
   * @return an object of the same type with the specified period added, not null
   * @throws DateTimeException if the unit cannot be added
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoZonedDateTime<D> plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns an object of the same type as this object with an amount subtracted.
   * @param amount the amount to subtract, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoZonedDateTime<D> minus(TemporalAmount amount);

  /**
   * Returns an object of the same type as this object with the specified period subtracted.
   * @param amountToSubtract the amount of the specified unit to subtract, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return an object of the same type with the specified period subtracted, not null
   * @throws DateTimeException if the unit cannot be subtracted
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoZonedDateTime<D> minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Queries this date-time using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Formats this date-time using the specified formatter.
   * @param formatter the formatter to use, not null
   * @return the formatted date-time string, not null
   * @throws DateTimeException if an error occurs during printing
   */
  public String format(DateTimeFormatter formatter);

  /**
   * Converts this date-time to an `Instant`.
   * @return an `Instant` representing the same instant, not null
   */
  public Instant toInstant();

  /**
   * Converts this date-time to the number of seconds from the epoch of 1970-01-01T00:00:00Z.
   * @return the number of seconds from the epoch of 1970-01-01T00:00:00Z
   */
  public long toEpochSecond();

  /**
   * Compares this date-time to another date-time, including the chronology.
   * @param other the other date-time to compare to, not null
   * @return the comparator value, that is the comparison of this with the `other` values for the instant, the local date-time, the zone ID, and the chronology, in order, returning the first non-zero result, and otherwise returning zero
   */
  public int compareTo(ChronoZonedDateTime<?> other);

  /**
   * Checks if the instant of this date-time is before that of the specified date-time.
   * @param other the other date-time to compare to, not null
   * @return true if this point is before the specified date-time
   */
  public boolean isBefore(ChronoZonedDateTime<?> other);

  /**
   * Checks if the instant of this date-time is after that of the specified date-time.
   * @param other the other date-time to compare to, not null
   * @return true if this is after the specified date-time
   */
  public boolean isAfter(ChronoZonedDateTime<?> other);

  /**
   * Checks if the instant of this date-time is equal to that of the specified date-time.
   * @param other the other date-time to compare to, not null
   * @return true if the instant equals the instant of the specified date-time
   */
  public boolean isEqual(ChronoZonedDateTime<?> other);

  /**
   * Checks if this date-time is equal to another date-time.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other date-time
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
