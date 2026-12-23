/**
 * Media track capabilities interface. Returned by `InputDeviceInfo.getCapabilities()` and `MediaStreamTrack.getCapabilities()`.
 */
declare class MediaTrackCapabilities {

  /**
   * Supported aspect ratio values for the selected source. Inspect `track.getCapabilities().aspectRatio` before requesting a constraint.
   */
  aspectRatio: DoubleRange;

  /**
   * Supported auto gain control values for the selected source. Inspect `track.getCapabilities().autoGainControl` before requesting a constraint.
   */
  autoGainControl: boolean[];

  /**
   * Supported background blur values for the selected source. Inspect `track.getCapabilities().backgroundBlur` before requesting a constraint.
   */
  backgroundBlur: boolean[];

  /**
   * Supported channel count values for the selected source. Inspect `track.getCapabilities().channelCount` before requesting a constraint.
   */
  channelCount: ULongRange;

  /**
   * Supported device ID values for the selected source. Inspect `track.getCapabilities().deviceId` before requesting a constraint.
   */
  deviceId: string;

  /**
   * Supported display surface values for the selected source. Inspect `track.getCapabilities().displaySurface` before requesting a constraint.
   */
  displaySurface: string;

  /**
   * Supported echo cancellation values for the selected source. Inspect `track.getCapabilities().echoCancellation` before requesting a constraint.
   */
  echoCancellation: (boolean | string)[];

  /**
   * Supported facing mode values for the selected source. Inspect `track.getCapabilities().facingMode` before requesting a constraint.
   */
  facingMode: string[];

  /**
   * Supported frame rate values for the selected source. Inspect `track.getCapabilities().frameRate` before requesting a constraint.
   */
  frameRate: DoubleRange;

  /**
   * Supported group ID values for the selected source. Inspect `track.getCapabilities().groupId` before requesting a constraint.
   */
  groupId: string;

  /**
   * Supported height values for the selected source. Inspect `track.getCapabilities().height` before requesting a constraint.
   */
  height: ULongRange;

  /**
   * Supported noise suppression values for the selected source. Inspect `track.getCapabilities().noiseSuppression` before requesting a constraint.
   */
  noiseSuppression: boolean[];

  /**
   * Supported sample rate values for the selected source. Inspect `track.getCapabilities().sampleRate` before requesting a constraint.
   */
  sampleRate: ULongRange;

  /**
   * Supported sample size values for the selected source. Inspect `track.getCapabilities().sampleSize` before requesting a constraint.
   */
  sampleSize: ULongRange;

  /**
   * Supported width values for the selected source. Inspect `track.getCapabilities().width` before requesting a constraint.
   */
  width: ULongRange;
}
