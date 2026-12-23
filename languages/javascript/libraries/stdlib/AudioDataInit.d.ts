/**
 * Pass an options object to `new AudioData()`. Include `data`, `format`, `numberOfChannels` and `numberOfFrames`.
 */
declare class AudioDataInit {

  /**
   * A typed array of the audio data for this sample.
   */
  data: BufferSource;

  /**
   * Set the initial `format` value for `AudioData`. The `format` read-only property of the `AudioData` interface returns the sample format of the `AudioData` object.
   */
  format: AudioSampleFormat;

  /**
   * An integer containing the number of channels in this sample.
   */
  numberOfChannels: number;

  /**
   * An integer containing the number of frames in this sample.
   */
  numberOfFrames: number;

  /**
   * A decimal containing the sample rate in Hz.
   */
  sampleRate: number;

  /**
   * An integer indicating the data's time in microseconds.
   */
  timestamp: number;

  /**
   * An array of `ArrayBuffer`s that `AudioData` will detach and take ownership of. If the array contains the `ArrayBuffer` backing `data`, `AudioData` will use that buffer directly instead of copying from it.
   */
  transfer: ArrayBuffer[];
}
