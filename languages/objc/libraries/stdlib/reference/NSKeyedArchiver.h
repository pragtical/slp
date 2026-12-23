#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSKeyedArchiver`. Include `<Foundation/Foundation.h>`.
@interface NSKeyedArchiver : NSCoder

  /// Encodes anObject and writes the resulting data ti aPath.
  + (BOOL)archiveRootObject: (id)anObject toFile: (NSString*)aPath;

  /// Encodes anObject and returns the resulting data object.
  + (NSData*)archivedDataWithRootObject: (id)anObject;

  /// Encodes anObject and returns the resulting data object. Allows secure coding if specified. Returns an error if an object violates secure coding rules.
  + (NSData *)archivedDataWithRootObject: (id)anObject requiringSecureCoding: (BOOL)requiresSecureCoding error: (NSError *_Nullable *_Nullable)error;

  /// Returns the class name with which the NSKeyedArchiver class will encode instances of aClass, or nil if no name mapping has been set using the +setClassName:forClass: method.
  + (NSString*)classNameForClass: (Class)aClass;

  /// Sets the class name with which the NSKeyedArchiver class will encode instances of aClass. This mapping is used only if no class name mapping has been set for the individual instance of NSKeyedArchiver being used. The value of aString must be the name of an existing class. If the value of aString is nil, any mapping for aClass is removed.
  + (void)setClassName: (NSString*)aString forClass: (Class)aClass;

  /// Internal method used to encode an array relatively efficiently. Some MacOS-X library classes seem to use this.
  - (void)_encodeArrayOfObjects: (NSArray*)anArray forKey: (NSString*)aKey;

  /// Returns any mapping for the name of aClass which was previously set for the receiver using the -setClassName:forClass: method. Returns nil if no such mapping exists, even if one has been set using the class method +setClassName:forClass:
  - (NSString*)classNameForClass: (Class)aClass;

  /// Returns the delegate set for the receiver, or nil of none is set.
  - (id)delegate;

  /// Encodes aBool and associates the encoded value with aKey.
  - (void)encodeBool: (BOOL)aBool forKey: (NSString*)aKey;

  /// Encodes the data of the specified length and pointed to by aPointer, and associates the encoded value with aKey.
  - (void)encodeBytes: (const uint8_t*)aPointer length: (NSUInteger)length forKey: (NSString*)aKey;

  /// Encodes anObject and associates the encoded value with aKey, but only if anObject has already been encoded using -encodeObject:forKey:
  - (void)encodeConditionalObject: (id)anObject forKey: (NSString*)aKey;

  /// Encodes aDouble and associates the encoded value with aKey.
  - (void)encodeDouble: (double)aDouble forKey: (NSString*)aKey;

  /// Encodes aFloat and associates the encoded value with aKey.
  - (void)encodeFloat: (float)aFloat forKey: (NSString*)aKey;

  /// Encodes anInteger and associates the encoded value with aKey.
  - (void)encodeInt32: (int32_t)anInteger forKey: (NSString*)aKey;

  /// Encodes anInteger and associates the encoded value with aKey.
  - (void)encodeInt64: (int64_t)anInteger forKey: (NSString*)aKey;

  /// Encodes anInteger and associates the encoded value with aKey.
  - (void)encodeInt: (int)anInteger forKey: (NSString*)aKey;

  /// Encodes anObject and associates the encoded value with aKey.
  - (void)encodeObject: (id)anObject forKey: (NSString*)aKey;

  /// Ends the encoding process and causes the encoded archive to be placed in the mutable data object supplied when the receiver was initialised. This method must be called at the end of encoding, and nothing may be encoded after this method is called.
  - (void)finishEncoding;

  /// Initialise the receiver to encode an archive into the supplied data object.
  - (id)initForWritingWithMutableData: (NSMutableData*)data;

  /// Returns the output format of the archived data ... this should default to the MacOS-X binary format, but we don't support that yet, so the -setOutputFormat: method should be used to set a supported format.
  - (NSPropertyListFormat)outputFormat;

  /// Returns whether the current instance of the archiver needs secure coding.
  - (BOOL)requiresSecureCoding;

  /// Sets the name with which instances of aClass are encoded. The value of aString must be the name of an existing class.
  - (void)setClassName: (NSString*)aString forClass: (Class)aClass;

  /// Sets the receivers delegate. The delegate should conform to the NSObject(NSKeyedArchiverDelegate) informal protocol. NB. the delegate is not retained, so you must ensure that it is not deallocated before the archiver has finished with it.
  - (void)setDelegate: (id)anObject;

  /// Specifies the output format of the archived data ... this should default to the MacOS-X binary format, but we don't support that yet, so the -setOutputFormat: method should be used to set a supported format.
  - (void)setOutputFormat: (NSPropertyListFormat)format;

  /// Sets whether the current instance of the archiver needs secure coding.
  - (void)setRequiresSecureCoding: (BOOL)flag;

@end
