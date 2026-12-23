/**
 * The **`MIDIPort`** interface of the Web MIDI API represents a MIDI input or output port. Available only in secure contexts.
 */
declare class MIDIPort extends EventTarget {

  /**
   * The **`connection`** read-only property of the MIDIPort interface returns the connection state of the port.
   */
  connection: MIDIPortConnectionState;

  /**
   * The **`id`** read-only property of the MIDIPort interface returns the unique ID of the port.
   */
  id: string;

  /**
   * The **`manufacturer`** read-only property of the MIDIPort interface returns the manufacturer of the port.
   */
  manufacturer: string | null;

  /**
   * The **`name`** read-only property of the MIDIPort interface returns the system name of the port.
   */
  name: string | null;

  /**
   * Assign a callback for the `statechange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MIDIPort/statechange_event)
   */
  onstatechange: ((this: MIDIPort, ev: MIDIConnectionEvent) => any) | null;

  /**
   * The **`state`** read-only property of the MIDIPort interface returns the state of the port.
   */
  state: MIDIPortDeviceState;

  /**
   * The **`type`** read-only property of the MIDIPort interface returns the type of the port, indicating whether this is an input or output MIDI port.
   */
  type: MIDIPortType;

  /**
   * The **`version`** read-only property of the MIDIPort interface returns the version of the port.
   */
  version: string | null;

  /**
   * The **`close()`** method of the MIDIPort interface makes the access to the MIDI device connected to this MIDIPort unavailable.
   */
  close(): Promise<MIDIPort>;

  /**
   * The **`open()`** method of the MIDIPort interface makes the MIDI device connected to this MIDIPort explicitly available.
   */
  open(): Promise<MIDIPort>;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: MIDIPort, ev: MIDIPortEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: MIDIPort, ev: MIDIPortEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `MIDIPort`. Use it to inspect the instance API.
   */
  static prototype: MIDIPort;

  /**
   * Construct an instance with `new MIDIPort()`.
   *
   * The **`MIDIPort`** interface of the Web MIDI API represents a MIDI input or output port. Available only in secure contexts.
   */
  constructor();
}
