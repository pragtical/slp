/**
 * The **`ImageDecoder`** interface of the WebCodecs API provides a way to unpack and decode encoded image data. Available only in secure contexts.
 */
declare class ImageDecoder {

  /**
   * The **`complete`** read-only property of the ImageDecoder interface returns true if encoded data has completed buffering.
   */
  complete: boolean;

  /**
   * The **`completed`** read-only property of the ImageDecoder interface returns a promise that resolves once encoded data has finished buffering.
   */
  completed: Promise<void>;

  /**
   * The **`tracks`** read-only property of the ImageDecoder interface returns a list of the tracks in the encoded image data.
   */
  tracks: ImageTrackList;

  /**
   * The **`type`** read-only property of the ImageDecoder interface reflects the MIME type configured during construction.
   */
  type: string;

  /**
   * The **`close()`** method of the ImageDecoder interface ends all pending work and releases system resources.
   */
  close(): void;

  /**
   * The **`decode()`** method of the ImageDecoder interface enqueues a control message to decode the frame of an image.
   */
  decode(options?: ImageDecodeOptions): Promise<ImageDecodeResult>;

  /**
   * The **`reset()`** method of the ImageDecoder interface aborts all pending decode() operations; rejecting all pending promises. All other state will be unchanged. Class methods can continue to be invoked after reset(). E.g., calling decode() after reset() is permitted.
   */
  reset(): void;

  /**
   * Prototype shared by instances of `ImageDecoder`. Use it to inspect the instance API.
   */
  static prototype: ImageDecoder;

  /**
   * Construct an instance with `new ImageDecoder(init)`.
   *
   * The **`ImageDecoder`** interface of the WebCodecs API provides a way to unpack and decode encoded image data. Available only in secure contexts.
   */
  constructor(init: ImageDecoderInit);

  /**
   * The **`ImageDecoder.isTypeSupported()`** static method checks if a given MIME type can be decoded by the user agent.
   */
  static isTypeSupported(type: string): Promise<boolean>;
}
