/**
 * Options for audio. Include `contentType`.
 */
declare class AudioConfiguration {

  /**
   * An integer representing the bitrate.
   */
  bitrate: number;

  /**
   * Optional channels for `AudioConfiguration`. Supply the field as `channels: string`.
   */
  channels: string;

  /**
   * Required content type for `AudioConfiguration`. Supply the field as `contentType: string`.
   */
  contentType: string;

  /**
   * The number of audio samples making up one second of the audio file.
   */
  samplerate: number;

  /**
   * Optional spatial rendering for `AudioConfiguration`. Supply the field as `spatialRendering: boolean`.
   */
  spatialRendering: boolean;
}
