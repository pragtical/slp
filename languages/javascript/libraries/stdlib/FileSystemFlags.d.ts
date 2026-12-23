/**
 * File system flags interface. Pass to `FileSystemDirectoryEntry.getDirectory()` and `FileSystemDirectoryEntry.getFile()`.
 */
declare class FileSystemFlags {

  /**
   * If this property is `true`, and the requested directory doesn't exist, the user agent should create it.
   */
  create: boolean;

  /**
   * If `true`, and the `create` option is also `true`, the directory must not exist prior to issuing the call.
   */
  exclusive: boolean;
}
