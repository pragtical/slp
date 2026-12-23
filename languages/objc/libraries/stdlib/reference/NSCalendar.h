#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSCalendar`. Include `<Foundation/Foundation.h>`.
@interface NSCalendar : NSObject

  /// A calendar that tracks changes to the user's calendar.
  + (NSCalendar*)autoupdatingCurrentCalendar;

  /// Create a calendar with the given string as identifier.
  + (instancetype)calendarWithIdentifier: (NSString*)string;

  /// Returns the current calendar.
  + (NSCalendar*)currentCalendar;

  /// Returns the calendar identifier for the receiver.
  - (NSString *)calendarIdentifier;

  /// Returns the integer value of the specified unit from the given date.
  - (NSInteger)component: (NSCalendarUnit)unit fromDate: (NSDate *)date;

  /// Returns the calendar units specified by unitFlags for the given date object.
  - (NSDateComponents *)components: (NSUInteger)unitFlags fromDate: (NSDate *)date;

  /// Compute the different between the specified components in the two dates. Values are summed up as long as now higher-granularity unit is specified. That means if you want to extract the year and the day from two dates which are 13 months + 1 day apart, you will get 1 as the result for the year but the rest of the difference in days. (29 <= x <= 32, depending on the month). Please note that the NSWrapCalendarComponents option that should affect the calculations is not presently supported.
  - (NSDateComponents *)components: (NSUInteger)unitFlags fromDate: (NSDate *)startingDate toDate: (NSDate *)resultDate options: (NSUInteger)opts;

  /// Returns a date object created by adding the NSDateComponents in comps to to object date with the options specified by opts.
  - (NSDate *)dateByAddingComponents: (NSDateComponents *)comps toDate: (NSDate *)date options: (NSUInteger)opts;

  /// Creates an NSDate from NSDateComponents in comps.
  - (NSDate *)dateFromComponents: (NSDateComponents *)comps;

  /// Returns the integer value of the first weekday (0-6).
  - (NSUInteger)firstWeekday;

  /// Returns by reference the era, year, month, and day from the given date.
  - (void)getEra: (NSInteger *)eraValuePointer year: (NSInteger *)yearValuePointer month: (NSInteger *)monthValuePointer day: (NSInteger *)dayValuePointer fromDate: (NSDate *)date;

  /// Returns by reference the era, year, week of year, and weekday from the given date.
  - (void)getEra: (NSInteger *)eraValuePointer yearForWeekOfYear: (NSInteger *)yearValuePointer weekOfYear: (NSInteger *)weekValuePointer weekday: (NSInteger *)weekdayValuePointer fromDate: (NSDate *)date;

  /// Returns by reference the hour, minute, second, and nanosecond from the given date.
  - (void)getHour: (NSInteger *)hourValuePointer minute: (NSInteger *)minuteValuePointer second: (NSInteger *)secondValuePointer nanosecond: (NSInteger *)nanosecondValuePointer fromDate: (NSDate *)date;

  /// Instantiate a calendar with the given string as identifier.
  - (id)initWithCalendarIdentifier: (NSString*)string;

  /// Returns the locale of the receiver.
  - (NSLocale *)locale;

  /// Returns the maximum range of unit.
  - (NSRange)maximumRangeOfUnit: (NSCalendarUnit)unit;

  /// Returns the minimum number of days in the first week of the receiver.
  - (NSUInteger)minimumDaysInFirstWeek;

  /// Returns the minimum range of unit.
  - (NSRange)minimumRangeofUnit: (NSCalendarUnit)unit;

  /// Returns the ordinality of unit smaller within the unit larger with the given date.
  - (NSUInteger)ordinalityOfUnit: (NSCalendarUnit)smaller inUnit: (NSCalendarUnit)larger forDate: (NSDate *)date;

  /// Returns the range of unit smaller in larger in date.
  - (NSRange)rangeOfUnit: (NSCalendarUnit)smaller inUnit: (NSCalendarUnit)larger forDate: (NSDate *)date;

  /// Returns by referene the started time and duration of a given unit containing the given date.
  - (BOOL)rangeOfUnit: (NSCalendarUnit)unit startDate: (NSDate **) datep interval: (NSTimeInterval *)tip forDate: (NSDate *)date;

  /// Set the integer first weekday of the week (0-6).
  - (void)setFirstWeekday: (NSUInteger)weekday;

  /// Sets the locale of the receiver.
  - (void)setLocale: (NSLocale *)locale;

  /// Sets the minimum number of days in the first week of the receiver.
  - (void)setMinimumDaysInFirstWeek: (NSUInteger)mdw;

  /// Sets tz as the current NSTimeZone of the receiver.
  - (void)setTimeZone: (NSTimeZone *)tz;

  /// Returns the NSTimeZone associated with the receiver.
  - (NSTimeZone *)timeZone;

@end
