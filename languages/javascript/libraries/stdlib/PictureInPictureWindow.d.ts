/**
 * The **`PictureInPictureWindow`** interface represents an object able to programmatically obtain the width and height and resize event of the floating video window.
 */
declare class PictureInPictureWindow extends EventTarget {

  /**
   * The read-only **`height`** property of the PictureInPictureWindow interface returns the height of the floating video window in pixels.
   */
  height: number;

  /**
   * Assign a callback for the `resize` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/PictureInPictureWindow/resize_event)
   */
  onresize: ((this: PictureInPictureWindow, ev: Event) => any) | null;

  /**
   * The read-only **`width`** property of the PictureInPictureWindow interface returns the width of the floating video window in pixels.
   */
  width: number;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: PictureInPictureWindow, ev: PictureInPictureWindowEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: PictureInPictureWindow, ev: PictureInPictureWindowEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `PictureInPictureWindow`. Use it to inspect the instance API.
   */
  static prototype: PictureInPictureWindow;

  /**
   * Construct an instance with `new PictureInPictureWindow()`.
   *
   * The **`PictureInPictureWindow`** interface represents an object able to programmatically obtain the width and height and resize event of the floating video window.
   */
  constructor();
}
