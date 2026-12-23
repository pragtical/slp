/**
 * The **`FileSystemFileHandle`** interface of the File System API represents a handle to a file system entry. The interface is accessed through the window.showOpenFilePicker() method. Available only in secure contexts.
 */
declare class FileSystemFileHandle extends FileSystemHandle {

  /**
   * Required kind for `FileSystemFileHandle`. Returned by `FileSystemDirectoryHandle.getFileHandle()` and `FileSystemDirectoryHandle.entries()`.
   */
  kind: "file";

  /**
   * The **`createWritable()`** method of the FileSystemFileHandle interface creates a FileSystemWritableFileStream that can be used to write to a file. The method returns a Promise which resolves to this created stream.
   */
  createWritable(options?: FileSystemCreateWritableOptions): Promise<FileSystemWritableFileStream>;

  /**
   * The **`getFile()`** method of the FileSystemFileHandle interface returns a Promise which resolves to a File object representing the state on disk of the entry represented by the handle.
   */
  getFile(): Promise<File>;

  /**
   * Prototype shared by instances of `FileSystemFileHandle`. Use it to inspect the instance API.
   */
  static prototype: FileSystemFileHandle;

  /**
   * Construct an instance with `new FileSystemFileHandle()`.
   *
   * The **`FileSystemFileHandle`** interface of the File System API represents a handle to a file system entry. The interface is accessed through the window.showOpenFilePicker() method. Available only in secure contexts.
   */
  constructor();
}
