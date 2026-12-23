/**
 * Text encoder encode into result interface. Returned by `TextEncoder.encodeInto()`.
 */
declare class TextEncoderEncodeIntoResult {

  /**
   * Read reported in `TextEncoderEncodeIntoResult`. Read it as `number`.
   */
  read: number;

  /**
   * The number of bytes modified in the destination `Uint8Array`.
   */
  written: number;
}
