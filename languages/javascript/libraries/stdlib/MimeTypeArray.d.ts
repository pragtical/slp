/**
 * The **`MimeTypeArray`** interface returns an array of MimeType instances, each of which contains information about a supported browser plugins. This object is returned by the deprecated Navigator.mimeTypes property.
 */
declare class MimeTypeArray {

  /**
   * Required length for `MimeTypeArray`. Supply the field as `length: number`.
   */
  length: number;

  /**
   * Item on `MimeTypeArray`. Returns `MimeType | null`.
   */
  item(index: number): MimeType | null;

  /**
   * Named item on `MimeTypeArray`. Returns `MimeType | null`.
   */
  namedItem(name: string): MimeType | null;

  /**
   * Prototype shared by instances of `MimeTypeArray`. Use it to inspect the instance API.
   */
  static prototype: MimeTypeArray;

  /**
   * Construct an instance with `new MimeTypeArray()`.
   *
   * The **`MimeTypeArray`** interface returns an array of MimeType instances, each of which contains information about a supported browser plugins. This object is returned by the deprecated Navigator.mimeTypes property.
   */
  constructor();
}
