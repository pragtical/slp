import java.time.format.DateTimeFormatter;

/**
 * Formatter for printing and parsing date-time objects.
 */
public class DateTimeFormatter {

  /**
   * Creates a formatter using the specified pattern.
   * @param pattern the pattern to use, not null
   * @return the formatter based on the pattern, not null
   * @throws IllegalArgumentException if the pattern is invalid
   */
  public static DateTimeFormatter ofPattern(String pattern);

  /**
   * Creates a formatter using the specified pattern and locale.
   * @param pattern the pattern to use, not null
   * @param locale the locale to use, not null
   * @return the formatter based on the pattern, not null
   * @throws IllegalArgumentException if the pattern is invalid
   */
  public static DateTimeFormatter ofPattern(String pattern, Locale locale);

  /**
   * Returns a locale specific date format for the ISO chronology.
   * @param dateStyle the formatter style to obtain, not null
   * @return the date formatter, not null
   */
  public static DateTimeFormatter ofLocalizedDate(FormatStyle dateStyle);

  /**
   * Returns a locale specific time format for the ISO chronology.
   * @param timeStyle the formatter style to obtain, not null
   * @return the time formatter, not null
   */
  public static DateTimeFormatter ofLocalizedTime(FormatStyle timeStyle);

  /**
   * Returns a locale specific date-time formatter for the ISO chronology.
   * @param dateTimeStyle the formatter style to obtain, not null
   * @return the date-time formatter, not null
   */
  public static DateTimeFormatter ofLocalizedDateTime(FormatStyle dateTimeStyle);

  /**
   * Returns a locale specific date and time format for the ISO chronology.
   * @param dateStyle the date formatter style to obtain, not null
   * @param timeStyle the time formatter style to obtain, not null
   * @return the date, time or date-time formatter, not null
   */
  public static DateTimeFormatter ofLocalizedDateTime(FormatStyle dateStyle, FormatStyle timeStyle);

  /**
   * Creates a locale specific formatter derived from the requested template for the ISO chronology.
   * @param requestedTemplate the requested template, not null
   * @return the formatter based on the `requestedTemplate` pattern, not null
   * @throws IllegalArgumentException if `requestedTemplate` is invalid
   */
  public static DateTimeFormatter ofLocalizedPattern(String requestedTemplate);

  /**
   * The ISO date formatter that formats or parses a date without an offset, such as '2011-12-03'.
   */
  public static final DateTimeFormatter ISO_LOCAL_DATE;

  /**
   * The ISO date formatter that formats or parses a date with an offset, such as '2011-12-03+01:00'.
   */
  public static final DateTimeFormatter ISO_OFFSET_DATE;

  /**
   * The ISO date formatter that formats or parses a date with the offset if available, such as '2011-12-03' or '2011-12-03+01:00'.
   */
  public static final DateTimeFormatter ISO_DATE;

  /**
   * The ISO time formatter that formats or parses a time without an offset, such as '10:15' or '10:15:30'.
   */
  public static final DateTimeFormatter ISO_LOCAL_TIME;

  /**
   * The ISO time formatter that formats or parses a time with an offset, such as '10:15+01:00' or '10:15:30+01:00'.
   */
  public static final DateTimeFormatter ISO_OFFSET_TIME;

  /**
   * The ISO time formatter that formats or parses a time, with the offset if available, such as '10:15', '10:15:30' or '10:15:30+01:00'.
   */
  public static final DateTimeFormatter ISO_TIME;

  /**
   * The ISO date-time formatter that formats or parses a date-time without an offset, such as '2011-12-03T10:15:30'.
   */
  public static final DateTimeFormatter ISO_LOCAL_DATE_TIME;

  /**
   * The ISO date-time formatter that formats or parses a date-time with an offset, such as '2011-12-03T10:15:30+01:00'.
   */
  public static final DateTimeFormatter ISO_OFFSET_DATE_TIME;

