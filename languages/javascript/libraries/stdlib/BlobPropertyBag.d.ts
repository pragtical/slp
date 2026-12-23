/**
 * Blob property bag interface. Members include `endings` and `type`.
 */
declare class BlobPropertyBag {

  /**
   * How to interpret newline characters (`\n`) within the contents, if
   */
  endings: EndingType;

  /**
   * Optional type for `BlobPropertyBag`. Supply the field as `type: string`.
   */
  type: string;
}
