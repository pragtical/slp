/**
 * Pass an options object to `new MIDIConnectionEvent()`. Supported fields include `port`.
 */
declare class MIDIConnectionEventInit extends EventInit {

  /**
   * The `MIDIPort` instance representing the port that has connected or disconnected.
   */
  port: MIDIPort;
}
