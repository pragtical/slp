#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSSerializer`. Include `<Foundation/Foundation.h>`.
@interface NSSerializer : NSObject

  /// Serialize given property list (NSArray or NSDictionary plus limited contents) into byte array. Deprecated in favor of [NSPropertyListSerialization+dataFromPropertyList:format:errorDescription:].
  + (NSData*)serializePropertyList: (id)propertyList;

  /// Serialize given property list (NSArray or NSDictionary plus limited contents) into given mutable byte array. Deprecated in favor of [NSPropertyListSerialization+dataFromPropertyList:format:errorDescription:].
  + (void)serializePropertyList: (id)propertyList intoData: (NSMutableData*)d;

  /// As [NSSerializer+serializePropertyList:intoData:] but specify whether to produce compacted format.
  + (void)serializePropertyList: (id)propertyList intoData: (NSMutableData*)d compact: (BOOL)flag;

  /// Specify whether to produce compacted format, with repeated strings only written once.
  + (void)shouldBeCompact: (BOOL)flag;

@end
