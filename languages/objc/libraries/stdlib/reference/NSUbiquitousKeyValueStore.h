#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUbiquitousKeyValueStore`. Include `<Foundation/Foundation.h>`.
@interface NSUbiquitousKeyValueStore : NSObject

  /// Getting the Shared Instance
  + (NSUbiquitousKeyValueStore *)defaultStore;

  /// Returns the array associated with the specified key.
  - (NSArray *)arrayForKey: (NSString *)key;

  /// Returns the Boolean value associated with the specified key.
  - (BOOL)boolForKey: (NSString *)key;

  /// Returns the data object associated with the specified key.
  - (NSData*)dataForKey: (NSString *)key;

  /// Returns the dictionary object associated with the specified key.
  - (NSDictionary *)dictionaryForKey: (NSString *)key;

  /// A dictionary containing all of the key-value pairs in the key-value store.
  - (NSDictionary *)dictionaryRepresentation;

  /// Returns the double value associated with the specified key.
  - (double)doubleForKey: (NSString *)key;

  /// Returns the long long value associated with the specified key.
  - (long long)longLongForKey: (NSString *)key;

  /// Returns the object associated with the specified key.
  - (id)objectForKey: (NSString *)key;

  /// Removes the value associated with the specified key from the key-value store.
  - (void)removeObjectForKey: (NSString *)key;

  /// Sets an array object for the specified key in the key-value store.
  - (void)setArray: (NSArray *)array forKey: (NSString *)key;

  /// Sets a Boolean value for the specified key in the key-value store.
  - (void)setBool: (BOOL)flag forKey: (NSString *)key;

  /// Sets a data object for the specified key in the key-value store.
  - (void)setData: (NSData *)data forKey: (NSString *)key;

  /// Sets a dictionary object for the specified key in the key-value store.
  - (void)setDictionary: (NSDictionary *)dict forKey: (NSString *)key;

  /// Sets a double value for the specified key in the key-value store.
  - (void)setDouble: (double)val forKey: (NSString *)key;

  /// Sets a long long value for the specified key in the key-value store.
  - (void)setLongLong: (long long)val forKey: (NSString *)key;

  /// Sets an object for the specified key in the key-value store.
  - (void)setObject: (id) obj forKey: (NSString *)key;

  /// Sets a string object for the specified key in the key-value store.
  - (void)setString: (NSString *)string forKey: (NSString *)key;

  /// Returns the string associated with the specified key.
  - (NSString *)stringForKey: (NSString *)key;

  /// Explicitly synchronizes in-memory keys and values with those stored on disk.
  - (void)synchronize;

@end
