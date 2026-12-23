/**
 * The **`MIDIAccess`** interface of the Web MIDI API provides methods for listing MIDI input and output devices, and obtaining access to those devices. Available only in secure contexts.
 */
declare class MIDIAccess extends EventTarget {

  /**
   * The **`inputs`** read-only property of the MIDIAccess interface provides access to any available MIDI input ports.
   */
  inputs: MIDIInputMap;

  /**
   * Assign a callback for the `statechange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MIDIAccess/statechange_event)
   */
  onstatechange: ((this: MIDIAccess, ev: MIDIConnectionEvent) => any) | null;

  /**
   * The **`outputs`** read-only property of the MIDIAccess interface provides access to any available MIDI output ports.
   */
  outputs: MIDIOutputMap;

  /**
   * The **`sysexEnabled`** read-only property of the MIDIAccess interface indicates whether system exclusive support is enabled on the current MIDIAccess instance.
   */
  sysexEnabled: boolean;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: MIDIAccess, ev: MIDIAccessEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: MIDIAccess, ev: MIDIAccessEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `MIDIAccess`. Use it to inspect the instance API.
   */
  static prototype: MIDIAccess;

  /**
   * Construct an instance with `new MIDIAccess()`.
   *
   * The **`MIDIAccess`** interface of the Web MIDI API provides methods for listing MIDI input and output devices, and obtaining access to those devices. Available only in secure contexts.
   */
  constructor();
}
