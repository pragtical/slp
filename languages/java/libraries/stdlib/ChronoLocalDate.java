import java.time.chrono.ChronoLocalDate;

/**
 * A date without time-of-day or time-zone in an arbitrary chronology, intended for advanced globalization use cases.
 */
public interface ChronoLocalDate extends Temporal, TemporalAdjuster, Comparable {

  /**
   * Gets a comparator that compares `ChronoLocalDate` in time-line order ignoring the chronology.
   * @return a comparator that compares in time-line order ignoring the chronology
   */
  public static Comparator<ChronoLocalDate> timeLineOrder();

  /**
   * Obtains an instance of `ChronoLocalDate` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the date, not null
   * @throws DateTimeException if unable to convert to a `ChronoLocalDate`
   */
  public static ChronoLocalDate from(TemporalAccessor temporal);

  /**
   * Gets the chronology of this date.
   * @return the chronology, not null
   */
  public Chronology getChronology();

  /**
   * Gets the era, as defined by the chronology.
   * @return the chronology specific era constant applicable at this date, not null
   */
  public Era getEra();

  /**
   * Checks if the year is a leap year, as defined by the calendar system.
   * @return true if this date is in a leap year, false otherwise
   */
  public boolean isLeapYear();

  /**
   * Returns the length of the month represented by this date, as defined by the calendar system.
   * @return the length of the month in days
   */
  public int lengthOfMonth();

  /**
   * Returns the length of the year represented by this date, as defined by the calendar system.
   * @return the length of the year in days
   */
  public int lengthOfYear();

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
  public ChronoLocalDate with(TemporalAdjuster adjuster);

  /**
   * Returns an object of the same type as this object with the specified field altered.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return an object of the same type with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDate with(TemporalField field, long newValue);

  /**
   * Returns an object of the same type as this object with an amount added.
   * @param amount the amount to add, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDate plus(TemporalAmount amount);

  /**
   * Returns an object of the same type as this object with the specified period added.
   * @param amountToAdd the amount of the specified unit to add, may be negative
   * @param unit the unit of the amount to add, not null
   * @return an object of the same type with the specified period added, not null
   * @throws DateTimeException if the unit cannot be added
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDate plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns an object of the same type as this object with an amount subtracted.
   * @param amount the amount to subtract, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDate minus(TemporalAmount amount);

  /**
   * Returns an object of the same type as this object with the specified period subtracted.
   * @param amountToSubtract the amount of the specified unit to subtract, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return an object of the same type with the specified period subtracted, not null
   * @throws DateTimeException if the unit cannot be subtracted
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoLocalDate minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Queries this date using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have the same date as this object.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Calculates the amount of time until another date in terms of the specified unit.
   * @param endExclusive the end date, exclusive, which is converted to a `ChronoLocalDate` in the same chronology, not null
   * @param unit the unit to measure the amount in, not null
   * @return the amount of time between this date and the end date
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to a `ChronoLocalDate`
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long until(Temporal endExclusive, TemporalUnit unit);

  /**
   * Calculates the period between this date and another date as a `ChronoPeriod`.
   * @param endDateExclusive the end date, exclusive, which may be in any chronology, not null
   * @return the period between this date and the end date, not null
   * @throws DateTimeException if the period cannot be calculated
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoPeriod until(ChronoLocalDate endDateExclusive);

  /**
   * Formats this date using the specified formatter.
   * @param formatter the formatter to use, not null
   * @return the formatted date string, not null
   * @throws DateTimeException if an error occurs during printing
   */
  public String format(DateTimeFormatter formatter);

  /**
   * Combines this date with a time to create a `ChronoLocalDateTime`.
   * @param localTime the local time to use, not null
   * @return the local date-time formed from this date and the specified time, not null
   */
  public ChronoLocalDateTime<?> atTime(LocalTime localTime);

  /**
   * Converts this date to the Epoch Day.
   * @return the Epoch Day equivalent to this date
   */
  public long toEpochDay();

  /**
   * Compares this date to another date, including the chronology.
   * @param other the other date to compare to, not null
   * @return the comparator value, that is the comparison of this local date with the `other` local date and this chronology with the `other` chronology, in order, returning the first non-zero result, and otherwise returning zero
   */
  public int compareTo(ChronoLocalDate other);

  /**
   * Checks if this date is after the specified date ignoring the chronology.
   * @param other the other date to compare to, not null
   * @return true if this is after the specified date
   */
  public boolean isAfter(ChronoLocalDate other);

  /**
   * Checks if this date is before the specified date ignoring the chronology.
   * @param other the other date to compare to, not null
   * @return true if this is before the specified date
   */
  public boolean isBefore(ChronoLocalDate other);

  /**
   * Checks if this date is equal to the specified date ignoring the chronology.
   * @param other the other date to compare to, not null
   * @return true if the underlying date is equal to the specified date
   */
  public boolean isEqual(ChronoLocalDate other);

  /**
   * Checks if this date is equal to another date, including the chronology.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other date
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this date.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this date as a `String`.
   * @return the formatted date, not null
   */
  public String toString();
}
