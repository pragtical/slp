/**
 * Media session action details interface. Members include `action`, `fastSeek`, `seekOffset` and `seekTime`.
 */
declare class MediaSessionActionDetails {

  /**
   * A string representing the action type. This property allows a single callback to handle multiple action types.
   */
  action: MediaSessionAction;

  /**
   * A `seekto` action may _optionally_ include this property, which is a Boolean value indicating whether or not to perform a "fast" seek.
   */
  fastSeek: boolean;

  /**
   * If the `action` is either `seekforward` or `seekbackward` and this property is present, it is a floating point value which indicates the number of seconds to move the play position forward or backward.
   */
  seekOffset: number;

  /**
   * If the `action` is `seekto`, this property must be present and must be a floating-point value indicating the absolute time within the media to move the playback position to, where 0 indicates the beginning of the media. This property is not present for other action types.
   */
  seekTime: number;
}
