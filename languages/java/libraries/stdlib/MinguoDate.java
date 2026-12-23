import java.time.chrono.MinguoDate;

/**
 * A date in the Minguo calendar system.
 */
public class MinguoDate extends ChronoLocalDateImpl, ChronoLocalDate, Serializable {

  /**
   * Obtains the current `MinguoDate` from the system clock in the default time-zone.
   * @return the current date using the system clock and default time-zone, not null
   */
  public static MinguoDate now();

  /**
   * Obtains the current `MinguoDate` from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current date using the system clock, not null
   */
  public static MinguoDate now(ZoneId zone);

  /**
   * Obtains the current `MinguoDate` from the specified clock.
   * @param clock the clock to use, not null
   * @return the current date, not null
   * @throws DateTimeException if the current date cannot be obtained
   */
  public static MinguoDate now(Clock clock);

  /**
   * Obtains a `MinguoDate` representing a date in the Minguo calendar system from the proleptic-year, month-of-year and day-of-month fields.
   * @param prolepticYear the Minguo proleptic-year
   * @param month the Minguo month-of-year, from 1 to 12
   * @param dayOfMonth the Minguo day-of-month, from 1 to 31
   * @return the date in Minguo calendar system, not null
   * @throws DateTimeException if the value of any field is out of range, or if the day-of-month is invalid for the month-year
   */
  public static MinguoDate of(int prolepticYear, int month, int dayOfMonth);

  /**
   * Obtains a `MinguoDate` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the date in Minguo calendar system, not null
   * @throws DateTimeException if unable to convert to a `MinguoDate`
   */
  public static MinguoDate from(TemporalAccessor temporal);

  /**
   * Gets the chronology of this date, which is the Minguo calendar system.
   * @return the Minguo chronology, not null
   */
  public MinguoChronology getChronology();

  /**
   * Gets the era applicable at this date.
   * @return the era applicable at this date, not null
   */
  public MinguoEra getEra();

  /**
   * Returns the length of the month represented by this date.
   * @return the length of the month in days
   */
  public int lengthOfMonth();

  /**
   * Gets the range of valid values for the specified field.
   * @param field the field to query the range for, not null
   * @return the range of valid values for the field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   */
  public ValueRange range(TemporalField field);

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
   * Returns an object of the same type as this object with the specified field altered.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return an object of the same type with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public MinguoDate with(TemporalField field, long newValue);

  /**
   * Returns an adjusted object of the same type as this object with the adjustment made.
   * @param adjuster the adjuster to use, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public MinguoDate with(TemporalAdjuster adjuster);

  /**
   * Returns an object of the same type as this object with an amount added.
   * @param amount the amount to add, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public MinguoDate plus(TemporalAmount amount);

  /**
   * Returns an object of the same type as this object with an amount subtracted.
   * @param amount the amount to subtract, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public MinguoDate minus(TemporalAmount amount);

  /**
   * Returns an object of the same type as this object with the specified period added.
   * @param amountToAdd the amount of the specified unit to add, may be negative
   * @param unit the unit of the amount to add, not null
   * @return an object of the same type with the specified period added, not null
   * @throws DateTimeException if the unit cannot be added
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public MinguoDate plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns an object of the same type as this object with the specified period subtracted.
   * @param amountToSubtract the amount of the specified unit to subtract, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return an object of the same type with the specified period subtracted, not null
   * @throws DateTimeException if the unit cannot be subtracted
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public MinguoDate minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Combines this date with a time to create a `ChronoLocalDateTime`.
   * @param localTime the local time to use, not null
   * @return the local date-time formed from this date and the specified time, not null
   */
  public ChronoLocalDateTime<MinguoDate> atTime(LocalTime localTime);

  /**
   * Measure the interval to `endDate` in years, months and days in this chronology. Earlier end dates yield a negative period.
   */
  public ChronoPeriod until(ChronoLocalDate endDate);

  /**
   * Converts this date to the Epoch Day.
   * @return the Epoch Day equivalent to this date
   */
  public long toEpochDay();

  /**
   * Compares this date to another date, including the chronology.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other date
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this date.
   * @return a suitable hash code based only on the Chronology and the date
   */
  public int hashCode();
}
