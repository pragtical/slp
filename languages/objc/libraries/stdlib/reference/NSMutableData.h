#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSMutableData`. Include `<Foundation/Foundation.h>`.
@interface NSMutableData : NSData

  /// New instance with buffer of given numBytes with length of valid data set to zero. Note that capacity will be automatically increased as necessary.
  + (instancetype)dataWithCapacity: (NSUInteger)numBytes;

  /// New instance with buffer of capacity and valid data size equal to given length in bytes. The buffer contents are set to zero. The length of valid data is set to zero. Note that buffer will be automatically increased as necessary.
  + (instancetype)dataWithLength: (NSUInteger)length;

  /// Appends bufferSize bytes from aBuffer to data, increasing capacity if necessary.
  - (void)appendBytes: (const void *_Nullable)aBuffer length: (NSUInteger)bufferSize;

  /// Copies and appends data from other to data, increasing capacity if necessary.
  - (void)appendData: (NSData*)other;

  /// Capacity management - GNUstep gives you control over the size of the data buffer as well as the 'length' of valid data in it.
  - (NSUInteger)capacity;

  /// Increases buffer length by given number of bytes, filling the new space with zeros.
  - (void)increaseLengthBy: (NSUInteger)extraLength;

  /// Initialize with buffer capable of holding size bytes. The length of valid data is initially set to zero.
  - (instancetype)initWithCapacity: (NSUInteger)capacity;

  /// Initialize with buffer of capacity equal to length, and with the length of valid data set to length. Data is set to zero.
  - (instancetype)initWithLength: (NSUInteger)length;

  /// Returns a pointer to the data storage of the receiver. Modifications to the memory pointed to by this pointer will change the contents of the object. It is important that your code should not try to modify the memory beyond the number of bytes given by the -length method. NB. if the object is released, or any method that changes its size or content is called, then the pointer previously returned by this method may cease to be valid. This is a 'primitive' method ... you need to implement it if you write a subclass of NSMutableData.
  - (void*)mutableBytes;

  /// Replaces the bytes of data in the specified range with a copy of the new bytes supplied. If the location of the range specified lies beyond the end of the data ( [self length] < range.location ) then a range exception is raised. Otherwise, if the range specified extends beyond the end of the data, then the size of the data is increased to accommodate the new bytes.
  - (void)replaceBytesInRange: (NSRange)aRange withBytes: (const void *_Nullable)bytes;

  /// Replace the content of the receiver which lies in aRange with the specified length of data from the buffer pointed to by bytes. The size of the receiver is adjusted to allow for the change. The bytes argument may be NULL iff the length argument is zero.
  - (void)replaceBytesInRange: (NSRange)aRange withBytes: (const void *_Nullable)bytes length: (NSUInteger)length;

  /// Set bytes in aRange to 0.
  - (void)resetBytesInRange: (NSRange)aRange;

  /// Does not act as the name suggests. Instead, serializes length itself as an int into buffer.
  - (void)serializeAlignedBytesLength: (unsigned int)length;

  /// Serialize an int into this object's data buffer, swapping it to network (big-endian) byte order first.
  - (void)serializeInt: (int)value;

  /// Serialize an int into this object's data buffer at index (replacing anything there currently), swapping it to network (big-endian) byte order first.
  - (void)serializeInt: (int)value atIndex: (unsigned int)index;

  /// Serialize one or more ints into this object's data buffer, swapping them to network (big-endian) byte order first.
  - (void)serializeInts: (int*)intBuffer count: (unsigned int)numInts;

  /// Serialize one or more ints into this object's data buffer at index (replacing anything there currently), swapping them to network (big-endian) byte order first.
  - (void)serializeInts: (int*)intBuffer count: (unsigned int)numInts atIndex: (unsigned int)index;

  /// -serializeTypeTag: -serializeTypeTag:andCrossRef: These methods are provided in order to give the GNUstep version of NSArchiver maximum possible performance.
  - (void)serializeTypeTag: (unsigned char)tag;

  /// Sets current capacity of data buffer. Unlike [-setLength:], this will shrink the buffer if requested.
  - (id)setCapacity: (NSUInteger)newCapacity;

  /// Replaces contents of buffer with contents of data's buffer, increasing or shrinking capacity to match.
  - (void)setData: (NSData*)data;

  /// Sets the length of the NSMutableData object. If the length is increased, the newly allocated data area is filled with zero bytes. This is a 'primitive' method ... you need to implement it if you write a subclass of NSMutableData.
  - (void)setLength: (NSUInteger)size;

  /// Return shared memory ID, if using one, else -1.
  - (int)shmID;

@end
