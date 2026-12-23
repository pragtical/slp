/**
 * Options for file system remove. Pass to `FileSystemDirectoryHandle.removeEntry()`. Supported fields include `recursive`.
 */
declare class FileSystemRemoveOptions {

  /**
   * A boolean value, which defaults to `false`. When set to `true` entries will be removed recursively.
   */
  recursive: boolean;
}
