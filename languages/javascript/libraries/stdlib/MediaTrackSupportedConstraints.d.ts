/**
 * Options for media track supported. Returned by `MediaDevices.getSupportedConstraints()`. Supported fields include `aspectRatio`, `autoGainControl`, `backgroundBlur` and `channelCount`.
 */
declare class MediaTrackSupportedConstraints {

  /**
   * True when the browser recognizes the `aspectRatio` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  aspectRatio: boolean;

  /**
   * True when the browser recognizes the `autoGainControl` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  autoGainControl: boolean;

  /**
   * True when the browser recognizes the `backgroundBlur` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  backgroundBlur: boolean;

  /**
   * True when the browser recognizes the `channelCount` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  channelCount: boolean;

  /**
   * True when the browser recognizes the `deviceId` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  deviceId: boolean;

  /**
   * True when the browser recognizes the `displaySurface` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  displaySurface: boolean;

  /**
   * True when the browser recognizes the `echoCancellation` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  echoCancellation: boolean;

  /**
   * True when the browser recognizes the `facingMode` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  facingMode: boolean;

  /**
   * True when the browser recognizes the `frameRate` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  frameRate: boolean;

  /**
   * True when the browser recognizes the `groupId` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  groupId: boolean;

  /**
   * True when the browser recognizes the `height` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  height: boolean;

  /**
   * True when the browser recognizes the `noiseSuppression` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  noiseSuppression: boolean;

  /**
   * True when the browser recognizes the `sampleRate` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  sampleRate: boolean;

  /**
   * True when the browser recognizes the `sampleSize` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  sampleSize: boolean;

  /**
   * True when the browser recognizes the `width` constraint. Check `navigator.mediaDevices.getSupportedConstraints()` before requesting it.
   */
  width: boolean;
}
