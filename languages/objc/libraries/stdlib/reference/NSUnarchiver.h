#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnarchiver`. Include `<Foundation/Foundation.h>`.
@interface NSUnarchiver : NSCoder

  /// Substituting Classes
  + (NSString*)classNameDecodedForArchiveClassName: (NSString*)nameInArchive;

  /// Sets class name unarchivers will use to instantiate encoded objects when they report their class name as nameInArchive. This can be used to support backwards compatibility across class name changes.
  + (void)decodeClassName: (NSString*)nameInArchive asClassName: (NSString*)trueName;

  /// Decoding objects
  + (id)unarchiveObjectWithData: (NSData*)anObject;

  /// Creates an NSUnarchiver to read from path and returns result of sending [NSCoder -decodeObject] to it.
  + (id)unarchiveObjectWithFile: (NSString*)path;

  /// Returns class name this unarchiver uses to instantiate encoded objects when they report their class name as nameInArchive.
  - (NSString*)classNameDecodedForArchiveClassName: (NSString*)nameInArchive;

  /// Return current position within archive byte array.
  - (unsigned)cursor;

  /// Set class name this unarchiver uses to instantiate encoded objects when they report their class name as nameInArchive. This can be used to provide backward compatibility across class name changes.
  - (void)decodeClassName: (NSString*)nameInArchive asClassName: (NSString*)trueName;

  /// Reads in header for GNUstep archive format.
  - (void)deserializeHeaderAt: (unsigned*)pos version: (unsigned*)v classes: (unsigned*)c objects: (unsigned*)o pointers: (unsigned*)p;

  /// Returns YES.
  - (BOOL)directDataAccess;

  /// Initializing an unarchiver
  - (id)initForReadingWithData: (NSData*)anObject;

  /// Returns whether have currently read through all of data buffer or file this unarchiver was initialized with.
  - (BOOL)isAtEnd;

  /// Returns zone unarchived objects will be allocated from.
  - (NSZone*)objectZone;

  /// Substituting objects
  - (void)replaceObject: (id)anObject withObject: (id)replacement;

  /// Prepare for reuse of the unarchiver to unpack a new archive, specified in anObject, starting at pos. Reads archive header.
  - (void)resetUnarchiverWithData: (NSData*)anObject atIndex: (unsigned)pos;

  /// Sets zone unarchived objects will be allocated from.
  - (void)setObjectZone: (NSZone*)aZone;

  /// Returns system version archive was encoded by.
  - (unsigned int)systemVersion;

@end
