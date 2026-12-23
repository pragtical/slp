#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSArchiver`. Include `<Foundation/Foundation.h>`.
@interface NSArchiver : NSCoder

  /// Writes out serialized representation of object and, recursively, any other objects it holds references to.
  + (BOOL)archiveRootObject: (id)rootObject toFile: (NSString*)path;

  /// Archiving Data
  + (NSData*)archivedDataWithRootObject: (id)rootObject;

  /// Getting data from the archiver
  - (NSMutableData*)archiverData;

  /// Substituting Classes
  - (NSString*)classNameEncodedForTrueClassName: (NSString*) trueName;

  /// Subclassing with different output format. NSArchiver normally writes directly to an NSMutableData object using the methods - [-serializeTypeTag:] to encode type tags for data items, the tag is the first byte of the character encoding string for the data type (as provided by '@encode(xxx)'), possibly with the top bit set to indicate that what follows is a crossreference to an item already encoded. [-serializeCrossRef:], to encode a crossreference number either to identify the following item, or to refer to a previously encoded item. Objects, Classes, Selectors, CStrings and Pointer items have crossreference encoding, other types do not. [-serializeData:ofObjCType:context:] to encode all other information. And uses other NSMutableData methods to write the archive header information from within the method: [-serializeHeaderAt:version:classes:objects:pointers:] to write a fixed size header including archiver version (obtained by [self systemVersion]) and crossreference table sizes. The archiver will do this twice, once with dummy values at initialisation time and once with the real values. To subclass NSArchiver, you must implement your own versions of the four methods above, and override the 'directDataAccess' method to return NO so that the archiver knows to use your serialization methods rather than those in the NSMutableData object.
  - (BOOL)directDataAccess;

  /// Specify substitute class used in archiving objects of given class. This class is written to the archive as the class to use for restoring the object, instead of what is returned from [NSObject -classForArchiver]. This can be used to provide backward compatibility across class name changes. The object is still encoded by calling encodeWithCoder: as normal.
  - (void)encodeClassName: (NSString*)trueName intoClassName: (NSString*)inArchiveName;

  /// Initializing an archiver
  - (id)initForWritingWithMutableData: (NSMutableData*)mdata;

  /// Substituting Objects
  - (void)replaceObject: (id)object withObject: (id)newObject;

  /// Re-using the archiver - the 'resetArchiver' method resets the internal state of the archiver so that you can re-use it rather than having to destroy it and create a new one. NB. you would normally want to issue a 'setLength:0' message to the mutable data object used by the archiver as well, othewrwise the next root object encoded will be appended to data.
  - (void)resetArchiver;

  /// Writes out header for GNUstep archive format.
  - (void)serializeHeaderAt: (unsigned)positionInData version: (unsigned)systemVersion classes: (unsigned)classCount objects: (unsigned)objectCount pointers: (unsigned)pointerCount;

@end
