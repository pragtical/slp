/**
 * The **`MIDIInput`** interface of the Web MIDI API receives messages from a MIDI input port. Available only in secure contexts.
 */
declare class MIDIInput extends MIDIPort {

  /**
   * Assign a callback for the `midimessage` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MIDIInput/midimessage_event)
   */
  onmidimessage: ((this: MIDIInput, ev: MIDIMessageEvent) => any) | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: MIDIInput, ev: MIDIInputEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: MIDIInput, ev: MIDIInputEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `MIDIInput`. Use it to inspect the instance API.
   */
  static prototype: MIDIInput;

  /**
   * Construct an instance with `new MIDIInput()`.
   *
   * The **`MIDIInput`** interface of the Web MIDI API receives messages from a MIDI input port. Available only in secure contexts.
   */
  constructor();
}
