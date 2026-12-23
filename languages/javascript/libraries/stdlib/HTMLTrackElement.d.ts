/**
 * The **`HTMLTrackElement`** interface represents an HTML <track> element within the DOM. This element can be used as a child of either <audio> or <video> to specify a text track containing information such as closed captions or subtitles.
 */
declare class HTMLTrackElement extends HTMLElement {

  /**
   * The **`default`** property of the HTMLTrackElement interface represents whether the track will be enabled if the user's preferences do not indicate that another track would be more appropriate. It reflects the <track> element's boolean default attribute, returning true if present and false otherwise.
   */
  default: boolean;

  /**
   * The **`kind`** property of the HTMLTrackElement interface represents the type of track, or how the text track is meant to be used. It reflects the <track> element's enumerated kind attribute.
   */
  kind: string;

  /**
   * The **`label`** property of the HTMLTrackElement represents the user-readable title displayed when listing subtitle, caption, and audio descriptions for a track. It reflects the <track> element's label attribute.
   */
  label: string;

  /**
   * The **`readyState`** read-only property of the HTMLTrackElement interface returns a number representing the <track> element's text track readiness state:
   */
  readyState: number;

  /**
   * The **`src`** property of the HTMLTrackElement interface reflects the value of the <track> element's src attribute, which indicates the URL of the text track's data.
   */
  src: string;

  /**
   * The **`srclang`** property of the HTMLTrackElement interface reflects the value of the <track> element's srclang attribute or the empty string if not defined.
   */
  srclang: string;

  /**
   * The **`track`** read-only property of the HTMLTrackElement interface returns a TextTrack object corresponding to the text track of the <track> element.
   */
  track: TextTrack;

  /**
   * Named value for none on `HTMLTrackElement`. Compare against `HTMLTrackElement.NONE` to avoid depending on the numeric code.
   */
  NONE: 0;

  /**
   * Named value for loading on `HTMLTrackElement`. Compare against `HTMLTrackElement.LOADING` to avoid depending on the numeric code.
   */
  LOADING: 1;

  /**
   * Named value for loaded on `HTMLTrackElement`. Compare against `HTMLTrackElement.LOADED` to avoid depending on the numeric code.
   */
  LOADED: 2;

  /**
   * Named value for error on `HTMLTrackElement`. Compare against `HTMLTrackElement.ERROR` to avoid depending on the numeric code.
   */
  ERROR: 3;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLTrackElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLTrackElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLTrackElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLTrackElement;

  /**
   * Construct an instance with `new HTMLTrackElement()`.
   *
   * The **`HTMLTrackElement`** interface represents an HTML <track> element within the DOM. This element can be used as a child of either <audio> or <video> to specify a text track containing information such as closed captions or subtitles.
   */
  constructor();

  /**
   * Named value for none on `HTMLTrackElement`. Compare against `HTMLTrackElement.NONE` to avoid depending on the numeric code.
   */
  static NONE: 0;

  /**
   * Named value for loading on `HTMLTrackElement`. Compare against `HTMLTrackElement.LOADING` to avoid depending on the numeric code.
   */
  static LOADING: 1;

  /**
   * Named value for loaded on `HTMLTrackElement`. Compare against `HTMLTrackElement.LOADED` to avoid depending on the numeric code.
   */
  static LOADED: 2;

  /**
   * Named value for error on `HTMLTrackElement`. Compare against `HTMLTrackElement.ERROR` to avoid depending on the numeric code.
   */
  static ERROR: 3;
}
