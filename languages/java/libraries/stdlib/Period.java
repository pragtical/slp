import java.time.Period;

/**
 * A date-based amount of time in the ISO-8601 calendar system, such as '2 years, 3 months and 4 days'.
 */
public class Period extends ChronoPeriod, Serializable {

  /**
   * A constant for a period of zero.
   */
  public static final Period ZERO;

  /**
   * Obtains a `Period` representing a number of years.
   * @param years the number of years, positive or negative
   * @return the period of years, not null
   */
  public static Period ofYears(int years);

  /**
   * Obtains a `Period` representing a number of months.
   * @param months the number of months, positive or negative
   * @return the period of months, not null
   */
  public static Period ofMonths(int months);

  /**
   * Obtains a `Period` representing a number of weeks.
   * @param weeks the number of weeks, positive or negative
   * @return the period, with the input weeks converted to days, not null
   */
  public static Period ofWeeks(int weeks);

  /**
   * Obtains a `Period` representing a number of days.
   * @param days the number of days, positive or negative
   * @return the period of days, not null
   */
  public static Period ofDays(int days);

  /**
   * Obtains a `Period` representing a number of years, months and days.
   * @param years the amount of years, may be negative
   * @param months the amount of months, may be negative
   * @param days the amount of days, may be negative
   * @return the period of years, months and days, not null
   */
  public static Period of(int years, int months, int days);

  /**
   * Obtains an instance of `Period` from a temporal amount.
   * @param amount the temporal amount to convert, not null
   * @return the equivalent period, not null
   * @throws DateTimeException if unable to convert to a `Period`
   * @throws ArithmeticException if the amount of years, months or days exceeds an int
   */
  public static Period from(TemporalAmount amount);

  /**
   * Obtains a `Period` from a text string such as `PnYnMnD`.
   * @param text the text to parse, not null
   * @return the parsed period, not null
   * @throws DateTimeParseException if the text cannot be parsed to a period
   */
  public static Period parse(CharSequence text);

  /**
   * Obtains a `Period` consisting of the number of years, months, and days between two dates.
   * @param startDateInclusive the start date, inclusive, not null
   * @param endDateExclusive the end date, exclusive, not null
   * @return the period between this date and the end date, not null
   */
  public static Period between(LocalDate startDateInclusive, LocalDate endDateExclusive);

  /**
   * Gets the value of the requested unit.
   * @param unit the `TemporalUnit` for which to return the value
   * @return the long value of the unit
   * @throws DateTimeException if the unit is not supported
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public long get(TemporalUnit unit);

  /**
   * Gets the set of units supported by this period.
   * @return a list containing the years, months and days units, not null
   */
  public List<TemporalUnit> getUnits();

  /**
   * Gets the chronology of this period, which is the ISO calendar system.
   * @return the ISO chronology, not null
   */
  public IsoChronology getChronology();

  /**
   * Checks if all three units of this period are zero.
   * @return true if this period is zero-length
   */
  public boolean isZero();

  /**
   * Checks if any of the three units of this period are negative.
   * @return true if any unit of this period is negative
   */
  public boolean isNegative();

  /**
   * Gets the amount of years of this period.
   * @return the amount of years of this period, may be negative
   */
  public int getYears();

  /**
   * Gets the amount of months of this period.
   * @return the amount of months of this period, may be negative
   */
  public int getMonths();

  /**
   * Gets the amount of days of this period.
   * @return the amount of days of this period, may be negative
   */
  public int getDays();

  /**
   * Returns a copy of this period with the specified amount of years.
   * @param years the years to represent, may be negative
   * @return a `Period` based on this period with the requested years, not null
   */
  public Period withYears(int years);

  /**
   * Returns a copy of this period with the specified amount of months.
   * @param months the months to represent, may be negative
   * @return a `Period` based on this period with the requested months, not null
   */
  public Period withMonths(int months);

  /**
   * Returns a copy of this period with the specified amount of days.
   * @param days the days to represent, may be negative
   * @return a `Period` based on this period with the requested days, not null
   */
  public Period withDays(int days);

  /**
   * Returns a copy of this period with the specified period added.
   * @param amountToAdd the amount to add, not null
   * @return a `Period` based on this period with the requested period added, not null
   * @throws DateTimeException if the specified amount has a non-ISO chronology or contains an invalid unit
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this period with the specified years added.
   * @param yearsToAdd the years to add, positive or negative
   * @return a `Period` based on this period with the specified years added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period plusYears(long yearsToAdd);

  /**
   * Returns a copy of this period with the specified months added.
   * @param monthsToAdd the months to add, positive or negative
   * @return a `Period` based on this period with the specified months added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period plusMonths(long monthsToAdd);

  /**
   * Returns a copy of this period with the specified days added.
   * @param daysToAdd the days to add, positive or negative
   * @return a `Period` based on this period with the specified days added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period plusDays(long daysToAdd);

  /**
   * Returns a copy of this period with the specified period subtracted.
   * @param amountToSubtract the amount to subtract, not null
   * @return a `Period` based on this period with the requested period subtracted, not null
   * @throws DateTimeException if the specified amount has a non-ISO chronology or contains an invalid unit
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period minus(TemporalAmount amountToSubtract);

  /**
   * Returns a copy of this period with the specified years subtracted.
   * @param yearsToSubtract the years to subtract, positive or negative
   * @return a `Period` based on this period with the specified years subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period minusYears(long yearsToSubtract);

  /**
   * Returns a copy of this period with the specified months subtracted.
   * @param monthsToSubtract the years to subtract, positive or negative
   * @return a `Period` based on this period with the specified months subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period minusMonths(long monthsToSubtract);

  /**
   * Returns a copy of this period with the specified days subtracted.
   * @param daysToSubtract the days to subtract, positive or negative
   * @return a `Period` based on this period with the specified days subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period minusDays(long daysToSubtract);

  /**
   * Returns a new instance with each element in this period multiplied by the specified scalar.
   * @param scalar the scalar to multiply by, not null
   * @return a `Period` based on this period with the amounts multiplied by the scalar, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period multipliedBy(int scalar);

  /**
   * Returns a new instance with each amount in this period negated.
   * @return a `Period` based on this period with the amounts negated, not null
   * @throws ArithmeticException if numeric overflow occurs, which only happens if one of the units has the value `Integer.MIN_VALUE`
   */
  public Period negated();

  /**
   * Returns a copy of this period with the years and months normalized.
   * @return a `Period` based on this period with excess months normalized to years, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Period normalized();

  /**
   * Gets the total number of months in this period.
   * @return the total number of months in the period, may be negative
   */
  public long toTotalMonths();

  /**
   * Adds this period to the specified temporal object.
   * @param temporal the temporal object to adjust, not null
   * @return an object of the same type with the adjustment made, not null
   * @throws DateTimeException if unable to add
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal addTo(Temporal temporal);

  /**
   * Subtracts this period from the specified temporal object.
   * @param temporal the temporal object to adjust, not null
   * @return an object of the same type with the adjustment made, not null
   * @throws DateTimeException if unable to subtract
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal subtractFrom(Temporal temporal);

  /**
   * Checks if this period is equal to another period.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other period
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this period.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this period as a `String`, such as `P6Y3M1D`.
   * @return a string representation of this period, not null
   */
  public String toString();
}
