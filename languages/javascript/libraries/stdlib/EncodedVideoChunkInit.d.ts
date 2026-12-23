/**
 * Pass an options object to `new EncodedVideoChunk()`. Include `data`, `timestamp` and `type`.
 */
declare class EncodedVideoChunkInit {

  /**
   * An `ArrayBuffer`, a `TypedArray`, or a `DataView` containing the video data.
   */
  data: AllowSharedBufferSource;

  /**
   * An integer representing the length of the video in microseconds.
   */
  duration: number;

  /**
   * An integer representing the timestamp of the video in microseconds.
   */
  timestamp: number;

  /**
   * Set the initial `type` value for `EncodedVideoChunk`. The `type` read-only property of the `EncodedVideoChunk` interface returns a value indicating whether the video chunk is a key chunk, which does not rely on other frames for decoding.
   */
  type: EncodedVideoChunkType;
}
