/**
 * Options for audio buffer. Include `length` and `sampleRate`.
 */
declare class AudioBufferOptions {

  /**
   * The size of the audio buffer in sample-frames. To determine
   */
  length: number;

  /**
   * The number of channels for the buffer. The
   */
  numberOfChannels: number;

  /**
   * The sample rate in Hz for the buffer. User agents are required to support sample rates from 3,000 Hz to 768,000 Hz, inclusive.
   */
  sampleRate: number;
}
