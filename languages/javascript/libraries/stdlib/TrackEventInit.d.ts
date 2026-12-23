/**
 * Pass an options object to `new TrackEvent()`. Supported fields include `track`.
 */
declare class TrackEventInit extends EventInit {

  /**
   * The track to which the event refers; this is `null` by default, but
   */
  track: TextTrack | null;
}
