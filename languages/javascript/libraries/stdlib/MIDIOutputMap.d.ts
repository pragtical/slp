/**
 * The **`MIDIOutputMap`** read-only interface of the Web MIDI API provides the set of MIDI output ports that are currently available. Available only in secure contexts.
 */
declare class MIDIOutputMap extends ReadonlyMap {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: MIDIOutput, key: string, parent: MIDIOutputMap) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `MIDIOutputMap`. Use it to inspect the instance API.
   */
  static prototype: MIDIOutputMap;

  /**
   * Construct an instance with `new MIDIOutputMap()`.
   *
   * The **`MIDIOutputMap`** read-only interface of the Web MIDI API provides the set of MIDI output ports that are currently available. Available only in secure contexts.
   */
  constructor();
}
