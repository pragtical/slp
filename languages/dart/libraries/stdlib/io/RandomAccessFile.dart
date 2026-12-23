import 'dart:io';

/// Random access to the data in a file.
///
/// `RandomAccessFile` objects are obtained by calling the `open` method on a File object.
class RandomAccessFile {

  /// Closes the file.
  ///
  /// Returns a Future that completes when it has been closed.
  Future<void> close();

  /// Synchronously closes the file.
  ///
  /// Throws a FileSystemException if the operation fails.
  void closeSync();

  /// Flushes the contents of the file to disk.
  ///
  /// Returns a `Future<RandomAccessFile>` that completes with this random access file when the flush operation completes.
  Future<RandomAccessFile> flush();

  /// Synchronously flushes the contents of the file to disk.
  ///
  /// Throws a FileSystemException if the operation fails.
  void flushSync();

  /// Gets the length of the file.
  ///
  /// Returns a `Future<int>` that completes with the length in bytes.
  Future<int> length();

  /// Synchronously gets the length of the file.
  ///
  /// Throws a FileSystemException if the operation fails.
  int lengthSync();

  /// Locks the file or part of the file.
  ///
  /// By default an exclusive lock will be obtained, but that can be overridden by the `mode` argument.
  Future<RandomAccessFile> lock([ FileLock mode = FileLock.exclusive, int start = 0, int end = -1 ]);

  /// Synchronously locks the file or part of the file.
  ///
  /// By default an exclusive lock will be obtained, but that can be overridden by the `mode` argument.
  void lockSync([ FileLock mode = FileLock.exclusive, int start = 0, int end = -1 ]);

  /// The path of the file underlying this random access file.
  String path;

  /// Gets the current byte position in the file.
  ///
  /// Returns a `Future<int>` that completes with the position.
  Future<int> position();

  /// Synchronously gets the current byte position in the file.
  ///
  /// Throws a FileSystemException if the operation fails.
  int positionSync();

  /// Reads up to `count` bytes from a file.
  ///
  /// May return fewer than `count` bytes. This can happen, for example, when reading past the end of a file or when reading from a pipe that does not currently contain additional data.
  Future<Uint8List> read(int count);

  /// Reads a byte from the file.
  ///
  /// Returns a `Future<int>` that completes with the byte, or with -1 if end-of-file has been reached.
  Future<int> readByte();

  /// Synchronously reads a single byte from the file.
  ///
  /// If end-of-file has been reached -1 is returned.
  int readByteSync();

  /// Reads bytes into an existing `buffer`.
  ///
  /// Reads bytes and writes them into the range of `buffer` from `start` to `end`. The `start` must be non-negative and no greater than `buffer`.length. If `end` is omitted, it defaults to `buffer`.length. Otherwise `end` must be no less than `start` and no greater than `buffer`.length.
  Future<int> readInto(List<int> buffer, [ int start = 0, int? end ]);

  /// Synchronously reads into an existing `buffer`.
  ///
  /// Reads bytes and writes them into the range of `buffer` from `start` to `end`. The `start` must be non-negative and no greater than `buffer`.length. If `end` is omitted, it defaults to `buffer`.length. Otherwise `end` must be no less than `start` and no greater than `buffer`.length.
  int readIntoSync(List<int> buffer, [ int start = 0, int? end ]);

  /// Synchronously reads up to `count` bytes from a file
  ///
  /// May return fewer than `count` bytes. This can happen, for example, when reading past the end of a file or when reading from a pipe that does not currently contain additional data.
  Uint8List readSync(int count);

  /// Sets the byte position in the file.
  ///
  /// Returns a `Future<RandomAccessFile>` that completes with this random access file when the position has been set.
  Future<RandomAccessFile> setPosition(int position);

  /// Synchronously sets the byte position in the file.
  ///
  /// Throws a FileSystemException if the operation fails.
  void setPositionSync(int position);

  /// Returns a human-readable string for this random access file.
  String toString();

  /// Truncates (or extends) the file to `length` bytes.
  ///
  /// Returns a `Future<RandomAccessFile>` that completes with this random access file when the truncation has been performed.
  Future<RandomAccessFile> truncate(int length);

  /// Synchronously truncates (or extends) the file to `length` bytes.
  ///
  /// Throws a FileSystemException if the operation fails.
  void truncateSync(int length);

  /// Unlocks the file or part of the file.
  ///
  /// Unlocks the byte range from `start` to `end` of the file, with the byte at position `end` not included. If no arguments are specified, the full file is unlocked, If only `start` is specified the file is unlocked from byte position `start` to the end of the file.
  Future<RandomAccessFile> unlock([ int start = 0, int end = -1 ]);

  /// Synchronously unlocks the file or part of the file.
  ///
  /// Unlocks the byte range from `start` to `end` of the file, with the byte at position `end` not included. If no arguments are specified, the full file is unlocked, If only `start` is specified the file is unlocked from byte position `start` to the end of the file.
  void unlockSync([ int start = 0, int end = -1 ]);

  /// Writes a single byte to the file.
  ///
  /// Returns a `Future<RandomAccessFile>` that completes with this random access file when the write completes.
  Future<RandomAccessFile> writeByte(int value);

  /// Synchronously writes a single byte to the file.
  ///
  /// Returns 1 on success.
  int writeByteSync(int value);

  /// Writes from a `buffer` to the file.
  ///
  /// Will read the buffer from index `start` to index `end`. The `start` must be non-negative and no greater than `buffer`.length. If `end` is omitted, it defaults to `buffer`.length. Otherwise `end` must be no less than `start` and no greater than `buffer`.length.
  Future<RandomAccessFile> writeFrom(List<int> buffer, [ int start = 0, int? end ]);

  /// Synchronously writes from a `buffer` to the file.
  ///
  /// Will read the buffer from index `start` to index `end`. The `start` must be non-negative and no greater than `buffer`.length. If `end` is omitted, it defaults to `buffer`.length. Otherwise `end` must be no less than `start` and no greater than `buffer`.length.
  void writeFromSync(List<int> buffer, [ int start = 0, int? end ]);

  /// Writes a string to the file using the given Encoding.
  ///
  /// Returns a `Future<RandomAccessFile>` that completes with this random access file when the write completes.
  Future<RandomAccessFile> writeString(String string, { Encoding encoding = utf8, });

  /// Synchronously writes a single string to the file using the given Encoding.
  ///
  /// Throws a FileSystemException if the operation fails.
  void writeStringSync(String string, { Encoding encoding = utf8, });

}
