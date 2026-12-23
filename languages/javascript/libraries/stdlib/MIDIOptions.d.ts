/**
 * Options for midi. Pass to `navigator.requestMIDIAccess()`. Supported fields include `software` and `sysex`.
 */
declare class MIDIOptions {

  /**
   * A `Boolean` value that, if set to `true`, allows the system to utilize any installed software synthesizers. The default value is `false`.
   */
  software: boolean;

  /**
   * A `Boolean` value that, if set to `true`, allows the ability to send and receive system exclusive (sysex) messages. The default value is `false`.
   */
  sysex: boolean;
}
