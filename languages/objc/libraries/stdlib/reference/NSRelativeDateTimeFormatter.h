#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSRelativeDateTimeFormatter`. Include `<Foundation/Foundation.h>`.
@interface NSRelativeDateTimeFormatter : NSFormatter

  /// Returns the calendar used to calculate differences between dates. Defaults to [NSCalendar+autoupdatingCurrentCalendar].
  - (NSCalendar *)calendar;

  /// Returns the relative expression style. Defaults to NSRelativeDateTimeFormatterStyleNumeric.
  - (NSRelativeDateTimeFormatterStyle)dateTimeStyle;

  /// Returns the context used for locale-dependent capitalization. Defaults to NSFormattingContextUnknown.
  - (NSFormattingContext)formattingContext;

  /// Returns the locale used for relative phrases and number formatting. Defaults to [NSLocale+autoupdatingCurrentLocale].
  - (NSLocale *)locale;

  /// Returns a localized phrase describing date relative to referenceDate. Earlier dates produce past expressions and later dates produce future expressions. Uses the receiver's calendar to select a single unit from years, months, weeks, days, hours, minutes, and seconds. GNUstep rounds the difference to whole seconds before decomposing it into calendar components and selects the largest nonzero component. Numeric quantities are rounded using the remaining calendar difference, retaining the selected unit: for example, 59 minutes and 50 seconds can become "in 60 minutes". In named style, selected day, week, month, and year quantities instead use calendar boundaries. A zero difference is formatted as zero seconds, which may be expressed as "now" in named style. Raises NSInvalidArgumentException if either argument is nil. Returns nil for nonfinite dates, if the calendar cannot calculate the difference, or if formatting fails or ICU support is unavailable.
  - (NSString *)localizedStringForDate: (NSDate *)date relativeToDate: (NSDate *)referenceDate;

  /// Returns a localized phrase for a relative quantity in components. Examines year, month, weekOfMonth, day, hour, minute, and second, in that order, and formats the first nonzero, defined value. Negative values describe the past and positive values describe the future. Values are used directly, without normalization, rounding, or combining components. For example, 60 minutes remains 60 minutes, and a day value of 1 takes precedence over an hour value of -24. The receiver's calendar is not used to convert these quantities into dates. If all supported values are zero or undefined, the largest explicitly set zero component is formatted with its unit. If no supported component is defined, returns an empty string. Unsupported components, including weekOfYear and nanosecond, are ignored. Raises NSInvalidArgumentException if components is nil. Returns nil if a selected value cannot be formatted or ICU support is unavailable.
  - (NSString *)localizedStringFromDateComponents: (NSDateComponents *)components;

  /// Returns a localized phrase for timeInterval seconds relative to the current date. Negative intervals describe the past; positive intervals describe the future. Zero describes the present. Captures the current date once and delegates to -localizedStringForDate:relativeToDate:, using that date as the reference and the date offset by timeInterval as the target. Calendar arithmetic, unit selection, and rounding follow that method. Returns nil for a nonfinite interval or if date formatting fails or is unavailable.
  - (NSString *)localizedStringFromTimeInterval: (NSTimeInterval)timeInterval;

  /// Sets the calendar used for date arithmetic, including its time zone and week settings. The receiver keeps an independent copy of these settings; subsequent changes to the supplied calendar do not affect the receiver. Passing nil restores the autoupdating current calendar.
  - (void)setCalendar: (NSCalendar *)calendar;

  /// Sets whether relative expressions use numeric quantities or, where available, names such as "yesterday". See NSRelativeDateTimeFormatterStyle.
  - (void)setDateTimeStyle: (NSRelativeDateTimeFormatterStyle)style;

  /// Sets the context in which the phrase will be displayed. Standalone, list item, beginning-of-sentence, and middle-of-sentence contexts request the corresponding capitalization rules from the locale. Unknown and dynamic contexts apply no special capitalization in GNUstep.
  - (void)setFormattingContext: (NSFormattingContext)context;

  /// Sets the locale used for the output language and formatting conventions. The supplied locale is copied. Passing nil restores the autoupdating current locale. This does not change the receiver's calendar.
  - (void)setLocale: (NSLocale *)locale;

  /// Sets the representation of quantities and unit names in numeric expressions. See NSRelativeDateTimeFormatterUnitsStyle. Named expressions need not contain a quantity or unit name and may be unaffected by this setting.
  - (void)setUnitsStyle: (NSRelativeDateTimeFormatterUnitsStyle)style;

  /// Returns a localized phrase for an NSDate object relative to the current date, using -localizedStringForDate:relativeToDate: and the receiver's settings. Returns nil if object is nil or is not an NSDate, or if date formatting fails or is unavailable.
  - (NSString *)stringForObjectValue: (id)object;

  /// Returns the style used for quantities and unit names. Defaults to NSRelativeDateTimeFormatterUnitsStyleFull.
  - (NSRelativeDateTimeFormatterUnitsStyle)unitsStyle;

@end
