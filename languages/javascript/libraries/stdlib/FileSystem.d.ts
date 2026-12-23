/**
 * The File and Directory Entries API interface **`FileSystem`** is used to represent a file system. These objects can be obtained from the filesystem property on any file system entry. Some browsers offer additional APIs to create and manage file systems, such as Chrome's requestFileSystem() method.
 */
declare class FileSystem {

  /**
   * The read-only **`name`** property of the FileSystem interface indicates the file system's name. This string is unique among all file systems currently exposed by the File and Directory Entries API.
   */
  name: string;

  /**
   * The read-only **`root`** property of the FileSystem interface specifies a FileSystemDirectoryEntry object representing the root directory of the file system, for use with the File and Directory Entries API.
   */
  root: FileSystemDirectoryEntry;

  /**
   * Prototype shared by instances of `FileSystem`. Use it to inspect the instance API.
   */
  static prototype: FileSystem;

  /**
   * Construct an instance with `new FileSystem()`.
   *
   * The File and Directory Entries API interface **`FileSystem`** is used to represent a file system. These objects can be obtained from the filesystem property on any file system entry. Some browsers offer additional APIs to create and manage file systems, such as Chrome's requestFileSystem() method.
   */
  constructor();
}
