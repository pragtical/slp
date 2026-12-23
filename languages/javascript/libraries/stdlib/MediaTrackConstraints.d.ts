/**
 * The `MediaTrackConstraints` dictionary is used to describe a set of media capabilities and the value or values each can take on.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/MediaTrackConstraints)
 */
declare class MediaTrackConstraints extends MediaTrackConstraintSet {

  /**
   * Optional advanced for `MediaTrackConstraints`. Pass to `MediaStreamTrack.applyConstraints()`.
   */
  advanced: MediaTrackConstraintSet[];
}
