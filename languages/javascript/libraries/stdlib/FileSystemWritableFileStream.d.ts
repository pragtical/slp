/**
 * The **`FileSystemWritableFileStream`** interface of the File System API is a WritableStream object with additional convenience methods, which operates on a single file on disk. The interface is accessed through the FileSystemFileHandle.createWritable() method. Available only in secure contexts.
 */
declare class FileSystemWritableFileStream extends WritableStream {

  /**
   * The **`seek()`** method of the FileSystemWritableFileStream interface updates the current file cursor offset to the position (in bytes) specified when calling the method.
   */
  seek(position: number): Promise<void>;

  /**
   * The **`truncate()`** method of the FileSystemWritableFileStream interface resizes the file associated with the stream to the specified size in bytes.
   */
  truncate(size: number): Promise<void>;

  /**
   * The **`write()`** method of the FileSystemWritableFileStream interface writes content into the file the method is called on, at the current file cursor offset.
   */
  write(data: FileSystemWriteChunkType): Promise<void>;

  /**
   * Prototype shared by instances of `FileSystemWritableFileStream`. Use it to inspect the instance API.
   */
  static prototype: FileSystemWritableFileStream;

  /**
   * Construct an instance with `new FileSystemWritableFileStream()`.
   *
   * The **`FileSystemWritableFileStream`** interface of the File System API is a WritableStream object with additional convenience methods, which operates on a single file on disk. The interface is accessed through the FileSystemFileHandle.createWritable() method. Available only in secure contexts.
   */
  constructor();
}
