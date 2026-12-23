/**
 * The **`MimeType`** interface provides contains information about a MIME type associated with a particular plugin. Navigator.mimeTypes returns an array of this object.
 */
declare class MimeType {

  /**
   * Returns the MIME type's description.
   */
  description: string;

  /**
   * Returns the Plugin object that implements this MIME type.
   */
  enabledPlugin: Plugin;

  /**
   * Returns the MIME type's typical file extensions, in a comma-separated list.
   */
  suffixes: string;

  /**
   * Returns the MIME type.
   */
  type: string;

  /**
   * Prototype shared by instances of `MimeType`. Use it to inspect the instance API.
   */
  static prototype: MimeType;

  /**
   * Construct an instance with `new MimeType()`.
   *
   * The **`MimeType`** interface provides contains information about a MIME type associated with a particular plugin. Navigator.mimeTypes returns an array of this object.
   */
  constructor();
}
