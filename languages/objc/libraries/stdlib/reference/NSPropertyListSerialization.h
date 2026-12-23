#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSPropertyListSerialization`. Include `<Foundation/Foundation.h>`.
@interface NSPropertyListSerialization : NSObject

  /// Creates and returns a data object containing a serialized representation of plist. The argument aFormat is used to determine the way in which the data is serialised, and the anErrorString argument is a pointer in which an error message is returned on failure (nil is returned on success).
  + (NSData*)dataFromPropertyList: (id)aPropertyList format: (NSPropertyListFormat)aFormat errorDescription: (NSString**)anErrorString;

  /// Returns a flag indicating whether it is possible to serialize aPropertyList in the format aFormat.
  + (BOOL)propertyList: (id)aPropertyList isValidForFormat: (NSPropertyListFormat)aFormat;

  /// Deserialises dataItem and returns the resulting property list (or nil if the data does not contain a property list serialised in a supported format). The argument anOption is used to control whether the objects making up the deserialized property list are mutable or not. The argument aFormat is either null or a pointer to a location in which the format of the serialized property list will be returned. Either nil or an error message will be returned in anErrorString.
  + (id)propertyListFromData: (NSData*)data mutabilityOption: (NSPropertyListMutabilityOptions)anOption format: (NSPropertyListFormat*)aFormat errorDescription: (NSString**)anErrorString;

@end
