/**
 * The **`MediaSource`** interface of the Media Source Extensions API represents a source of media data for an HTMLMediaElement object. A MediaSource object can be attached to a HTMLMediaElement to be played in the user agent.
 */
declare class MediaSource extends EventTarget {

  /**
   * The **`activeSourceBuffers`** read-only property of the MediaSource interface returns a SourceBufferList object containing a subset of the SourceBuffer objects contained within sourceBuffers — the list of objects providing the selected video track, enabled audio tracks, and shown/hidden text tracks.
   */
  activeSourceBuffers: SourceBufferList;

  /**
   * The **`duration`** property of the MediaSource interface gets and sets the duration of the current media being presented.
   */
  duration: number;

  /**
   * Assign a callback for the `sourceclose` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaSource/sourceclose_event)
   */
  onsourceclose: ((this: MediaSource, ev: Event) => any) | null;

  /**
   * Assign a callback for the `sourceended` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaSource/sourceended_event)
   */
  onsourceended: ((this: MediaSource, ev: Event) => any) | null;

  /**
   * Assign a callback for the `sourceopen` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaSource/sourceopen_event)
   */
  onsourceopen: ((this: MediaSource, ev: Event) => any) | null;

  /**
   * The **`readyState`** read-only property of the MediaSource interface returns an enum representing the state of the current MediaSource. The three possible values are:
   */
  readyState: ReadyState;

  /**
   * The **`sourceBuffers`** read-only property of the MediaSource interface returns a SourceBufferList object containing the list of SourceBuffer objects associated with this MediaSource.
   */
  sourceBuffers: SourceBufferList;

  /**
   * The **`addSourceBuffer()`** method of the MediaSource interface creates a new SourceBuffer of the given MIME type and adds it to the MediaSource's sourceBuffers list. The new SourceBuffer is also returned.
   */
  addSourceBuffer(type: string): SourceBuffer;

  /**
   * The **`clearLiveSeekableRange()`** method of the MediaSource interface clears a seekable range previously set with a call to setLiveSeekableRange().
   */
  clearLiveSeekableRange(): void;

  /**
   * The **`endOfStream()`** method of the MediaSource interface signals the end of the stream.
   */
  endOfStream(error?: EndOfStreamError): void;

  /**
   * The **`removeSourceBuffer()`** method of the MediaSource interface removes the given SourceBuffer from the SourceBufferList associated with this MediaSource object.
   */
  removeSourceBuffer(sourceBuffer: SourceBuffer): void;

  /**
   * The **`setLiveSeekableRange()`** method of the MediaSource interface sets the range that the user can seek to in the media element.
   */
  setLiveSeekableRange(start: number, end: number): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: MediaSource, ev: MediaSourceEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: MediaSource, ev: MediaSourceEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `MediaSource`. Use it to inspect the instance API.
   */
  static prototype: MediaSource;

  /**
   * Construct an instance with `new MediaSource()`.
   *
   * The **`MediaSource`** interface of the Media Source Extensions API represents a source of media data for an HTMLMediaElement object. A MediaSource object can be attached to a HTMLMediaElement to be played in the user agent.
   */
  constructor();

  /**
   * The **`canConstructInDedicatedWorker`** static property of the MediaSource interface returns true if MediaSource worker support is implemented, providing a low-latency feature detection mechanism.
   */
  static canConstructInDedicatedWorker: boolean;

  /**
   * The **`MediaSource.isTypeSupported()`** static method returns a boolean value which is true if the given MIME type and (optional) codec are likely to be supported by the current user agent.
   */
  static isTypeSupported(type: string): boolean;
}
