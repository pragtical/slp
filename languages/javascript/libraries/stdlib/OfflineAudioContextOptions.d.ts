/**
 * Options for offline audio context. Include `length` and `sampleRate`.
 */
declare class OfflineAudioContextOptions {

  /**
   * An integer specifying the size of the buffer to create for the audio context, in sample frames, where one sample frame is a unit that can contain a single sample of
   */
  length: number;

  /**
   * An integer specifying the number of channels the resulting `AudioBuffer` should have. This can range from 1 up to the maximum number of channels the implementation supports, inclusive, which is 32 for both Chrome and Firefox. The spec requires browsers to support at least 32.
   */
  numberOfChannels: number;

  /**
   * The sample rate of the linear audio data in sample frames per second, which can range from 3000 to 768000 Hz, inclusive. The most common rate is 44100Hz, which is the sample rate used by CD audio.
   */
  sampleRate: number;
}
