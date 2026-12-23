/**
 * The **`MIDIInputMap`** read-only interface of the Web MIDI API provides the set of MIDI input ports that are currently available. Available only in secure contexts.
 */
declare class MIDIInputMap extends ReadonlyMap {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: MIDIInput, key: string, parent: MIDIInputMap) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `MIDIInputMap`. Use it to inspect the instance API.
   */
  static prototype: MIDIInputMap;

  /**
   * Construct an instance with `new MIDIInputMap()`.
   *
   * The **`MIDIInputMap`** read-only interface of the Web MIDI API provides the set of MIDI input ports that are currently available. Available only in secure contexts.
   */
  constructor();
}
