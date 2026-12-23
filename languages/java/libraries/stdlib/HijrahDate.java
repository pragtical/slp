import java.time.chrono.HijrahDate;

/**
 * A date in the Hijrah calendar system.
 */
public class HijrahDate extends ChronoLocalDateImpl, ChronoLocalDate, Serializable {

  /**
   * Obtains the current `HijrahDate` of the Islamic Umm Al-Qura calendar in the default time-zone.
   * @return the current date using the system clock and default time-zone, not null
   */
  public static HijrahDate now();

  /**
   * Obtains the current `HijrahDate` of the Islamic Umm Al-Qura calendar in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current date using the system clock, not null
   */
  public static HijrahDate now(ZoneId zone);

  /**
   * Obtains the current `HijrahDate` of the Islamic Umm Al-Qura calendar from the specified clock.
   * @param clock the clock to use, not null
   * @return the current date, not null
   * @throws DateTimeException if the current date cannot be obtained
   */
  public static HijrahDate now(Clock clock);

  /**
   * Obtains a `HijrahDate` of the Islamic Umm Al-Qura calendar from the proleptic-year, month-of-year and day-of-month fields.
   * @param prolepticYear the Hijrah proleptic-year
   * @param month the Hijrah month-of-year, from 1 to 12
   * @param dayOfMonth the Hijrah day-of-month, from 1 to 30
   * @return the date in Hijrah calendar system, not null
   * @throws DateTimeException if the value of any field is out of range, or if the day-of-month is invalid for the month-year
   */
  public static HijrahDate of(int prolepticYear, int month, int dayOfMonth);

  /**
   * Obtains a `HijrahDate` of the Islamic Umm Al-Qura calendar from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the date in Hijrah calendar system, not null
   * @throws DateTimeException if unable to convert to a `HijrahDate`
   */
  public static HijrahDate from(TemporalAccessor temporal);

  /**
   * Gets the chronology of this date, which is the Hijrah calendar system.
   * @return the Hijrah chronology, not null
   */
  public HijrahChronology getChronology();

  /**
   * Gets the era applicable at this date.
   * @return the era applicable at this date, not null
   */
  public HijrahEra getEra();

  /**
   * Returns the length of the month represented by this date.
   * @return the length of the month in days
   */
  public int lengthOfMonth();

  /**
   * Returns the length of the year represented by this date.
   * @return the length of the year in days
   */
  public int lengthOfYear();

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
  public HijrahDate with(TemporalField field, long newValue);

  /**
   * Returns an adjusted object of the same type as this object with the adjustment made.
   * @param adjuster the adjuster to use, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public HijrahDate with(TemporalAdjuster adjuster);

  /**
   * Returns a `HijrahDate` with the Chronology requested.
   * @param chronology the new HijrahChonology, non-null
   * @return a HijrahDate with the requested HijrahChronology, non-null
   */
  public HijrahDate withVariant(HijrahChronology chronology);

  /**
   * Returns an object of the same type as this object with an amount added.
   * @param amount the amount to add, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public HijrahDate plus(TemporalAmount amount);

  /**
   * Returns an object of the same type as this object with an amount subtracted.
   * @param amount the amount to subtract, not null
   * @return an object of the same type with the specified adjustment made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public HijrahDate minus(TemporalAmount amount);

  /**
   * Converts this date to the Epoch Day.
   * @return the Epoch Day equivalent to this date
   */
  public long toEpochDay();

  /**
   * Checks if the year is a leap year, according to the Hijrah calendar system rules.
   * @return true if this date is in a leap year
   */
  public boolean isLeapYear();

  /**
   * Returns an object of the same type as this object with the specified period added.
   * @param amountToAdd the amount of the specified unit to add, may be negative
   * @param unit the unit of the amount to add, not null
   * @return an object of the same type with the specified period added, not null
   * @throws DateTimeException if the unit cannot be added
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public HijrahDate plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns an object of the same type as this object with the specified period subtracted.
   * @param amountToSubtract the amount of the specified unit to subtract, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return an object of the same type with the specified period subtracted, not null
   * @throws DateTimeException if the unit cannot be subtracted
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public HijrahDate minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Combines this date with a time to create a `ChronoLocalDateTime`.
   * @param localTime the local time to use, not null
   * @return the local date-time formed from this date and the specified time, not null
   */
  public ChronoLocalDateTime<HijrahDate> atTime(LocalTime localTime);

  /**
   * Measure the interval to `endDate` in years, months and days in this chronology. Earlier end dates yield a negative period.
   */
  public ChronoPeriod until(ChronoLocalDate endDate);

  /**
   * Compares this date to another date, including the chronology.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other date and the Chronologies are equal
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this date.
   * @return a suitable hash code based only on the Chronology and the date
   */
  public int hashCode();
}
