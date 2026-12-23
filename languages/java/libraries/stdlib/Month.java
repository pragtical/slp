import java.time.Month;

/**
 * A month-of-year, such as 'July'.
 */
public class Month extends TemporalAccessor, TemporalAdjuster {

  /**
   * Return the Month constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static Month[] values();

  /**
   * Look up a Month constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static Month valueOf(String name);

  /**
   * The singleton instance for the month of January with 31 days.
   */
  public static final Month JANUARY;

  /**
   * The singleton instance for the month of February with 28 days, or 29 in a leap year.
   */
  public static final Month FEBRUARY;

  /**
   * The singleton instance for the month of March with 31 days.
   */
  public static final Month MARCH;

  /**
   * The singleton instance for the month of April with 30 days.
   */
  public static final Month APRIL;

  /**
   * The singleton instance for the month of May with 31 days.
   */
  public static final Month MAY;

  /**
   * The singleton instance for the month of June with 30 days.
   */
  public static final Month JUNE;

  /**
   * The singleton instance for the month of July with 31 days.
   */
  public static final Month JULY;

  /**
   * The singleton instance for the month of August with 31 days.
   */
  public static final Month AUGUST;

  /**
   * The singleton instance for the month of September with 30 days.
   */
  public static final Month SEPTEMBER;

  /**
   * The singleton instance for the month of October with 31 days.
   */
  public static final Month OCTOBER;

  /**
   * The singleton instance for the month of November with 30 days.
   */
  public static final Month NOVEMBER;

  /**
   * The singleton instance for the month of December with 31 days.
   */
  public static final Month DECEMBER;

  /**
   * Obtains an instance of `Month` from an `int` value.
   * @param month the month-of-year to represent, from 1 (January) to 12 (December)
   * @return the month-of-year, not null
   * @throws DateTimeException if the month-of-year is invalid
   */
  public static Month of(int month);

  /**
   * Obtains an instance of `Month` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the month-of-year, not null
   * @throws DateTimeException if unable to convert to a `Month`
   */
  public static Month from(TemporalAccessor temporal);

  /**
   * Gets the month-of-year `int` value.
   * @return the month-of-year, from 1 (January) to 12 (December)
   */
  public int getValue();

  /**
   * Gets the textual representation, such as 'Jan' or 'December'.
   * @param style the length of the text required, not null
   * @param locale the locale to use, not null
   * @return the text value of the month-of-year, not null
   */
  public String getDisplayName(TextStyle style, Locale locale);

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this month-of-year, false if not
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
   * Gets the value of the specified field from this month-of-year as an `int`.
   * @param field the field to get, not null
   * @return the value for the field, within the valid range of values
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this month-of-year as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Returns the month-of-year that is the specified number of months after this one.
   * @param months the months to add, positive or negative
   * @return the resulting month, not null
   */
  public Month plus(long months);

  /**
   * Returns the month-of-year that is the specified number of months before this one.
   * @param months the months to subtract, positive or negative
   * @return the resulting month, not null
   */
  public Month minus(long months);

  /**
   * Gets the length of this month in days.
   * @param leapYear true if the length is required for a leap year
   * @return the length of this month in days, from 28 to 31
   */
  public int length(boolean leapYear);

  /**
   * Gets the minimum length of this month in days.
   * @return the minimum length of this month in days, from 28 to 31
   */
  public int minLength();

  /**
   * Gets the maximum length of this month in days.
   * @return the maximum length of this month in days, from 29 to 31
   */
  public int maxLength();

  /**
   * Gets the day-of-year corresponding to the first day of this month.
   * @param leapYear true if the length is required for a leap year
   * @return the day of year corresponding to the first day of this month, from 1 to 336
   */
  public int firstDayOfYear(boolean leapYear);

  /**
   * Gets the month corresponding to the first month of this quarter.
   * @return the first month of the quarter corresponding to this month, not null
   */
  public Month firstMonthOfQuarter();

  /**
   * Queries this month-of-year using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have this month-of-year.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);
}
