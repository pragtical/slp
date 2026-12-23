/**
 * The **`TextTrackCue`** interface of the WebVTT API is the abstract base class for the various derived cue types, such as VTTCue and DataCue; you will work with these derived types rather than the base class.
 */
declare class TextTrackCue extends EventTarget {

  /**
   * The **`endTime`** property of the TextTrackCue interface returns and sets the end time of the cue.
   */
  endTime: number;

  /**
   * The **`id`** property of the TextTrackCue interface returns and sets the identifier for this cue.
   */
  id: string;

  /**
   * Assign a callback for the `enter` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/TextTrackCue/enter_event)
   */
  onenter: ((this: TextTrackCue, ev: Event) => any) | null;

  /**
   * Assign a callback for the `exit` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/TextTrackCue/exit_event)
   */
  onexit: ((this: TextTrackCue, ev: Event) => any) | null;

  /**
   * The **`pauseOnExit`** property of the TextTrackCue interface returns or sets the flag indicating whether playback of the media should pause when the end of the range to which this cue applies is reached.
   */
  pauseOnExit: boolean;

  /**
   * The **`startTime`** property of the TextTrackCue interface returns and sets the start time of the cue.
   */
  startTime: number;

  /**
   * The **`track`** read-only property of the TextTrackCue interface returns the TextTrack object that this cue belongs to.
   */
  track: TextTrack | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: TextTrackCue, ev: TextTrackCueEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: TextTrackCue, ev: TextTrackCueEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `TextTrackCue`. Use it to inspect the instance API.
   */
  static prototype: TextTrackCue;

  /**
   * Construct an instance with `new TextTrackCue()`.
   *
   * The **`TextTrackCue`** interface of the WebVTT API is the abstract base class for the various derived cue types, such as VTTCue and DataCue; you will work with these derived types rather than the base class.
   */
  constructor();
}
