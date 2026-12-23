/**
 * Options for audio buffer source. Supported fields include `buffer`, `detune`, `loop` and `loopEnd`.
 */
declare class AudioBufferSourceOptions {

  /**
   * An instance of `AudioBuffer` to be played.
   */
  buffer: AudioBuffer | null;

  /**
   * A value in cents to modulate the speed of audio stream rendering. Its nominal range is (-∞ to +∞). The default is `0`.
   */
  detune: number;

  /**
   * Optional loop for `AudioBufferSourceOptions`. Supply the field as `loop: boolean`.
   */
  loop: boolean;

  /**
   * An optional value, in seconds, where looping should end if
   */
  loopEnd: number;

  /**
   * An optional value in seconds, where looping should begin
   */
  loopStart: number;

  /**
   * The speed at which to render the audio stream. Its
   */
  playbackRate: number;
}
