/**
 * The **`MediaStream`** interface of the Media Capture and Streams API represents a stream of media content. A stream consists of several tracks, such as video or audio tracks. Each track is specified as an instance of MediaStreamTrack.
 */
declare class MediaStream extends EventTarget {

  /**
   * The **`active`** read-only property of the MediaStream interface returns a Boolean value which is true if the stream is currently active; otherwise, it returns false. A stream is considered active if at least one of its MediaStreamTracks does not have its property MediaStreamTrack.readyState set to ended. Once every track has ended, the stream's active property becomes false.
   */
  active: boolean;

  /**
   * The **`id`** read-only property of the MediaStream interface is a string containing 36 characters denoting a unique identifier (GUID) for the object.
   */
  id: string;

  /**
   * Assign a callback for the `addtrack` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaStream/addtrack_event)
   */
  onaddtrack: ((this: MediaStream, ev: MediaStreamTrackEvent) => any) | null;

  /**
   * Assign a callback for the `removetrack` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaStream/removetrack_event)
   */
  onremovetrack: ((this: MediaStream, ev: MediaStreamTrackEvent) => any) | null;

  /**
   * The **`addTrack()`** method of the MediaStream interface adds a new track to the stream. The track is specified as a parameter of type MediaStreamTrack.
   */
  addTrack(track: MediaStreamTrack): void;

  /**
   * The **`clone()`** method of the MediaStream interface creates a duplicate of the MediaStream. This new MediaStream object has a new unique id and contains clones of every MediaStreamTrack contained by the MediaStream on which clone() was called.
   */
  clone(): MediaStream;

  /**
   * The **`getAudioTracks()`** method of the MediaStream interface returns a sequence that represents all the MediaStreamTrack objects in this stream's track set where MediaStreamTrack.kind is audio.
   */
  getAudioTracks(): MediaStreamTrack[];

  /**
   * The **`getTrackById()`** method of the MediaStream interface returns a MediaStreamTrack object representing the track with the specified ID string. If there is no track with the specified ID, this method returns null.
   */
  getTrackById(trackId: string): MediaStreamTrack | null;

  /**
   * The **`getTracks()`** method of the MediaStream interface returns a sequence that represents all the MediaStreamTrack objects in this stream's track set, regardless of MediaStreamTrack.kind.
   */
  getTracks(): MediaStreamTrack[];

  /**
   * The **`getVideoTracks()`** method of the MediaStream interface returns a sequence of MediaStreamTrack objects representing the video tracks in this stream.
   */
  getVideoTracks(): MediaStreamTrack[];

  /**
   * The **`removeTrack()`** method of the MediaStream interface removes a MediaStreamTrack from a stream.
   */
  removeTrack(track: MediaStreamTrack): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: MediaStream, ev: MediaStreamEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: MediaStream, ev: MediaStreamEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `MediaStream`. Use it to inspect the instance API.
   */
  static prototype: MediaStream;

  /**
   * Construct an instance with `new MediaStream()`.
   *
   * The **`MediaStream`** interface of the Media Capture and Streams API represents a stream of media content. A stream consists of several tracks, such as video or audio tracks. Each track is specified as an instance of MediaStreamTrack.
   */
  constructor();

  /**
   * Construct an instance with `new MediaStream(stream)`.
   *
   * The **`MediaStream`** interface of the Media Capture and Streams API represents a stream of media content. A stream consists of several tracks, such as video or audio tracks. Each track is specified as an instance of MediaStreamTrack.
   */
  constructor(stream: MediaStream);

  /**
   * Construct an instance with `new MediaStream(tracks)`.
   *
   * The **`MediaStream`** interface of the Media Capture and Streams API represents a stream of media content. A stream consists of several tracks, such as video or audio tracks. Each track is specified as an instance of MediaStreamTrack.
   */
  constructor(tracks: MediaStreamTrack[]);
}
