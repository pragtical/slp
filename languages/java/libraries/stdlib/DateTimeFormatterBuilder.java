import java.time.format.DateTimeFormatterBuilder;

/**
 * Builder to create date-time formatters.
 */
public class DateTimeFormatterBuilder {

  /**
   * Gets the formatting pattern for date and time styles for a locale and chronology.
   * @param dateStyle the FormatStyle for the date, null for time-only pattern
   * @param timeStyle the FormatStyle for the time, null for date-only pattern
   * @param chrono the Chronology, non-null
   * @param locale the locale, non-null
   * @return the locale and Chronology specific formatting pattern
   * @throws IllegalArgumentException if both dateStyle and timeStyle are null
   */
  public static String getLocalizedDateTimePattern(FormatStyle dateStyle, FormatStyle timeStyle, Chronology chrono, Locale locale);

  /**
   * Returns the formatting pattern for the requested template for a locale and chronology.
   * @param requestedTemplate the requested template, not null
   * @param chrono the Chronology, non-null
   * @param locale the locale, non-null
   * @return the locale and Chronology specific formatting pattern
   * @throws IllegalArgumentException if `requestedTemplate` does not match the regular expression syntax described in `#appendLocalized(String)`.
   * @throws DateTimeException if a match for the localized pattern for `requestedTemplate` is not available
   */
  public static String getLocalizedDateTimePattern(String requestedTemplate, Chronology chrono, Locale locale);

  /**
   * Constructs a new instance of the builder.
   */
  public DateTimeFormatterBuilder();

  /**
   * Changes the parse style to be case sensitive for the remainder of the formatter.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder parseCaseSensitive();

  /**
   * Changes the parse style to be case insensitive for the remainder of the formatter.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder parseCaseInsensitive();

  /**
   * Changes the parse style to be strict for the remainder of the formatter.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder parseStrict();

  /**
   * Changes the parse style to be lenient for the remainder of the formatter.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder parseLenient();

  /**
   * Appends a default value for a field to the formatter for use in parsing.
   * @param field the field to default the value of, not null
   * @param value the value to default the field to
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder parseDefaulting(TemporalField field, long value);

  /**
   * Appends the value of a date-time field to the formatter using a normal output style.
   * @param field the field to append, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendValue(TemporalField field);

  /**
   * Appends the value of a date-time field to the formatter using a fixed width, zero-padded approach.
   * @param field the field to append, not null
   * @param width the width of the printed field, from 1 to 19
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if the width is invalid
   */
  public DateTimeFormatterBuilder appendValue(TemporalField field, int width);

  /**
   * Appends the value of a date-time field to the formatter providing full control over formatting.
   * @param field the field to append, not null
   * @param minWidth the minimum field width of the printed field, from 1 to 19
   * @param maxWidth the maximum field width of the printed field, from 1 to 19
   * @param signStyle the positive/negative output style, not null
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if the widths are invalid
   */
  public DateTimeFormatterBuilder appendValue(TemporalField field, int minWidth, int maxWidth, SignStyle signStyle);

  /**
   * Appends the reduced value of a date-time field to the formatter.
   * @param field the field to append, not null
   * @param width the field width of the printed and parsed field, from 1 to 10
   * @param maxWidth the maximum field width of the printed field, from 1 to 10
   * @param baseValue the base value of the range of valid values
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if the width or base value is invalid
   */
  public DateTimeFormatterBuilder appendValueReduced(TemporalField field, int width, int maxWidth, int baseValue);

  /**
   * Appends the reduced value of a date-time field to the formatter.
   * @param field the field to append, not null
   * @param width the field width of the printed and parsed field, from 1 to 10
   * @param maxWidth the maximum field width of the printed field, from 1 to 10
   * @param baseDate the base date used to calculate the base value for the range of valid values in the parsed chronology, not null
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if the width or base value is invalid
   */
  public DateTimeFormatterBuilder appendValueReduced(TemporalField field, int width, int maxWidth, ChronoLocalDate baseDate);

  /**
   * Appends the fractional value of a date-time field to the formatter.
   * @param field the field to append, not null
   * @param minWidth the minimum width of the field excluding the decimal point, from 0 to 9
   * @param maxWidth the maximum width of the field excluding the decimal point, from 1 to 9
   * @param decimalPoint whether to output the localized decimal point symbol
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if the field has a variable set of valid values or either width is invalid
   */
  public DateTimeFormatterBuilder appendFraction(TemporalField field, int minWidth, int maxWidth, boolean decimalPoint);

  /**
   * Appends the text of a date-time field to the formatter using the full text style.
   * @param field the field to append, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendText(TemporalField field);

  /**
   * Appends the text of a date-time field to the formatter.
   * @param field the field to append, not null
   * @param textStyle the text style to use, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendText(TemporalField field, TextStyle textStyle);

  /**
   * Appends the text of a date-time field to the formatter using the specified map to supply the text.
   * @param field the field to append, not null
   * @param textLookup the map from the value to the text
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendText(TemporalField field, Map<Long, String> textLookup);

  /**
   * Appends an instant using ISO-8601 to the formatter, formatting fractional digits in groups of three.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendInstant();

  /**
   * Appends an instant using ISO-8601 to the formatter with control over the number of fractional digits.
   * @param fractionalDigits the number of fractional second digits to format with, from 0 to 9, or -1 to use as many digits as necessary
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if the number of fractional digits is invalid
   */
  public DateTimeFormatterBuilder appendInstant(int fractionalDigits);

