#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSKeyedUnarchiver`. Include `<Foundation/Foundation.h>`.
@interface NSKeyedUnarchiver : NSCoder

  /// Returns class substituted for class name specified by aString when encountered in the archive being decoded from, or nil if there is no specific translation mapping. Each instance also maintains a translation map, which is searched first for a match during decoding.
  + (Class)classForClassName: (NSString*)aString;

  /// Sets class substituted for class name specified by aString when encountered in the archive being decoded from, or nil if there is no specific translation mapping. Each instance also maintains a translation map, which is searched first for a match during decoding.
  + (void)setClass: (Class)aClass forClassName: (NSString*)aString;

  /// Decodes from byte array in data and returns resulting root object.
  + (id)unarchiveObjectWithData: (NSData*)data;

  /// Decodes from file contents at aPath and returns resulting root object.
  + (id)unarchiveObjectWithFile: (NSString*)aPath;

  /// Internal method used to decode an array relatively efficiently. Some MacOS-X library classes seem to use this.
  - (id)_decodeArrayOfObjectsForKey: (NSString*)aKey;

  /// Returns class substituted for class name specified by aString when encountered in the archive being decoded from, or nil if there is no specific translation mapping. The class as a whole also maintains a translation map, which is searched on decoding if no match found here.
  - (Class)classForClassName: (NSString*)aString;

  /// Sets class substituted for class name specified by aString when encountered in the archive being decoded from, or nil if there is no specific translation mapping. Each instance also maintains a translation map, which is searched first for a match during decoding.
  - (BOOL)containsValueForKey: (NSString*)aKey;

  /// Returns a boolean value associated with aKey. This value must previously have been encoded using -encodeBool:forKey:
  - (BOOL)decodeBoolForKey: (NSString*)aKey;

  /// Returns a pointer to a byte array associated with aKey. Returns the length of the data in aLength. This value must previously have been encoded using -encodeBytes:length:forKey:
  - (const uint8_t*)decodeBytesForKey: (NSString*)aKey returnedLength: (NSUInteger*)length;

  /// Returns a double value associated with aKey. This value must previously have been encoded using -encodeDouble:forKey: or -encodeFloat:forKey:
  - (double)decodeDoubleForKey: (NSString*)aKey;

  /// Returns a float value associated with aKey. This value must previously have been encoded using -encodeFloat:forKey: or -encodeDouble:forKey: Precision may be lost (or an exception raised if the value will not fit in a float) if the value was encoded using -encodeDouble:forKey:,
  - (float)decodeFloatForKey: (NSString*)aKey;

  /// Returns a 32-bit integer value associated with aKey. This value must previously have been encoded using -encodeInt:forKey:, -encodeInt32:forKey:, or -encodeInt64:forKey:. An exception will be raised if the value does not fit in a 32-bit integer.
  - (int32_t)decodeInt32ForKey: (NSString*)aKey;

  /// Returns a 64-bit integer value associated with aKey. This value must previously have been encoded using -encodeInt:forKey:, -encodeInt32:forKey:, or -encodeInt64:forKey:.
  - (int64_t)decodeInt64ForKey: (NSString*)aKey;

  /// Returns an integer value associated with aKey. This value must previously have been encoded using -encodeInt:forKey:, -encodeInt32:forKey:, or -encodeInt64:forKey:. An exception will be raised if the value does not fit in an integer.
  - (int)decodeIntForKey: (NSString*)aKey;

  /// Returns an object value associated with aKey. This value must previously have been encoded using -encodeObject:forKey: or -encodeConditionalObject:forKey:
  - (id)decodeObjectForKey: (NSString*)aKey;

  /// Returns the delegate of the unarchiver.
  - (id)delegate;

  /// Tells receiver that you are done retrieving from archive, so the delegate should be allowed to perform close-up operations.
  - (void)finishDecoding;

  /// Prepare to read data from key archive (created by [NSKeyedArchiver]). Be sure to call -finishDecoding when done.
  - (id)initForReadingWithData: (NSData*)data;

  /// This method is used to replace oldObj with newObj in the map that is maintained in NSKeyedUnarchiver.
  - (BOOL)replaceObject: (id)oldObj withObject: (id)newObj;

  /// Returns whether the current instance of the archiver needs secure coding.
  - (BOOL)requiresSecureCoding;

  /// Sets class substituted for class name specified by aString when encountered in the archive being decoded from, or nil if there is no specific translation mapping. Each instance also maintains a translation map, which is searched first for a match during decoding.
  - (void)setClass: (Class)aClass forClassName: (NSString*)aString;

  /// Sets the receivers delegate. The delegate should conform to the NSObject(NSKeyedUnarchiverDelegate) informal protocol. NB. the delegate is not retained, so you must ensure that it is not deallocated before the unarchiver has finished with it.
  - (void)setDelegate: (id)delegate;

  /// Sets whether the current instance of the archiver needs secure coding.
  - (void)setRequiresSecureCoding: (BOOL)flag;

@end
