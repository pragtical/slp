/**
 * The **`MIDIMessageEvent`** interface of the Web MIDI API represents the event passed to the midimessage event of the MIDIInput interface. A midimessage event is fired every time a MIDI message is sent from a device represented by a MIDIInput, for example when a MIDI keyboard key is pressed, a knob is tweaked, or a slider is moved. Available only in secure contexts.
 */
declare class MIDIMessageEvent extends Event {

  /**
   * The **`data`** read-only property of the MIDIMessageEvent interface returns the MIDI data bytes of a single MIDI message.
   */
  data: Uint8Array<ArrayBuffer> | null;

  /**
   * Prototype shared by instances of `MIDIMessageEvent`. Use it to inspect the instance API.
   */
  static prototype: MIDIMessageEvent;

  /**
   * Construct an instance with `new MIDIMessageEvent(type, eventInitDict)`.
   *
   * The **`MIDIMessageEvent`** interface of the Web MIDI API represents the event passed to the midimessage event of the MIDIInput interface. A midimessage event is fired every time a MIDI message is sent from a device represented by a MIDIInput, for example when a MIDI keyboard key is pressed, a knob is tweaked, or a slider is moved. Available only in secure contexts.
   */
  constructor(type: string, eventInitDict?: MIDIMessageEventInit);
}
