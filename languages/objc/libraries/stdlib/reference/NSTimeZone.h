#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSTimeZone`. Include `<Foundation/Foundation.h>`.
@interface NSTimeZone : NSObject

  /// Returns a dictionary containing time zone abbreviations and their corresponding time zone names. More than one time zone may be associated with a single abbreviation. In this case, the dictionary contains only one (usually the most common) time zone name for the abbreviation.
  + (NSDictionary*)abbreviationDictionary;

  /// Returns an dictionary that maps abbreviations to the array containing all the time zone names that use the abbreviation.
  + (NSDictionary*)abbreviationMap;

  /// The next two methods are a problem ... they are present in both OpenStep and MacOS-X, but return different types! We resort to the MaxOS-X version.
  + (NSTimeZone*)defaultTimeZone;

  /// Returns an array of all known time zone names.
  + (NSArray*)knownTimeZoneNames;

  /// Return a proxy to the default time zone for this process.
  + (NSTimeZone*)localTimeZone;

  /// Destroy the system time zone so that it will be recreated next time it is used.
  + (void)resetSystemTimeZone;

  /// Set the default time zone to be used for this process.
  + (void)setDefaultTimeZone: (NSTimeZone*)aTimeZone;

  /// Returns the current system time zone for the process.
  + (NSTimeZone*)systemTimeZone;

  /// Returns an array of all the known regions. There are 24 elements, of course, one for each time zone. Each element contains an array of NSStrings which are the region names.
  + (NSArray*)timeZoneArray;

  /// Return a timezone for the specified offset from GMT. The timezone returned does not use daylight savings time. The actual timezone returned has an offset rounded to the nearest minute. Time zones with an offset of more than +/- 18 hours are disallowed, and nil is returned.
  + (NSTimeZone*)timeZoneForSecondsFromGMT: (NSInteger)seconds;

  /// Returns a timezone for the specified abbreviation. The same abbreviations are used in different regions so this isn't particularly useful. Calls NSTimeZone-abbreviation dictionary an so uses a lot of memory.
  + (NSTimeZone*)timeZoneWithAbbreviation: (NSString*)abbreviation;

  /// Returns a timezone for the specified name.
  + (NSTimeZone*)timeZoneWithName: (NSString*)aTimeZoneName;

  /// Returns a timezone for aTimeZoneName, created from the supplied time zone data. Data must be in TZ format as per the Olson database.
  + (NSTimeZone*)timeZoneWithName: (NSString*)name data: (NSData*)data;

  /// Returns the abbreviation for this timezone now. Invokes -abbreviationForDate:
  - (NSString*)abbreviation;

  /// Returns the abbreviation for this timezone at aDate. This may differ depending on whether daylight savings time is in effect or not.
  - (NSString*)abbreviationForDate: (NSDate*)aDate;

  /// Returns the data with which the receiver was initialised.
  - (NSData*)data;

  /// Initialise a timezone with the supplied name. May return a cached timezone object rather than the newly created one.
  - (id)initWithName: (NSString*)name;

  /// Initialises a time zone object using the supplied data object. This method is intended for internal use by the NSTimeZone class cluster. Don't use it ... use -initWithName: instead.
  - (id)initWithName: (NSString*)name data: (NSData*)data;

  /// Returns a boolean indicating whether daylight savings time is in effect now. Invokes -isDaylightSavingTimeForDate:
  - (BOOL)isDaylightSavingTime;

  /// Returns a boolean indicating whether daylight savings time is in effect for this time zone at aDate.
  - (BOOL)isDaylightSavingTimeForDate: (NSDate*)aDate;

  /// Returns YES if the time zones have the same name.
  - (BOOL)isEqualToTimeZone: (NSTimeZone*)aTimeZone;

  /// Returns the name of the timezone
  - (NSString*)name;

  /// Returns the number of seconds by which the receiver differs from Greenwich Mean Time at the current date and time. Invokes -secondsFromGMTForDate:
  - (NSInteger)secondsFromGMT;

  /// Returns the number of seconds by which the receiver differs from Greenwich Mean Time at the date aDate. If the time zone uses daylight savings time, the returned value will vary at different times of year.
  - (NSInteger)secondsFromGMTForDate: (NSDate*)aDate;

  /// DEPRECATED: see NSTimeZoneDetail
  - (NSArray*)timeZoneDetailArray;

  /// DEPRECATED: see NSTimeZoneDetail
  - (NSTimeZoneDetail*)timeZoneDetailForDate: (NSDate*)date;

  /// Returns the name of this timezone.
  - (NSString*)timeZoneName;

@end