  /**
   * The ISO-like date-time formatter that formats or parses a date-time with offset and zone, such as '2011-12-03T10:15:30+01:00[Europe/Paris]'.
   */
  public static final DateTimeFormatter ISO_ZONED_DATE_TIME;

  /**
   * The ISO-like date-time formatter that formats or parses a date-time with the offset and zone if available, such as '2011-12-03T10:15:30', '2011-12-03T10:15:30+01:00' or '2011-12-03T10:15:30+01:00[Europe/Paris]'.
   */
  public static final DateTimeFormatter ISO_DATE_TIME;

  /**
   * The ISO date formatter that formats or parses the ordinal date without an offset, such as '2012-337'.
   */
  public static final DateTimeFormatter ISO_ORDINAL_DATE;

  /**
   * The ISO date formatter that formats or parses the week-based date without an offset, such as '2012-W48-6'.
   */
  public static final DateTimeFormatter ISO_WEEK_DATE;

  /**
   * The ISO instant formatter that formats or parses an instant in UTC, such as '2011-12-03T10:15:30Z'.
   */
  public static final DateTimeFormatter ISO_INSTANT;

  /**
   * The ISO date formatter that formats or parses a date without an offset, such as '20111203'.
   */
  public static final DateTimeFormatter BASIC_ISO_DATE;

  /**
   * The RFC-1123 date-time formatter, such as 'Tue, 3 Jun 2008 11:05:30 GMT'.
   */
  public static final DateTimeFormatter RFC_1123_DATE_TIME;

  /**
   * A query that provides access to the excess days that were parsed.
   * @return a query that provides access to the excess days that were parsed
   */
  public static TemporalQuery<Period> parsedExcessDays();

  /**
   * A query that provides access to whether a leap-second was parsed.
   * @return a query that provides access to whether a leap-second was parsed
   */
  public static TemporalQuery<Boolean> parsedLeapSecond();

  /**
   * Gets the locale to be used during formatting.
   * @return the locale of this formatter, not null
   */
  public Locale getLocale();

  /**
   * Returns a copy of this formatter with a new locale.
   * @param locale the new locale, not null
   * @return a formatter based on this formatter with the requested locale, not null
   */
  public DateTimeFormatter withLocale(Locale locale);

  /**
   * Returns a copy of this formatter with localized values of the locale, calendar, region, decimal style and/or timezone, that supersede values in this formatter.
   * @param locale the locale, not null
   * @return a formatter based on this formatter with localized values of the calendar, decimal style and/or timezone, that supersede values in this formatter.
   */
  public DateTimeFormatter localizedBy(Locale locale);

  /**
   * Gets the DecimalStyle to be used during formatting.
   * @return the DecimalStyle of this formatter, not null
   */
  public DecimalStyle getDecimalStyle();

  /**
   * Returns a copy of this formatter with a new DecimalStyle.
   * @param decimalStyle the new DecimalStyle, not null
   * @return a formatter based on this formatter with the requested DecimalStyle, not null
   */
  public DateTimeFormatter withDecimalStyle(DecimalStyle decimalStyle);

  /**
   * Gets the overriding chronology to be used during formatting.
   * @return the override chronology of this formatter, null if no override
   */
  public Chronology getChronology();

  /**
   * Returns a copy of this formatter with a new override chronology.
   * @param chrono the new chronology, null if no override
   * @return a formatter based on this formatter with the requested override chronology, not null
   */
  public DateTimeFormatter withChronology(Chronology chrono);

  /**
   * Gets the overriding zone to be used during formatting.
   * @return the override zone of this formatter, null if no override
   */
  public ZoneId getZone();

  /**
   * Returns a copy of this formatter with a new override zone.
   * @param zone the new override zone, null if no override
   * @return a formatter based on this formatter with the requested override zone, not null
   */
  public DateTimeFormatter withZone(ZoneId zone);

  /**
   * Gets the resolver style to use during parsing.
   * @return the resolver style of this formatter, not null
   */
  public ResolverStyle getResolverStyle();

