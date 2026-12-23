/**
 * Midi access event map interface. Pass to `MIDIAccess.addEventListener()` and `MIDIAccess.removeEventListener()`.
 */
declare class MIDIAccessEventMap {

  /**
   * The `statechange` event supplies a `MIDIConnectionEvent` to a listener registered for this name.
   */
  statechange: MIDIConnectionEvent;
}
