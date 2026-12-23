#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSData`. Include `<Foundation/Foundation.h>`.
@interface NSData : NSObject

  /// Returns an empty data object.
  + (instancetype)data;

  /// Returns an autoreleased data object containing data copied from bytes and with the specified length. Invokes -initWithBytes:length:
  + (_Nonnull instancetype)dataWithBytes: (const void *_Nullable)bytes length: (NSUInteger)length;

  /// Returns an autoreleased data object encapsulating the data at bytes and with the specified length. Invokes -initWithBytesNoCopy:length:freeWhenDone: with YES
  + (instancetype)dataWithBytesNoCopy: (void *_Nullable)bytes length: (NSUInteger)length;

  /// Returns an autoreleased data object encapsulating the data at bytes and with the specified length. Invokes -initWithBytesNoCopy:length:freeWhenDone:
  + (instancetype)dataWithBytesNoCopy: (void *_Nullable)aBuffer length: (NSUInteger)bufferSize freeWhenDone: (BOOL)shouldFree;

  /// Returns a data object encapsulating the contents of the specified file. Invokes -initWithContentsOfFile:
  + (instancetype _Nullable)dataWithContentsOfFile: (NSString*)path;

  /// Returns a data object encapsulating the contents of the specified file mapped directly into memory. Invokes -initWithContentsOfMappedFile:
  + (instancetype _Nullable)dataWithContentsOfMappedFile: (NSString*)path;

  /// Retrieves the information at the specified url and returns an NSData instance encapsulating it.
  + (instancetype _Nullable)dataWithContentsOfURL: (NSURL*)url;

  /// Returns an autoreleased instance initialised by copying the contents of data.
  + (instancetype)dataWithData: (NSData*)data;

  /// New instance with given bytes in shared memory.
  + (id)dataWithSharedBytes: (const void*)bytes length: (NSUInteger) length;

  /// New instance with given shared memory ID.
  + (id)dataWithShmID: (int)anID length: (NSUInteger) length;

  /// Returns a pointer to the data encapsulated by the receiver.
  - (const void*)bytes;

  /// Returns a short description of this object.
  - (NSString*)description;

  /// Copies data from buffer starting from cursor. Deprecated . Use [-getBytes:] and related methods instead.
  - (unsigned int)deserializeAlignedBytesLengthAtCursor: (unsigned int*)cursor;

  /// Copies data from buffer starting from cursor. Deprecated . Use [-getBytes:] and related methods instead.
  - (void)deserializeBytes: (void*)buffer length: (unsigned int)bytes atCursor: (unsigned int*)cursor;

  /// Retrieve an int from this data, which is assumed to be in network (big-endian) byte order. Cursor refers to byte position.
  - (int)deserializeIntAtCursor: (unsigned int*)cursor;

  /// Retrieve an int from this data, which is assumed to be in network (big-endian) byte order. Index refers to byte position.
  - (int)deserializeIntAtIndex: (unsigned int)index;

  /// Retrieve ints from intBuffer, which is assumed to be in network (big-endian) byte order. Count refers to number of ints, but index refers to byte position.
  - (void)deserializeInts: (int*)intBuffer count: (unsigned int)numInts atCursor: (unsigned int*)cursor;

  /// Retrieve ints from intBuffer, which is assumed to be in network (big-endian) byte order. Count refers to number of ints, but index refers to byte position.
  - (void)deserializeInts: (int*)intBuffer count: (unsigned int)numInts atIndex: (unsigned int)index;

  /// -deserializeTypeTag:andCrossRef:atCursor: This method is provided in order to give the GNUstep version of NSUnarchiver maximum possible performance.
  - (void)deserializeTypeTag: (unsigned char*)tag andCrossRef: (unsigned int*)ref atCursor: (unsigned int*)cursor;

  /// Copies the contents of the memory encapsulated by the receiver into the specified buffer. The buffer must be large enough to contain -length bytes of data ... if it isn't then a crash is likely to occur. Invokes -getBytes:range: with the range set to the whole of the receiver.
  - (void)getBytes: (void*)buffer;

  /// Copies length bytes of data from the memory encapsulated by the receiver into the specified buffer. The buffer must be large enough to contain length bytes of data ... if it isn't then a crash is likely to occur. If length is greater than the size of the receiver, only the available bytes are copied.
  - (void)getBytes: (void*)buffer length: (NSUInteger)length;

  /// Copies data from the memory encapsulated by the receiver (in the range specified by aRange) into the specified buffer. The buffer must be large enough to contain the data ... if it isn't then a crash is likely to occur. If aRange specifies a range which does not entirely lie within the receiver, an exception is raised.
  - (void)getBytes: (void*)buffer range: (NSRange)aRange;

  /// Makes a copy of bufferSize bytes of data at aBuffer, and passes it to -initWithBytesNoCopy:length:freeWhenDone: with a YES argument in order to initialise the receiver. Returns the result.
  - (_Nonnull instancetype)initWithBytes: (const void *_Nullable)aBuffer length: (NSUInteger)bufferSize;

  /// Invokes -initWithBytesNoCopy:length:freeWhenDone: with the last argument set to YES. Returns the resulting initialised data object (which may not be the receiver).
  - (instancetype)initWithBytesNoCopy: (void *_Nullable)aBuffer length: (NSUInteger)bufferSize;

  /// Non-portable OSX compatibility method. Do not use. When the receiver is deallocated, the memory will be freed using the user supplied deallocBlock. Note that passing a block that (either directly or indirectly) holds a strong reference the receiver will cause a retain cycle and that this is stupidly inefficient.
  - (instancetype)initWithBytesNoCopy: (void*)bytes length: (NSUInteger)length deallocator: (GSDataDeallocatorBlock)deallocBlock;

  /// When the receiver is deallocated, the memory will be freed using the user supplied function.
  - (instancetype)initWithBytesNoCopy: (void*)buf length: (NSUInteger)len freeFunction: (void (*)(void *buf, NSUInteger len))func;

  /// Initialises the receiver. The value of aBuffer is a pointer to something to be stored. The value of bufferSize is the number of bytes to use. The value of shouldFree specifies whether the receiver should attempt to free the memory pointer to by aBuffer when the receiver is deallocated ... ie. it says whether the receiver owns the memory. Supplying the wrong value here will lead to memory leaks or crashes.
  - (instancetype)initWithBytesNoCopy: (void *_Nullable)aBuffer length: (NSUInteger)bufferSize freeWhenDone: (BOOL)shouldFree;

  /// Initialises the receiver with the contents of the specified file. Returns the resulting object. Returns nil if the file does not exist or can not be read for some reason.
  - (instancetype _Nullable)initWithContentsOfFile: (NSString*)path;

  /// Initialize with data pointing to contents of file at path. Bytes are only "swapped in" as needed. File should not be moved or deleted for the life of this object.
  - (instancetype _Nullable)initWithContentsOfMappedFile: (NSString*)path;

  /// Initialize with data pointing to contents of URL, which will be retrieved immediately in a blocking manner.
  - (instancetype _Nullable)initWithContentsOfURL: (NSURL*)url;

  /// Initialize with data pointing to contents of URL, which will be retrieved immediately in a blocking manner. The readOptionsMark is used for additional directions, such as disabling of the url content cache.
  - (instancetype _Nullable)initWithContentsOfURL: (NSURL *)url options: (NSDataReadingOptions)readOptionsMask error: (NSError *_Nullable *_Nullable)errorPtr;

  /// Initializes by copying data's bytes into a new buffer.
  - (instancetype)initWithData: (NSData*)data;

  /// Returns a boolean value indicating if the receiver and other contain identical data (using a byte by byte comparison). Assumes that the other object is an NSData instance ... may raise an exception if it isn't.
  - (BOOL)isEqualToData: (NSData*)other;

  /// Returns the number of bytes of data encapsulated by the receiver.
  - (NSUInteger)length;

  /// Finds and returns the range of the first occurrence of the given data, within the given range, subject to given options.
  - (NSRange)rangeOfData: (NSData *)dataToFind options: (NSDataSearchOptions)mask range: (NSRange)searchRange;

  /// Returns an NSData instance encapsulating the memory from the receiver specified by the range aRange. If aRange specifies a range which does not entirely lie within the receiver, an exception is raised.
  - (NSData*)subdataWithRange: (NSRange)aRange;

  /// Writes a copy of the data encapsulated by the receiver to a file at path. If the useAuxiliaryFile flag is YES, this writes to a temporary file and then renames that to the file at path, thus ensuring that path exists and does not contain partially written data at any point. On success returns YES, on failure returns NO.
  - (BOOL)writeToFile: (NSString*)path atomically: (BOOL)useAuxiliaryFile;

  /// Writes a copy of the data encapsulated by the receiver to a file at path. If the NSDataWritingAtomic option is set, this writes to a temporary file and then renames that to the file at path, thus ensuring that path exists and does not contain partially written data at any point. On success returns YES, on failure returns NO.
  - (BOOL)writeToFile: (NSString *)path options: (NSUInteger)writeOptionsMask error: (NSError **)errorPtr;

  /// Writes a copy of the contents of the receiver to the specified URL.
  - (BOOL)writeToURL: (NSURL*)anURL atomically: (BOOL)flag;

  /// Writes a copy of the contents of the receiver to the specified URL.
  - (BOOL)writeToURL: (NSURL *)url options: (NSUInteger)writeOptionsMask error: (NSError **)errorPtr;

@end