  /**
   * Appends the zone offset, such as '+01:00', to the formatter.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendOffsetId();

  /**
   * Appends the zone offset, such as '+01:00', to the formatter.
   * @param pattern the pattern to use, not null
   * @param noOffsetText the text to use when the offset is zero, not null
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if the pattern is invalid
   */
  public DateTimeFormatterBuilder appendOffset(String pattern, String noOffsetText);

  /**
   * Appends the localized zone offset, such as 'GMT+01:00', to the formatter.
   * @param style the format style to use, not null
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if style is neither `full` nor `short`
   */
  public DateTimeFormatterBuilder appendLocalizedOffset(TextStyle style);

  /**
   * Appends the time-zone ID, such as 'Europe/Paris' or '+02:00', to the formatter.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendZoneId();

  /**
   * Appends the time-zone region ID, such as 'Europe/Paris', to the formatter, rejecting the zone ID if it is a `ZoneOffset`.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendZoneRegionId();

  /**
   * Appends the time-zone ID, such as 'Europe/Paris' or '+02:00', to the formatter, using the best available zone ID.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendZoneOrOffsetId();

  /**
   * Appends the time-zone name, such as 'British Summer Time', to the formatter.
   * @param textStyle the text style to use, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendZoneText(TextStyle textStyle);

  /**
   * Appends the time-zone name, such as 'British Summer Time', to the formatter.
   * @param textStyle the text style to use, not null
   * @param preferredZones the set of preferred zone ids, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendZoneText(TextStyle textStyle, Set<ZoneId> preferredZones);

  /**
   * Appends the generic time-zone name, such as 'Pacific Time', to the formatter.
   * @param textStyle the text style to use, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendGenericZoneText(TextStyle textStyle);

  /**
   * Appends the generic time-zone name, such as 'Pacific Time', to the formatter.
   * @param textStyle the text style to use, not null
   * @param preferredZones the set of preferred zone ids, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendGenericZoneText(TextStyle textStyle, Set<ZoneId> preferredZones);

  /**
   * Appends the chronology ID, such as 'ISO' or 'ThaiBuddhist', to the formatter.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendChronologyId();

  /**
   * Appends the chronology name to the formatter.
   * @param textStyle the text style to use, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendChronologyText(TextStyle textStyle);

  /**
   * Appends a localized date-time pattern to the formatter.
   * @param dateStyle the date style to use, null means no date required
   * @param timeStyle the time style to use, null means no time required
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if both the date and time styles are null
   */
  public DateTimeFormatterBuilder appendLocalized(FormatStyle dateStyle, FormatStyle timeStyle);

  /**
   * Appends a localized pattern to the formatter using the requested template.
   * @param requestedTemplate the requested template to use, not null
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if `requestedTemplate` is invalid
   */
  public DateTimeFormatterBuilder appendLocalized(String requestedTemplate);

  /**
   * Appends a character literal to the formatter.
   * @param literal the literal to append, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendLiteral(char literal);

  /**
   * Appends a string literal to the formatter.
   * @param literal the literal to append, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendLiteral(String literal);

  /**
   * Appends the day period text to the formatter.
   * @param style the text style to use, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendDayPeriodText(TextStyle style);

  /**
   * Appends all the elements of a formatter to the builder.
   * @param formatter the formatter to add, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder append(DateTimeFormatter formatter);

  /**
   * Appends a formatter to the builder which will optionally format/parse.
   * @param formatter the formatter to add, not null
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder appendOptional(DateTimeFormatter formatter);

  /**
   * Appends the elements defined by the specified pattern to the builder.
   * @param pattern the pattern to add, not null
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if the pattern is invalid
   */
  public DateTimeFormatterBuilder appendPattern(String pattern);

  /**
   * Causes the next added printer/parser to pad to a fixed width using a space.
   * @param padWidth the pad width, 1 or greater
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if pad width is too small
   */
  public DateTimeFormatterBuilder padNext(int padWidth);

  /**
   * Causes the next added printer/parser to pad to a fixed width.
   * @param padWidth the pad width, 1 or greater
   * @param padChar the pad character
   * @return this, for chaining, not null
   * @throws IllegalArgumentException if pad width is too small
   */
  public DateTimeFormatterBuilder padNext(int padWidth, char padChar);

  /**
   * Mark the start of an optional section.
   * @return this, for chaining, not null
   */
  public DateTimeFormatterBuilder optionalStart();

  /**
   * Ends an optional section.
   * @return this, for chaining, not null
   * @throws IllegalStateException if there was no previous call to `optionalStart`
   */
  public DateTimeFormatterBuilder optionalEnd();

  /**
   * Completes this builder by creating the `DateTimeFormatter` using the default locale.
   * @return the created formatter, not null
   */
  public DateTimeFormatter toFormatter();

  /**
   * Completes this builder by creating the `DateTimeFormatter` using the specified locale.
   * @param locale the locale to use for formatting, not null
   * @return the created formatter, not null
   */
  public DateTimeFormatter toFormatter(Locale locale);
}
