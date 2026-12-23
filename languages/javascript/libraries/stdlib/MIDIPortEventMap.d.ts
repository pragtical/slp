/**
 * Midi port event map interface. Pass to `MIDIPort.addEventListener()` and `MIDIPort.removeEventListener()`.
 */
declare class MIDIPortEventMap {

  /**
   * The `statechange` event supplies a `MIDIConnectionEvent` to a listener registered for this name.
   */
  statechange: MIDIConnectionEvent;
}
