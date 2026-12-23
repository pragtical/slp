/**
 * Extends `MIDIPortEventMap` with midi input event map behavior. Pass to `MIDIInput.addEventListener()` and `MIDIInput.removeEventListener()`.
 */
declare class MIDIInputEventMap extends MIDIPortEventMap {

  /**
   * The `midimessage` event supplies a `MIDIMessageEvent` to a listener registered for this name.
   */
  midimessage: MIDIMessageEvent;
}
