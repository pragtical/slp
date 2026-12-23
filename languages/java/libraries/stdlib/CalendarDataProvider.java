import java.util.spi.CalendarDataProvider;

/**
 * An abstract class for service providers that provide locale-dependent `Calendar` parameters.
 */
public class CalendarDataProvider extends LocaleServiceProvider {

  /**
   * Returns the first day of a week in the given `locale`.
   * @param locale the desired locale
   * @return the first day of a week; one of `Calendar#SUNDAY` .. `Calendar#SATURDAY`, or 0 if the value isn't available for the `locale`
   * @throws NullPointerException if `locale` is `null`.
   */
  public int getFirstDayOfWeek(Locale locale);

  /**
   * Returns the minimal number of days required in the first week of a year.
   * @param locale the desired locale
   * @return the minimal number of days of the first week, or 0 if the value isn't available for the `locale`
   * @throws NullPointerException if `locale` is `null`.
   */
  public int getMinimalDaysInFirstWeek(Locale locale);
}
