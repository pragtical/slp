#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSCoder`. Include `<Foundation/Foundation.h>`.
@interface NSCoder : NSObject

  /// The classes an object decoded now may be a kind of, when secure coding is required, or nil.
  - (NSSet *)allowedClasses;

  /// Returns a flag indicating whether the receiver supported keyed coding. the default implementation returns NO. Subclasses supporting keyed coding must override this to return YES.
  - (BOOL)allowsKeyedCoding;

  /// Returns a class indicating whether an encoded value corresponding to aKey exists.
  - (BOOL)containsValueForKey: (NSString*)aKey;

  /// Decodes array of count structures or objects of given type, which may be obtained through the ' @encode(...) ' compile-time operator. Usually this is used for primitives though it can be used for objects as well. Objects will be retained and you must release them.
  - (void)decodeArrayOfObjCType: (const char*)type count: (NSUInteger)count at: (void*)address;

  /// Returns a boolean value associated with aKey. This value must previously have been encoded using -encodeBool:forKey:
  - (BOOL)decodeBoolForKey: (NSString*)aKey;

  /// Returns a pointer to a byte array associated with aKey. Returns the length of the data in aLength. This value must previously have been encoded using -encodeBytes:length:forKey:
  - (const uint8_t*)decodeBytesForKey: (NSString*)aKey returnedLength: (NSUInteger*)alength;

  /// Retrieve bytes directly from archive.
  - (void*)decodeBytesWithReturnedLength: (NSUInteger*)l;

  /// Decode an instance of [NSData].
  - (NSData*)decodeDataObject;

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

  /// Decodes an NSInteger associated with the key.
  - (NSInteger)decodeIntegerForKey: (NSString *)key;

  /// Decodes a generic object. Usually the class will be read from the archive, an object will be created through an alloc call, then that class will be sent an [(NSCoding)-initWithCoder:] message.
  - (id)decodeObject;

  /// Returns an object value associated with aKey. This value must previously have been encoded using -encodeObject:forKey: or -encodeConditionalObject:forKey:
  - (id)decodeObjectForKey: (NSString*)aKey;

  /// Decodes a point structure.
  - (NSPoint)decodePoint;

  /// Decodes an NSPoint object.
  - (NSPoint)decodePointForKey: (NSString*)aKey;

  /// Decodes a property list from the archive previously stored through a call to [-encodePropertyList:].
  - (id)decodePropertyList;

  /// Decodes a rectangle structure.
  - (NSRect)decodeRect;

  /// Decodes an NSRect object.
  - (NSRect)decodeRectForKey: (NSString*)aKey;

  /// Decodes a size structure.
  - (NSSize)decodeSize;

  /// Decodes an NSSize object.
  - (NSSize)decodeSizeForKey: (NSString*)aKey;

  /// Decodes structure or object of given type, which may be obtained through the ' @encode(...) ' compile-time operator. Usually this is used for primitives though it can be used for objects as well, in which case you are responsible for releasing them.
  - (void)decodeValueOfObjCType: (const char*)type at: (void*)address;

  /// Multiple version of [-decodeValueOfObjCType:at:].
  - (void)decodeValuesOfObjCTypes: (const char*)types,...;

  /// Encodes array of count structures or objects of given type, which may be obtained through the ' @encode(...) ' compile-time operator. Usually this is used for primitives though it can be used for objects as well.
  - (void)encodeArrayOfObjCType: (const char*)type count: (NSUInteger)count at: (const void*)array;

  /// Encodes aBool and associates the encoded value with aKey.
  - (void)encodeBool: (BOOL) aBool forKey: (NSString*)aKey;

  /// Can be ignored.
  - (void)encodeBycopyObject: (id)anObject;

  /// Can be ignored.
  - (void)encodeByrefObject: (id)anObject;

  /// Stores bytes directly into archive.
  - (void)encodeBytes: (void*)d length: (NSUInteger)l;

  /// Encodes the data of the specified length and pointed to by aPointer, and associates the encoded value with aKey.
  - (void)encodeBytes: (const uint8_t*)aPointer length: (NSUInteger)length forKey: (NSString*)aKey;

  /// Encode object if it is/will be encoded unconditionally by this coder, otherwise store a nil.
  - (void)encodeConditionalObject: (id)anObject;

  /// Encodes anObject and associates the encoded value with aKey, but only if anObject has already been encoded using -encodeObject:forKey:
  - (void)encodeConditionalObject: (id)anObject forKey: (NSString*)aKey;

  /// Encode an instance of [NSData].
  - (void)encodeDataObject: (NSData*)data;

  /// Encodes aDouble and associates the encoded value with aKey.
  - (void)encodeDouble: (double)aDouble forKey: (NSString*)aKey;

  /// Encodes aFloat and associates the encoded value with aKey.
  - (void)encodeFloat: (float)aFloat forKey: (NSString*)aKey;

  /// Encodes 32 bit integer and associates the encoded value with aKey.
  - (void)encodeInt32: (int32_t)anInteger forKey: (NSString*)aKey;

  /// Encodes a 64 bit integer and associates the encoded value with aKey.
  - (void)encodeInt64: (int64_t)anInteger forKey: (NSString*)aKey;

  /// Encodes an int and associates the encoded value with aKey.
  - (void)encodeInt: (int)anInteger forKey: (NSString*)aKey;

  /// Encodes an NSInteger and associates the encoded value with key.
  - (void)encodeInteger: (NSInteger)anInteger forKey: (NSString *)key;

  /// Encodes a generic object. This will usually result in an [(NSCoding)-encodeWithCoder:] message being sent to anObject so it can encode itself.
  - (void)encodeObject: (id)anObject;

  /// Encodes anObject and associates the encoded value with aKey.
  - (void)encodeObject: (id)anObject forKey: (NSString*)aKey;

  /// Encodes a point structure.
  - (void)encodePoint: (NSPoint)point;

  /// Encodes an NSPoint object.
  - (void)encodePoint: (NSPoint)aPoint forKey: (NSString*)aKey;

  /// Encodes a property list by calling [NSSerializer -serializePropertyList:], then encoding the resulting [NSData] object.
  - (void)encodePropertyList: (id)plist;

  /// Encodes a rectangle structure.
  - (void)encodeRect: (NSRect)rect;

  /// Encodes an NSRect object.
  - (void)encodeRect: (NSRect)aRect forKey: (NSString*)aKey;

  /// Store object and objects it refers to in archive (i.e., complete object graph).
  - (void)encodeRootObject: (id)rootObject;

  /// Encodes a size structure.
  - (void)encodeSize: (NSSize)size;

  /// Encodes an NSSize object.
  - (void)encodeSize: (NSSize)aSize forKey: (NSString*)aKey;

  /// Encodes structure or object of given type, which may be obtained through the ' @encode(...) ' compile-time operator. Usually this is used for primitives though it can be used for objects as well.
  - (void)encodeValueOfObjCType: (const char*)type at: (const void*)address;

  /// Multiple version of [-encodeValueOfObjCType:at:].
  - (void)encodeValuesOfObjCTypes: (const char*)types,...;

  /// Returns zone being used to allocate memory for decoded objects.
  - (NSZone*)objectZone;

  /// Sets zone to use for allocating memory for decoded objects.
  - (void)setObjectZone: (NSZone*)zone;

  /// Returns *Step version, which is not the release version, but a large number, by specification <1000 for pre-OpenStep. This implementation returns a number based on the GNUstep major, minor, and subminor versions.
  - (unsigned int)systemVersion;

  /// Returns current version of class (when encoding) or version of decoded class (decoded). Version comes from [NSObject -getVersion].
  - (NSInteger)versionForClassName: (NSString*)className;

@end
