/**
 * The **`MediaError`** interface represents an error which occurred while handling media in an HTML media element based on HTMLMediaElement, such as <audio> or <video>.
 */
declare class MediaError {

  /**
   * The read-only property **`MediaError.code`** returns a numeric value which represents the kind of error that occurred on a media element. To get a text string with specific diagnostic information, see MediaError.message.
   */
  code: number;

  /**
   * The read-only property **`MediaError.message`** returns a human-readable string offering specific diagnostic details related to the error described by the MediaError object, or an empty string ("") if no diagnostic information can be determined or provided.
   */
  message: string;

  /**
   * Named value for err aborted on `MediaError`. Compare against `MediaError.MEDIA_ERR_ABORTED` to avoid depending on the numeric code.
   */
  MEDIA_ERR_ABORTED: 1;

  /**
   * Named value for err network on `MediaError`. Compare against `MediaError.MEDIA_ERR_NETWORK` to avoid depending on the numeric code.
   */
  MEDIA_ERR_NETWORK: 2;

  /**
   * Named value for err decode on `MediaError`. Compare against `MediaError.MEDIA_ERR_DECODE` to avoid depending on the numeric code.
   */
  MEDIA_ERR_DECODE: 3;

  /**
   * Named value for err src not supported on `MediaError`. Compare against `MediaError.MEDIA_ERR_SRC_NOT_SUPPORTED` to avoid depending on the numeric code.
   */
  MEDIA_ERR_SRC_NOT_SUPPORTED: 4;

  /**
   * Prototype shared by instances of `MediaError`. Use it to inspect the instance API.
   */
  static prototype: MediaError;

  /**
   * Construct an instance with `new MediaError()`.
   *
   * The **`MediaError`** interface represents an error which occurred while handling media in an HTML media element based on HTMLMediaElement, such as <audio> or <video>.
   */
  constructor();

  /**
   * Named value for err aborted on `MediaError`. Compare against `MediaError.MEDIA_ERR_ABORTED` to avoid depending on the numeric code.
   */
  static MEDIA_ERR_ABORTED: 1;

  /**
   * Named value for err network on `MediaError`. Compare against `MediaError.MEDIA_ERR_NETWORK` to avoid depending on the numeric code.
   */
  static MEDIA_ERR_NETWORK: 2;

  /**
   * Named value for err decode on `MediaError`. Compare against `MediaError.MEDIA_ERR_DECODE` to avoid depending on the numeric code.
   */
  static MEDIA_ERR_DECODE: 3;

  /**
   * Named value for err src not supported on `MediaError`. Compare against `MediaError.MEDIA_ERR_SRC_NOT_SUPPORTED` to avoid depending on the numeric code.
   */
  static MEDIA_ERR_SRC_NOT_SUPPORTED: 4;
}
