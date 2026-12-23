/**
 * The **`AudioData`** interface of the WebCodecs API represents an audio sample.
 */
declare class AudioData {

  /**
   * The **`duration`** read-only property of the AudioData interface returns the duration in microseconds of this AudioData object.
   */
  duration: number;

  /**
   * The **`format`** read-only property of the AudioData interface returns the sample format of the AudioData object.
   */
  format: AudioSampleFormat | null;

  /**
   * The **`numberOfChannels`** read-only property of the AudioData interface returns the number of channels in the AudioData object.
   */
  numberOfChannels: number;

  /**
   * The **`numberOfFrames`** read-only property of the AudioData interface returns the number of frames in the AudioData object.
   */
  numberOfFrames: number;

  /**
   * The **`sampleRate`** read-only property of the AudioData interface returns the sample rate in Hz.
   */
  sampleRate: number;

  /**
   * The **`timestamp`** read-only property of the AudioData interface returns the timestamp of this AudioData object.
   */
  timestamp: number;

  /**
   * The **`allocationSize()`** method of the AudioData interface returns the size in bytes required to hold the current sample as filtered by options passed into the method.
   */
  allocationSize(options: AudioDataCopyToOptions): number;

  /**
   * The **`clone()`** method of the AudioData interface creates a new AudioData object with reference to the same media resource as the original.
   */
  clone(): AudioData;

  /**
   * The **`close()`** method of the AudioData interface clears all states and releases the reference to the media resource.
   */
  close(): void;

  /**
   * The **`copyTo()`** method of the AudioData interface copies a plane of an AudioData object to a destination buffer.
   */
  copyTo(destination: AllowSharedBufferSource, options: AudioDataCopyToOptions): void;

  /**
   * Prototype shared by instances of `AudioData`. Use it to inspect the instance API.
   */
  static prototype: AudioData;

  /**
   * Construct an instance with `new AudioData(init)`.
   *
   * The **`AudioData`** interface of the WebCodecs API represents an audio sample.
   */
  constructor(init: AudioDataInit);
}
