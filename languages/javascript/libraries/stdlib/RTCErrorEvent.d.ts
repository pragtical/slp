/**
 * The WebRTC API's **`RTCErrorEvent`** interface represents an error sent to a WebRTC object. It's based on the standard Event interface, but adds RTC-specific information describing the error, as shown below.
 */
declare class RTCErrorEvent extends Event {

  /**
   * The read-only RTCErrorEvent property **`error`** contains an RTCError object describing the details of the error which the event is announcing.
   */
  error: RTCError;

  /**
   * Prototype shared by instances of `RTCErrorEvent`. Use it to inspect the instance API.
   */
  static prototype: RTCErrorEvent;

  /**
   * Construct an instance with `new RTCErrorEvent(type, eventInitDict)`.
   *
   * The WebRTC API's **`RTCErrorEvent`** interface represents an error sent to a WebRTC object. It's based on the standard Event interface, but adds RTC-specific information describing the error, as shown below.
   */
  constructor(type: string, eventInitDict: RTCErrorEventInit);
}
