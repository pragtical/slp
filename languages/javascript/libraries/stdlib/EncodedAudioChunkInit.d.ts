/**
 * Pass an options object to `new EncodedAudioChunk()`. Include `data`, `timestamp` and `type`.
 */
declare class EncodedAudioChunkInit {

  /**
   * An `ArrayBuffer`, a `TypedArray`, or a `DataView` containing the audio data.
   */
  data: AllowSharedBufferSource;

  /**
   * An integer representing the length of the audio in microseconds.
   */
  duration: number;

  /**
   * An integer representing the timestamp of the audio in microseconds.
   */
  timestamp: number;

  /**
   * An array of `ArrayBuffer`s that `EncodedAudioChunk` will detach and take ownership of. If the array contains the `ArrayBuffer` backing `data`, `EncodedAudioChunk` will use that buffer directly instead of copying from it.
   */
  transfer: ArrayBuffer[];

  /**
   * Set the initial `type` value for `EncodedAudioChunk`. The `type` read-only property of the `EncodedAudioChunk` interface returns a value indicating whether the audio chunk is a key chunk, which does not relying on other frames for decoding.
   */
  type: EncodedAudioChunkType;
}
