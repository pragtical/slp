/**
 * Media track constraint set interface. Members include `aspectRatio`, `autoGainControl`, `backgroundBlur` and `channelCount`.
 */
declare class MediaTrackConstraintSet {

  /**
   * Requested aspect ratio for `getUserMedia()` or `applyConstraints()`. Supply a range with `min` and `max`, or a preferred value with `ideal`.
   */
  aspectRatio: ConstrainDouble;

  /**
   * Requested auto gain control for `getUserMedia()` or `applyConstraints()`. Use `exact` for a required value and `ideal` for a preference.
   */
  autoGainControl: ConstrainBoolean;

  /**
   * Requested background blur for `getUserMedia()` or `applyConstraints()`. Use `exact` for a required value and `ideal` for a preference.
   */
  backgroundBlur: ConstrainBoolean;

  /**
   * Requested channel count for `getUserMedia()` or `applyConstraints()`. Supply a range with `min` and `max`, or a preferred value with `ideal`.
   */
  channelCount: ConstrainULong;

  /**
   * Requested device ID for `getUserMedia()` or `applyConstraints()`. Use `exact` for a required value and `ideal` for a preference.
   */
  deviceId: ConstrainDOMString;

  /**
   * Requested display surface for `getUserMedia()` or `applyConstraints()`. Use `exact` for a required value and `ideal` for a preference.
   */
  displaySurface: ConstrainDOMString;

  /**
   * Requested echo cancellation for `getUserMedia()` or `applyConstraints()`. Use `exact` for a required value and `ideal` for a preference.
   */
  echoCancellation: ConstrainBooleanOrDOMString;

  /**
   * Requested facing mode for `getUserMedia()` or `applyConstraints()`. Use `exact` for a required value and `ideal` for a preference.
   */
  facingMode: ConstrainDOMString;

  /**
   * Requested frame rate for `getUserMedia()` or `applyConstraints()`. Supply a range with `min` and `max`, or a preferred value with `ideal`.
   */
  frameRate: ConstrainDouble;

  /**
   * Requested group ID for `getUserMedia()` or `applyConstraints()`. Use `exact` for a required value and `ideal` for a preference.
   */
  groupId: ConstrainDOMString;

  /**
   * Requested height for `getUserMedia()` or `applyConstraints()`. Supply a range with `min` and `max`, or a preferred value with `ideal`.
   */
  height: ConstrainULong;

  /**
   * Requested noise suppression for `getUserMedia()` or `applyConstraints()`. Use `exact` for a required value and `ideal` for a preference.
   */
  noiseSuppression: ConstrainBoolean;

  /**
   * Requested sample rate for `getUserMedia()` or `applyConstraints()`. Supply a range with `min` and `max`, or a preferred value with `ideal`.
   */
  sampleRate: ConstrainULong;

  /**
   * Requested sample size for `getUserMedia()` or `applyConstraints()`. Supply a range with `min` and `max`, or a preferred value with `ideal`.
   */
  sampleSize: ConstrainULong;

  /**
   * Requested width for `getUserMedia()` or `applyConstraints()`. Supply a range with `min` and `max`, or a preferred value with `ideal`.
   */
  width: ConstrainULong;
}
