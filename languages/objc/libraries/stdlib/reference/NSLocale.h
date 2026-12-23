#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSLocale`. Include `<Foundation/Foundation.h>`.
@interface NSLocale : NSObject

  /// Returns an array of NSString representing all known country codes.
  + (NSArray *)ISOCountryCodes;

  /// Returns an array of NSString representing all known currency codes.
  + (NSArray *)ISOCurrencyCodes;

  /// Returns an array of NSString representing all known language codes.
  + (NSArray *)ISOLanguageCodes;

  /// Returns a version of the current locale which automatically updates when locale settngs are changed.
  + (id)autoupdatingCurrentLocale;

  /// Returns an array of NSStrings with all the available locale identifiers.
  + (NSArray *)availableLocaleIdentifiers;

  /// Returns the caoninical identifier for a language represented by the supplied string.
  + (NSString *)canonicalLanguageIdentifierFromString: (NSString *)string;

  /// Returns the canonical identifier for a locale represented by the supplied string.
  + (NSString *)canonicalLocaleIdentifierFromString: (NSString *)string;

  /// Returns the direction in which the language is written.
  + (NSLocaleLanguageDirection)characterDirectionForLanguage: (NSString *)isoLangCode;

  /// Returns a list of available ISO currency code strings.
  + (NSArray *)commonISOCurrencyCodes;

  /// Parses the supplied locale identifier and returns a dictionary containing its components. Components are NSLocaleLanguageCode, NSLocaleCountryCode, NSLocaleCalendar.
  + (NSDictionary *)componentsFromLocaleIdentifier: (NSString *)string;

  /// Returns the current locale information.
  + (instancetype)currentLocale;

  /// Returns the direction in which lines of text in the specified language are written.
  + (NSLocaleLanguageDirection)lineDirectionForLanguage: (NSString*)isoLangCode;

  /// Builds and returns a locale idntifier from the individual components supplied in dict. Components are NSLocaleLanguageCode, NSLocaleCountryCode, NSLocaleCalendar.
  + (NSString *)localeIdentifierFromComponents: (NSDictionary*)dict;

  /// Returns the standard locale identifier for the windows locale code.
  + (NSString *)localeIdentifierFromWindowsLocaleCode: (uint32_t)lcid;

  /// Returns a locale initialised with the given locale identifier.
  + (instancetype)localeWithLocaleIdentifier:(NSString *)string;

  /// Returns an array of preferred languages. Sorted from most preferred to leave preferred.
  + (NSArray *)preferredLanguages;

  /// Returns the the system locale.
  + (instancetype)systemLocale;

  /// Returns the windows locale code corresponding to the staqndard locale identifier.
  + (uint32_t)windowsLocaleCodeFromLocaleIdentifier: (NSString *)localeIdentifier;

  /// Returns the localised representation of the supplied value converted on the basis that it represents information whose type is specified by the key.
  - (NSString *)displayNameForKey: (NSString *)key value: (id)value;

  /// Initialises the receiver to be the locale specified by the identifier. This may result in replacement of the receiver by an existing locale.
  - (instancetype)initWithLocaleIdentifier: (NSString *)string;

  /// Returns the canonical identifier for the receiver (which may differ from the identifgier used to create the receiver since different identifiers may map to the same locale).
  - (NSString *)localeIdentifier;

  /// Returns the named object from the receiver locale.
  - (id)objectForKey: (id)key;

@end
