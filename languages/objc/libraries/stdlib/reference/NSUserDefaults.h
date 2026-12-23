#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUserDefaults`. Include `<Foundation/Foundation.h>`.
@interface NSUserDefaults : NSObject

  /// Resets the shared user defaults object to reflect the current user ID. Needed by setuid processes which change the user they are running as. In GNUstep you should call GSSetUserName() when changing your effective user ID, and that function will call this function for you.
  + (void)resetStandardUserDefaults;

  /// Sets the array of user languages preferences. Places the specified array in the NSLanguages user default.
  + (void)setUserLanguages: (NSArray*)languages;

  /// Returns the shared defaults object. If it doesn't exist yet, it's created. The defaults are initialized for the current user. The search list is guaranteed to be standard only the first time this method is invoked. The shared instance is provided as a convenience; other instances may also be created.
  + (NSUserDefaults*)standardUserDefaults;

  /// Returns the array of user languages preferences. Uses the NSLanguages user default if available, otherwise tries to infer setup from operating system information etc (in particular, uses the LANGUAGES environment variable).
  + (NSArray*)userLanguages;

  /// Adds the domain names aName to the search list of the receiver. The domain is added after the application domain. Suites may be removed using the -removeSuiteNamed: method. Causes a NSUserDefaultsDidChangeNotification to be posted at the next -synchronize.
  - (void)addSuiteNamed: (NSString*)aName;

  /// Looks up a value for a specified default using -objectForKey: and checks that it is an NSArray object. Returns nil if it is not.
  - (NSArray*)arrayForKey: (NSString*)defaultName;

  /// Looks up a value for a specified default using -objectForKey: and returns its boolean representation. Returns NO if it is not a boolean. The text 'yes' or 'true' or any non zero numeric value is considered to be a boolean YES. Other string values are NO. NB. This differs slightly from the documented behavior for MacOS-X (August 2002) in that the GNUstep version accepts the string 'TRUE' as equivalent to 'YES'.
  - (BOOL)boolForKey: (NSString*)defaultName;

  /// Looks up a value for a specified default using -objectForKey: and checks that it is an NSData object. Returns nil if it is not.
  - (NSData*)dataForKey: (NSString*)defaultName;

  /// Looks up a value for a specified default using -objectForKey: and checks that it is an NSDictionary object. Returns nil if it is not.
  - (NSDictionary*)dictionaryForKey: (NSString*)defaultName;

  /// Returns a dictionary representing the current state of the defaults system ... this is a merged version of all the domains in the search list.
  - (NSDictionary*)dictionaryRepresentation;

  /// Looks up a value for a specified default using -objectForKey: and checks that it is a double. Returns 0.0 if it is not.
  - (double)doubleForKey: (NSString*)defaultName;

  /// Looks up a value for a specified default using -objectForKey: and checks that it is a float. Returns 0.0 if it is not.
  - (float)floatForKey: (NSString*)defaultName;

  /// Initializes defaults for current user calling initWithUser:
  - (id)init;

  /// Initializes defaults for the specified user. Returns an object with an empty search list.
  - (id)initWithUser: (NSString*)userName;

  /// Looks up a value for a specified default using -objectForKey: and returns its integer value or 0 if it is not representable as an integer.
  - (NSInteger)integerForKey: (NSString*)defaultName;

  /// Looks up a value for a specified default using. The lookup is performed by accessing the domains in the order given in the search list. Returns nil if defaultName cannot be found.
  - (id)objectForKey: (NSString*)defaultName;

  /// Returns the persistent domain specified by domainName.
  - (NSDictionary*)persistentDomainForName: (NSString*)domainName;

  /// Returns an array listing the name of all the persistent domains.
  - (NSArray*)persistentDomainNames;

  /// Merges the contents of the dictionary newVals into the registration domain. Registration defaults may be added to or replaced using this method, but may never be removed. Thus, setting registration defaults at any point in your program guarantees that the defaults will be available thereafter. Causes a NSUserDefaultsDidChangeNotification to be posted at the next -synchronize.
  - (void)registerDefaults: (NSDictionary*)newVals;

  /// Removes the default with the specified name from the application domain.
  - (void)removeObjectForKey: (NSString*)defaultName;

  /// Removes the persistent domain specified by domainName from the user defaults. Causes a NSUserDefaultsDidChangeNotification to be posted at the end of the next -synchronize.
  - (void)removePersistentDomainForName: (NSString*)domainName;

  /// Removes the named domain from the search list of the receiver. Suites may be added using the -addSuiteNamed: method. Causes a NSUserDefaultsDidChangeNotification to be posted at the next -synchronize.
  - (void)removeSuiteNamed: (NSString*)aName;

  /// Removes the volatile domain specified by domainName from the user defaults. Causes a NSUserDefaultsDidChangeNotification to be posted at the next -synchronize.
  - (void)removeVolatileDomainForName: (NSString*)domainName;

  /// Returns an array listing the domains searched in order to look up a value in the defaults system. The order of the names in the array is the order in which the domains are searched.
  - (NSArray*)searchList;

  /// Sets a boolean value for defaultName in the application domain. Calls -setObject:forKey: to make the change by storing a string containing either the word YES or NO.
  - (void)setBool: (BOOL)value forKey: (NSString*)defaultName;

  /// Sets a double value for defaultName in the application domain. Calls -setObject:forKey: to make the change by storing a double [NSNumber] instance.
  - (void)setDouble: (double)value forKey: (NSString*)defaultName;

  /// Sets a float value for defaultName in the application domain. Calls -setObject:forKey: to make the change by storing a float [NSNumber] instance.
  - (void)setFloat: (float)value forKey: (NSString*)defaultName;

  /// Sets an integer value for defaultName in the application domain. Calls -setObject:forKey: to make the change by storing an intege [NSNumber] instance.
  - (void)setInteger: (NSInteger)value forKey: (NSString*)defaultName;

  /// Sets a copy of an object value for defaultName in the application domain. The defaultName must be a non-empty string. The value to be copied into the domain must be an instance of one of the [NSString-propertyList] classes. Causes a NSUserDefaultsDidChangeNotification to be posted at the next -synchronize. If value is nil, this is equivalent to the -removeObjectForKey: method.
  - (void)setObject: (id)value forKey: (NSString*)defaultName;

  /// Replaces the persistent-domain specified by domainName with domain ... a dictionary containing keys and defaults values. Raises an NSInvalidArgumentException if domainName already exists as a volatile-domain. Causes a NSUserDefaultsDidChangeNotification to be posted at the end of the next -synchronize.
  - (void)setPersistentDomain: (NSDictionary*)domain forName: (NSString*)domainName;

  /// Sets the list of the domains searched in order to look up a value in the defaults system. The order of the names in the array is the order in which the domains are searched. On lookup, the first match is used. Causes a NSUserDefaultsDidChangeNotification to be posted at the next -synchronize.
  - (void)setSearchList: (NSArray*)newList;

  /// Sets the volatile-domain specified by domainName to domain ... a dictionary containing keys and defaults values, replacing any existing volatile domain of thre same name. Raises an NSInvalidArgumentException if domainName already exists as a persistent-domain. Causes a NSUserDefaultsDidChangeNotification to be posted at the next -synchronize.
  - (void)setVolatileDomain: (NSDictionary*)domain forName: (NSString*)domainName;

  /// Calls -arrayForKey: to get an array value for defaultName and checks that the array contents are string objects ... if not, returns nil.
  - (NSArray*)stringArrayForKey: (NSString*)defaultName;

  /// Looks up a value for a specified default using -objectForKey: and checks that it is an NSString. Returns nil if it is not.
  - (NSString*)stringForKey: (NSString*)defaultName;

  /// Ensures that the in-memory and on-disk representations of the defaults are in sync. You may call this yourself, but probably don't need to since it is invoked at intervals whenever a runloop is running. If any persistent domain is changed by reading new values from disk, or if any local change altered the available values since the last -synchronize, an NSUserDefaultsDidChangeNotification is posted.
  - (BOOL)synchronize;

  /// Returns the volatile domain specified by domainName.
  - (NSDictionary*)volatileDomainForName: (NSString*)domainName;

  /// Returns an array listing the name of all the volatile domains.
  - (NSArray*)volatileDomainNames;

  /// Writes dictionary to a file or removes empty defaults dictionary if supplied dictionary is nil. GNUstep provides this method so that the process of writing a persistent domain may be overridden. NB. this is not used on windows when defaults are saved to the windows registry.
  - (BOOL)writeDictionary: (NSDictionary*)dict toFile: (NSString*)file;

@end
