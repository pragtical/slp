/**
 * The **`TrackEvent`** interface of the HTML DOM API is used for events which represent changes to a set of available tracks on an HTML media element; these events are addtrack and removetrack.
 */
declare class TrackEvent extends Event {

  /**
   * The read-only **`track`** property of the TrackEvent interface specifies the media track object to which the event applies.
   */
  track: TextTrack | null;

  /**
   * Prototype shared by instances of `TrackEvent`. Use it to inspect the instance API.
   */
  static prototype: TrackEvent;

  /**
   * Construct an instance with `new TrackEvent(type, eventInitDict)`.
   *
   * The **`TrackEvent`** interface of the HTML DOM API is used for events which represent changes to a set of available tracks on an HTML media element; these events are addtrack and removetrack.
   */
  constructor(type: string, eventInitDict?: TrackEventInit);
}
