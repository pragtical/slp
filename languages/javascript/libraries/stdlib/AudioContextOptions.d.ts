/**
 * Options for audio context. Supported fields include `latencyHint` and `sampleRate`.
 */
declare class AudioContextOptions {

  /**
   * Hints at the latency the browser should adopt for the type of playback the context will be used for. The user agent may or may not choose to meet this request;
   */
  latencyHint: AudioContextLatencyCategory | number;

  /**
   * A float indicating the sample rate to use for the new context, which can range from 3000 to 768000 Hz, inclusive. The most common rate is 44100Hz, which is the sample rate used by CD audio. If the `sampleRate` property is not included in the options, or the options are not specified when creating the audio context, the new context's output device's preferred sample rate is used by default.
   */
  sampleRate: number;
}
