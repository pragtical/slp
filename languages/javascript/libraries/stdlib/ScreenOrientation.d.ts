/**
 * The **`ScreenOrientation`** interface of the Screen Orientation API provides information about the current orientation of the document.
 */
declare class ScreenOrientation extends EventTarget {

  /**
   * The **`angle`** read-only property of the ScreenOrientation interface returns the document's current orientation angle.
   */
  angle: number;

  /**
   * Assign a callback for the `change` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/ScreenOrientation/change_event)
   */
  onchange: ((this: ScreenOrientation, ev: Event) => any) | null;

  /**
   * The **`type`** read-only property of the ScreenOrientation interface returns the document's current orientation type, one of portrait-primary, portrait-secondary, landscape-primary, or landscape-secondary.
   */
  type: OrientationType;

  /**
   * The **`lock()`** method of the ScreenOrientation interface locks the orientation of the containing document to the specified orientation.
   */
  lock(orientation: OrientationLockType): Promise<void>;

  /**
   * The **`unlock()`** method of the ScreenOrientation interface unlocks the orientation of the containing document, effectively locking it to the default screen orientation.
   */
  unlock(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: ScreenOrientation, ev: ScreenOrientationEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: ScreenOrientation, ev: ScreenOrientationEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `ScreenOrientation`. Use it to inspect the instance API.
   */
  static prototype: ScreenOrientation;

  /**
   * Construct an instance with `new ScreenOrientation()`.
   *
   * The **`ScreenOrientation`** interface of the Screen Orientation API provides information about the current orientation of the document.
   */
  constructor();
}
