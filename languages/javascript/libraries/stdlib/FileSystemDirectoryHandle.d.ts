/**
 * The **`FileSystemDirectoryHandle`** interface of the File System API provides a handle to a file system directory. Available only in secure contexts.
 */
declare class FileSystemDirectoryHandle extends FileSystemHandle {

  /**
   * Required kind for `FileSystemDirectoryHandle`. Returned by `StorageManager.getDirectory()`.
   */
  kind: "directory";

  /**
   * The **`getDirectoryHandle()`** method of the FileSystemDirectoryHandle interface returns a FileSystemDirectoryHandle for a subdirectory with the specified name within the directory handle on which the method is called.
   */
  getDirectoryHandle(name: string, options?: FileSystemGetDirectoryOptions): Promise<FileSystemDirectoryHandle>;

  /**
   * The **`getFileHandle()`** method of the FileSystemDirectoryHandle interface returns a FileSystemFileHandle for a file with the specified name, within the directory the method is called.
   */
  getFileHandle(name: string, options?: FileSystemGetFileOptions): Promise<FileSystemFileHandle>;

  /**
   * The **`removeEntry()`** method of the FileSystemDirectoryHandle interface attempts to remove an entry if the directory handle contains a file or directory called the name specified.
   */
  removeEntry(name: string, options?: FileSystemRemoveOptions): Promise<void>;

  /**
   * The **`resolve()`** method of the FileSystemDirectoryHandle interface returns an Array of directory names from the parent handle to the specified child entry, with the name of the child entry as the last array item.
   */
  resolve(possibleDescendant: FileSystemHandle): Promise<string[] | null>;

  /**
   * The `entries()` method of the `FileSystemDirectoryHandle` interface returns a new asynchronous iterator for the iteration of the key-value pairs of the entries within the `FileSystemDirectoryHandle` on which this method is called. The key-value pairs are in the form of an array like `[key, value]`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/FileSystemDirectoryHandle/entries)
   */
  entries(): FileSystemDirectoryHandleAsyncIterator<[string, FileSystemDirectoryHandle | FileSystemFileHandle]>;

  /**
   * The `keys()` method of the `FileSystemDirectoryHandle` interface returns a new asynchronous iterator for the iteration of the key of the entries within the `FileSystemDirectoryHandle` on which this method is called.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/FileSystemDirectoryHandle/keys)
   */
  keys(): FileSystemDirectoryHandleAsyncIterator<string>;

  /**
   * The `values()` method of the `FileSystemDirectoryHandle` interface returns a new asynchronous iterator for the iteration of the value of the entries within the `FileSystemDirectoryHandle` on which this method is called.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/FileSystemDirectoryHandle/values)
   */
  values(): FileSystemDirectoryHandleAsyncIterator<FileSystemDirectoryHandle | FileSystemFileHandle>;

  /**
   * Prototype shared by instances of `FileSystemDirectoryHandle`. Use it to inspect the instance API.
   */
  static prototype: FileSystemDirectoryHandle;

  /**
   * Construct an instance with `new FileSystemDirectoryHandle()`.
   *
   * The **`FileSystemDirectoryHandle`** interface of the File System API provides a handle to a file system directory. Available only in secure contexts.
   */
  constructor();
}
