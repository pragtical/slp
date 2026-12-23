/**
 * The **`EncodedAudioChunk`** interface of the WebCodecs API represents a chunk of encoded audio data.
 */
declare class EncodedAudioChunk {

  /**
   * The **`byteLength`** read-only property of the EncodedAudioChunk interface returns the length in bytes of the encoded audio data.
   */
  byteLength: number;

  /**
   * The **`duration`** read-only property of the EncodedAudioChunk interface returns an integer indicating the duration of the audio in microseconds.
   */
  duration: number | null;

  /**
   * The **`timestamp`** read-only property of the EncodedAudioChunk interface returns an integer indicating the timestamp of the audio in microseconds.
   */
  timestamp: number;

  /**
   * The **`type`** read-only property of the EncodedAudioChunk interface returns a value indicating whether the audio chunk is a key chunk, which does not relying on other frames for decoding.
   */
  type: EncodedAudioChunkType;

  /**
   * The **`copyTo()`** method of the EncodedAudioChunk interface copies the encoded chunk of audio data.
   */
  copyTo(destination: AllowSharedBufferSource): void;

  /**
   * Prototype shared by instances of `EncodedAudioChunk`. Use it to inspect the instance API.
   */
  static prototype: EncodedAudioChunk;

  /**
   * Construct an instance with `new EncodedAudioChunk(init)`.
   *
   * The **`EncodedAudioChunk`** interface of the WebCodecs API represents a chunk of encoded audio data.
   */
  constructor(init: EncodedAudioChunkInit);
}
