/**
 * Options for display media stream. Pass to `MediaDevices.getDisplayMedia()`. Supported fields include `audio` and `video`.
 */
declare class DisplayMediaStreamOptions {

  /**
   * A boolean or a `MediaTrackConstraints` instance; the default value is `false`.
   */
  audio: boolean | MediaTrackConstraints;

  /**
   * A boolean or a `MediaTrackConstraints` instance; the default value is `true`.
   */
  video: boolean | MediaTrackConstraints;
}
