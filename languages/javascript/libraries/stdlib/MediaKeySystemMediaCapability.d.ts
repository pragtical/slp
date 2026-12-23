/**
 * Media key system media capability interface. Members include `contentType`, `encryptionScheme` and `robustness`.
 */
declare class MediaKeySystemMediaCapability {

  /**
   * String containing a valid audio MIME type, and (optionally) a `codecs` parameter.
   */
  contentType: string;

  /**
   * The encryption scheme associated with the content type, such as `cenc`, `cbcs`, `cbcs-1-9`.
   */
  encryptionScheme: string | null;

  /**
   * The robustness level associated with the content type.
   */
  robustness: string;
}
