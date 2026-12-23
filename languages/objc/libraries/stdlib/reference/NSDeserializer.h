#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSDeserializer`. Include `<Foundation/Foundation.h>`.
@interface NSDeserializer : NSObject

  /// Recover a property list (NSArray or NSDictionary plus limited contents) from a byte array. Deprecated in favor of [NSPropertyListSerialization +propertyListFromData:mutabilityOption:format:errorDescription:].
  + (id)deserializePropertyListFromData: (NSData*)data atCursor: (unsigned int*)cursor mutableContainers: (BOOL)flag;

  /// Recover a property list (NSArray or NSDictionary plus limited contents) from a byte array. Deprecated in favor of [NSPropertyListSerialization +propertyListFromData:mutabilityOption:format:errorDescription:].
  + (id)deserializePropertyListFromData: (NSData*)data mutableContainers: (BOOL)flag;

  /// Recover a property list (NSArray or NSDictionary plus limited contents) from a byte array. If the data at cursor has a length greater than length, a proxy is substituted for the actual property list as long as the constituent objects of that property list are not accessed. Deprecated in favor of [NSPropertyListSerialization +propertyListFromData:mutabilityOption:format:errorDescription:].
  + (id)deserializePropertyListLazilyFromData: (NSData*)data atCursor: (unsigned*)cursor length: (unsigned)length mutableContainers: (BOOL)flag;

  /// Turns uniquing (collapsing of multiple instances of a single string in the output to one full copy plus references) on/off.
  + (void)uniquing: (BOOL)flag;

@end
