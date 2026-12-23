/**
 * The **`FileSystemFileEntry`** interface of the File and Directory Entries API represents a file in a file system. It offers properties describing the file's attributes, as well as the file() method, which creates a File object that can be used to read the file.
 */
declare class FileSystemFileEntry extends FileSystemEntry {

  /**
   * The FileSystemFileEntry interface's method **`file()`** returns a File object which can be used to read data from the file represented by the directory entry.
   */
  file(successCallback: FileCallback, errorCallback?: ErrorCallback): void;

  /**
   * Prototype shared by instances of `FileSystemFileEntry`. Use it to inspect the instance API.
   */
  static prototype: FileSystemFileEntry;

  /**
   * Construct an instance with `new FileSystemFileEntry()`.
   *
   * The **`FileSystemFileEntry`** interface of the File and Directory Entries API represents a file in a file system. It offers properties describing the file's attributes, as well as the file() method, which creates a File object that can be used to read the file.
   */
  constructor();
}
