/**
 * The **`TextTrack`** interface of the WebVTT API represents a text track associated with a media element.
 */
declare class TextTrack extends EventTarget {

  /**
   * The **`activeCues`** read-only property of the TextTrack interface returns a TextTrackCueList object listing the currently active cues.
   */
  activeCues: TextTrackCueList | null;

  /**
   * The **`cues`** read-only property of the TextTrack interface returns a TextTrackCueList object containing all of the track's cues.
   */
  cues: TextTrackCueList | null;

  /**
   * The **`id`** read-only property of the TextTrack interface returns the ID of the track if it has one.
   */
  id: string;

  /**
   * The **`inBandMetadataTrackDispatchType`** read-only property of the TextTrack interface returns the text track's in-band metadata dispatch type of the text track represented by the TextTrack object.
   */
  inBandMetadataTrackDispatchType: string;

  /**
   * The **`kind`** read-only property of the TextTrack interface returns the kind of text track this object represents. This decides how the track will be handled by a user agent.
   */
  kind: TextTrackKind;

  /**
   * The **`label`** read-only property of the TextTrack interface returns a human-readable label for the text track, if it is available.
   */
  label: string;

  /**
   * The **`language`** read-only property of the TextTrack interface returns the language of the text track.
   */
  language: string;

  /**
   * The TextTrack interface's **`mode`** property is a string specifying and controlling the text track's mode: disabled, hidden, or showing. You can read this value to determine the current mode, and you can change this value to switch modes.
   */
  mode: TextTrackMode;

  /**
   * Assign a callback for the `cuechange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/TextTrack/cuechange_event)
   */
  oncuechange: ((this: TextTrack, ev: Event) => any) | null;

  /**
   * The **`addCue()`** method of the TextTrack interface adds a new cue to the list of cues.
   */
  addCue(cue: TextTrackCue): void;

  /**
   * The **`removeCue()`** method of the TextTrack interface removes a cue from the list of cues.
   */
  removeCue(cue: TextTrackCue): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: TextTrack, ev: TextTrackEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: TextTrack, ev: TextTrackEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `TextTrack`. Use it to inspect the instance API.
   */
  static prototype: TextTrack;

  /**
   * Construct an instance with `new TextTrack()`.
   *
   * The **`TextTrack`** interface of the WebVTT API represents a text track associated with a media element.
   */
  constructor();
}
