/**
 * The **`FileSystemDirectoryReader`** interface of the File and Directory Entries API lets you access the FileSystemFileEntry-based objects (generally FileSystemFileEntry or FileSystemDirectoryEntry) representing each entry in a directory.
 */
declare class FileSystemDirectoryReader {

  /**
   * The FileSystemDirectoryReader interface's **`readEntries()`** method retrieves the directory entries within the directory being read and delivers them in an array to a provided callback function.
   */
  readEntries(successCallback: FileSystemEntriesCallback, errorCallback?: ErrorCallback): void;

  /**
   * Prototype shared by instances of `FileSystemDirectoryReader`. Use it to inspect the instance API.
   */
  static prototype: FileSystemDirectoryReader;

  /**
   * Construct an instance with `new FileSystemDirectoryReader()`.
   *
   * The **`FileSystemDirectoryReader`** interface of the File and Directory Entries API lets you access the FileSystemFileEntry-based objects (generally FileSystemFileEntry or FileSystemDirectoryEntry) representing each entry in a directory.
   */
  constructor();
}
