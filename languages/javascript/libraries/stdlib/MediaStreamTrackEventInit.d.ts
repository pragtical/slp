/**
 * Pass an options object to `new MediaStreamTrackEvent()`. Include `track`.
 */
declare class MediaStreamTrackEventInit extends EventInit {

  /**
   * A `MediaStreamTrack` object representing the track which was added to or removed from the stream.
   */
  track: MediaStreamTrack;
}
