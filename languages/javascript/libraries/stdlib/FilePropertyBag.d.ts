/**
 * Extends `BlobPropertyBag` with file property bag behavior. Members include `lastModified`.
 */
declare class FilePropertyBag extends BlobPropertyBag {

  /**
   * A number representing the number of milliseconds
   */
  lastModified: number;
}
