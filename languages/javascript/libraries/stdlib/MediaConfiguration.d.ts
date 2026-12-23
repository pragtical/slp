/**
 * Options for media. Supported fields include `audio` and `video`.
 */
declare class MediaConfiguration {

  /**
   * A boolean or a `MediaTrackConstraints` instance; the default value is `false`.
   */
  audio: AudioConfiguration;

  /**
   * A boolean or a `MediaTrackConstraints` instance; the default value is `true`.
   */
  video: VideoConfiguration;
}
