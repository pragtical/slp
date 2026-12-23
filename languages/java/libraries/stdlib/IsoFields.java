import java.time.temporal.IsoFields;

/**
 * Fields and units specific to the ISO-8601 calendar system, including quarter-of-year and week-based-year.
 */
public class IsoFields {

  /**
   * The field that represents the day-of-quarter.
   */
  public static final TemporalField DAY_OF_QUARTER;

  /**
   * The field that represents the quarter-of-year.
   */
  public static final TemporalField QUARTER_OF_YEAR;

  /**
   * The field that represents the week-of-week-based-year.
   */
  public static final TemporalField WEEK_OF_WEEK_BASED_YEAR;

  /**
   * The field that represents the week-based-year.
   */
  public static final TemporalField WEEK_BASED_YEAR;

  /**
   * The unit that represents week-based-years for the purpose of addition and subtraction.
   */
  public static final TemporalUnit WEEK_BASED_YEARS;

  /**
   * Unit that represents the concept of a quarter-year.
   */
  public static final TemporalUnit QUARTER_YEARS;
}