  /**
   * Returns a copy of this formatter with a new resolver style.
   * @param resolverStyle the new resolver style, not null
   * @return a formatter based on this formatter with the requested resolver style, not null
   */
  public DateTimeFormatter withResolverStyle(ResolverStyle resolverStyle);

  /**
   * Gets the resolver fields to use during parsing.
   * @return the immutable set of resolver fields of this formatter, null if no fields
   */
  public Set<TemporalField> getResolverFields();

  /**
   * Returns a copy of this formatter with a new set of resolver fields.
   * @param resolverFields the new set of resolver fields, null if no fields
   * @return a formatter based on this formatter with the requested resolver style, not null
   */
  public DateTimeFormatter withResolverFields(TemporalField... resolverFields);

  /**
   * Returns a copy of this formatter with a new set of resolver fields.
   * @param resolverFields the new set of resolver fields, null if no fields
   * @return a formatter based on this formatter with the requested resolver style, not null
   */
  public DateTimeFormatter withResolverFields(Set<TemporalField> resolverFields);

  /**
   * Formats a date-time object using this formatter.
   * @param temporal the temporal object to format, not null
   * @return the formatted string, not null
   * @throws DateTimeException if an error occurs during formatting
   */
  public String format(TemporalAccessor temporal);

  /**
   * Formats a date-time object to an `Appendable` using this formatter.
   * @param temporal the temporal object to format, not null
   * @param appendable the appendable to format to, not null
   * @throws DateTimeException if an error occurs during formatting
   */
  public void formatTo(TemporalAccessor temporal, Appendable appendable);

  /**
   * Fully parses the text producing a temporal object.
   * @param text the text to parse, not null
   * @return the parsed temporal object, not null
   * @throws DateTimeParseException if unable to parse the requested result
   */
  public TemporalAccessor parse(CharSequence text);

  /**
   * Parses the text using this formatter, providing control over the text position.
   * @param text the text to parse, not null
   * @param position the position to parse from, updated with length parsed and the index of any error, not null
   * @return the parsed temporal object, not null
   * @throws DateTimeParseException if unable to parse the requested result
   * @throws IndexOutOfBoundsException if the position is invalid
   */
  public TemporalAccessor parse(CharSequence text, ParsePosition position);

  /**
   * Fully parses the text producing an object of the specified type.
   * @param text the text to parse, not null
   * @param query the query defining the type to parse to, not null
   * @return the parsed date-time, not null
   * @throws DateTimeParseException if unable to parse the requested result
   */
  public T parse(CharSequence text, TemporalQuery<T> query);

  /**
   * Fully parses the text producing an object of one of the specified types.
   * @param text the text to parse, not null
   * @param queries the queries defining the types to attempt to parse to, must implement `TemporalAccessor`, not null
   * @return the parsed date-time, not null
   * @throws IllegalArgumentException if less than 2 types are specified
   * @throws DateTimeParseException if unable to parse the requested result
   */
  public TemporalAccessor parseBest(CharSequence text, TemporalQuery<?>... queries);

  /**
   * Parses the text using this formatter, without resolving the result, intended for advanced use cases.
   * @param text the text to parse, not null
   * @param position the position to parse from, updated with length parsed and the index of any error, not null
   * @return the parsed text, null if the parse results in an error
   * @throws DateTimeException if some problem occurs during parsing
   * @throws IndexOutOfBoundsException if the position is invalid
   */
  public TemporalAccessor parseUnresolved(CharSequence text, ParsePosition position);

  /**
   * Returns this formatter as a `java.text.Format` instance.
   * @return this formatter as a classic format instance, not null
   */
  public Format toFormat();

  /**
   * Returns this formatter as a `java.text.Format` instance that will parse using the specified query.
   * @param parseQuery the query defining the type to parse to, not null
   * @return this formatter as a classic format instance, not null
   */
  public Format toFormat(TemporalQuery<?> parseQuery);

  /**
   * Returns a description of the underlying formatters.
   * @return a description of this formatter, not null
   */
  public String toString();
}
