/**
 * The **`MediaStreamTrackEvent`** interface of the Media Capture and Streams API represents events which indicate that a MediaStream has had tracks added to or removed from the stream through calls to Media Capture and Streams API methods. These events are sent to the stream when these changes occur.
 */
declare class MediaStreamTrackEvent extends Event {

  /**
   * The **`track`** read-only property of the MediaStreamTrackEvent interface returns the MediaStreamTrack associated with this event.
   */
  track: MediaStreamTrack;

  /**
   * Prototype shared by instances of `MediaStreamTrackEvent`. Use it to inspect the instance API.
   */
  static prototype: MediaStreamTrackEvent;

  /**
   * Construct an instance with `new MediaStreamTrackEvent(type, eventInitDict)`.
   *
   * The **`MediaStreamTrackEvent`** interface of the Media Capture and Streams API represents events which indicate that a MediaStream has had tracks added to or removed from the stream through calls to Media Capture and Streams API methods. These events are sent to the stream when these changes occur.
   */
  constructor(type: string, eventInitDict: MediaStreamTrackEventInit);
}
