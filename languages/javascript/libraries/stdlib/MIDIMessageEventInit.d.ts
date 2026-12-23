/**
 * Pass an options object to `new MIDIMessageEvent()`. Supported fields include `data`.
 */
declare class MIDIMessageEventInit extends EventInit {

  /**
   * A `Uint8Array` instance containing the data bytes of the MIDI message.
   */
  data: Uint8Array<ArrayBuffer>;
}
