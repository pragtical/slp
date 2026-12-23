import java.util.spi.CalendarNameProvider;

/**
 * An abstract class for service providers that provide localized string representations (display names) of `Calendar` field values.
 */
public class CalendarNameProvider extends LocaleServiceProvider {

  /**
   * Returns the string representation (display name) of the calendar `field value` in the given `style` and `locale`.
   * @param calendarType the calendar type. (Any calendar type given by `locale` is ignored.)
   * @param field the `Calendar` field index, such as `Calendar#DAY_OF_WEEK`
   * @param value the value of the `Calendar field`, such as `Calendar#MONDAY`
   * @param style the string representation style: one of `Calendar#SHORT_FORMAT` (`SHORT`), `Calendar#SHORT_STANDALONE`, `Calendar#LONG_FORMAT` (`LONG`), `Calendar#LONG_STANDALONE`, `Calendar#NARROW_FORMAT`, or `Calendar#NARROW_STANDALONE`
   * @param locale the desired locale
   * @return the string representation of the `field value`, or `null` if the string representation is not applicable or the given calendar type is unknown
   * @throws IllegalArgumentException if `field` or `style` is invalid
   * @throws NullPointerException if `locale` is `null`
   */
  public String getDisplayName(String calendarType, int field, int value, int style, Locale locale);

  /**
   * Returns a `Map` containing all string representations (display names) of the `Calendar` `field` in the given `style` and `locale` and their corresponding field values.
   * @param calendarType the calendar type. (Any calendar type given by `locale` is ignored.)
   * @param field the calendar field for which the display names are returned
   * @param locale the desired locale
   * @return a `Map` containing all display names of `field` in `style` and `locale` and their `field` values, or `null` if no display names are defined for `field`
   * @throws NullPointerException if `locale` is `null`
   */
  public Map<String, Integer> getDisplayNames(String calendarType, int field, int style, Locale locale);
}
