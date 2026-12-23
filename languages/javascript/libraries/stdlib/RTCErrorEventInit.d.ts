/**
 * Pass an options object to `new RTCErrorEvent()`. Include `error`.
 */
declare class RTCErrorEventInit extends EventInit {

  /**
   * A `RTCError` describing the cause and the location of the error.
   */
  error: RTCError;
}
