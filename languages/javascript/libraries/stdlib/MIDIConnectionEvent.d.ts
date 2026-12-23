/**
 * The **`MIDIConnectionEvent`** interface of the Web MIDI API is the event passed to the statechange event of the MIDIAccess interface and the statechange event of the MIDIPort interface. This occurs any time a new port becomes available, or when a previously available port becomes unavailable. For example, this event is fired whenever a MIDI device is either plugged in to or unplugged from a computer. Available only in secure contexts.
 */
declare class MIDIConnectionEvent extends Event {

  /**
   * The **`port`** read-only property of the MIDIConnectionEvent interface returns the port that has been disconnected or connected.
   */
  port: MIDIPort | null;

  /**
   * Prototype shared by instances of `MIDIConnectionEvent`. Use it to inspect the instance API.
   */
  static prototype: MIDIConnectionEvent;

  /**
   * Construct an instance with `new MIDIConnectionEvent(type, eventInitDict)`.
   *
   * The **`MIDIConnectionEvent`** interface of the Web MIDI API is the event passed to the statechange event of the MIDIAccess interface and the statechange event of the MIDIPort interface. This occurs any time a new port becomes available, or when a previously available port becomes unavailable. For example, this event is fired whenever a MIDI device is either plugged in to or unplugged from a computer. Available only in secure contexts.
   */
  constructor(type: string, eventInitDict?: MIDIConnectionEventInit);
}
