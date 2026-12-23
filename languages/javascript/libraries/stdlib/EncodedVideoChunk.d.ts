/**
 * The **`EncodedVideoChunk`** interface of the WebCodecs API represents a chunk of encoded video data.
 */
declare class EncodedVideoChunk {

  /**
   * The **`byteLength`** read-only property of the EncodedVideoChunk interface returns the length in bytes of the encoded video data.
   */
  byteLength: number;

  /**
   * The **`duration`** read-only property of the EncodedVideoChunk interface returns an integer indicating the duration of the video in microseconds.
   */
  duration: number | null;

  /**
   * The **`timestamp`** read-only property of the EncodedVideoChunk interface returns an integer indicating the timestamp of the video in microseconds.
   */
  timestamp: number;

  /**
   * The **`type`** read-only property of the EncodedVideoChunk interface returns a value indicating whether the video chunk is a key chunk, which does not rely on other frames for decoding.
   */
  type: EncodedVideoChunkType;

  /**
   * The **`copyTo()`** method of the EncodedVideoChunk interface copies the encoded chunk of video data.
   */
  copyTo(destination: AllowSharedBufferSource): void;

  /**
   * Prototype shared by instances of `EncodedVideoChunk`. Use it to inspect the instance API.
   */
  static prototype: EncodedVideoChunk;

  /**
   * Construct an instance with `new EncodedVideoChunk(init)`.
   *
   * The **`EncodedVideoChunk`** interface of the WebCodecs API represents a chunk of encoded video data.
   */
  constructor(init: EncodedVideoChunkInit);
}
