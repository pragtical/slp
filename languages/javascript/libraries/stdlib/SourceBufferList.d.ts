/**
 * The **`SourceBufferList`** interface represents a simple container list for multiple SourceBuffer objects.
 */
declare class SourceBufferList extends EventTarget {

  /**
   * The **`length`** read-only property of the SourceBufferList interface returns the number of SourceBuffer objects in the list.
   */
  length: number;

  /**
   * Assign a callback for the `addsourcebuffer` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onaddsourcebuffer: ((this: SourceBufferList, ev: Event) => any) | null;

  /**
   * Assign a callback for the `removesourcebuffer` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onremovesourcebuffer: ((this: SourceBufferList, ev: Event) => any) | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SourceBufferList, ev: SourceBufferListEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SourceBufferList, ev: SourceBufferListEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SourceBufferList`. Use it to inspect the instance API.
   */
  static prototype: SourceBufferList;

  /**
   * Construct an instance with `new SourceBufferList()`.
   *
   * The **`SourceBufferList`** interface represents a simple container list for multiple SourceBuffer objects.
   */
  constructor();
}
