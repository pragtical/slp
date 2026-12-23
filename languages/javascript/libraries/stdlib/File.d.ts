/**
 * The **`File`** interface provides information about files and allows JavaScript in a web page to access their content.
 */
declare class File extends Blob {

  /**
   * The **`lastModified`** read-only property of the File interface provides the last modified date of the file as the number of milliseconds since the Unix epoch (January 1, 1970 at midnight). Files without a known last modified date return the current date.
   */
  lastModified: number;

  /**
   * The **`name`** read-only property of the File interface returns the name of the file represented by a File object. For security reasons, the path is excluded from this property.
   */
  name: string;

  /**
   * The **`webkitRelativePath`** read-only property of the File interface contains a string which specifies the file's path relative to the directory selected by the user in an <input> element with its webkitdirectory attribute set.
   */
  webkitRelativePath: string;

  /**
   * Prototype shared by instances of `File`. Use it to inspect the instance API.
   */
  static prototype: File;

  /**
   * Construct an instance with `new File(fileBits, fileName, options)`.
   *
   * The **`File`** interface provides information about files and allows JavaScript in a web page to access their content.
   */
  constructor(fileBits: BlobPart[], fileName: string, options?: FilePropertyBag);
}
