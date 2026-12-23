/**
 * The **`RTCPeerConnectionIceErrorEvent`** interface—based upon the Event interface—provides details pertaining to an ICE error announced by sending an icecandidateerror event to the RTCPeerConnection object.
 */
declare class RTCPeerConnectionIceErrorEvent extends Event {

  /**
   * The RTCPeerConnectionIceErrorEvent property **`address`** is a string which indicates the local IP address being used to communicate with the STUN or TURN server during negotiations. The error which occurred involved this address.
   */
  address: string | null;

  /**
   * The `errorCode` property of the `RTCPeerConnectionIceErrorEvent` interface represents the [STUN error code](https://www.iana.org/assignments/stun-parameters#stun-parameters-6) returned by the `STUN` or `TURN` server if there was an error during ICE negotiation.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCPeerConnectionIceErrorEvent/errorCode)
   */
  errorCode: number;

  /**
   * The `errorText` property of the `RTCPeerConnectionIceErrorEvent` interface represents the STUN error reason text returned by the `STUN` or `TURN` server if there was an error during ICE negotiation.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCPeerConnectionIceErrorEvent/errorText)
   */
  errorText: string;

  /**
   * The `port` property of the `RTCPeerConnectionIceErrorEvent` interface represents the port number over which communication with the `STUN` or `TURN` server is taking place.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCPeerConnectionIceErrorEvent/port)
   */
  port: number | null;

  /**
   * The `url` property of the `RTCPeerConnectionIceErrorEvent` interface is a string indicating the URL of the `STUN` or `TURN` server with which the error occurred.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCPeerConnectionIceErrorEvent/url)
   */
  url: string;

  /**
   * Prototype shared by instances of `RTCPeerConnectionIceErrorEvent`. Use it to inspect the instance API.
   */
  static prototype: RTCPeerConnectionIceErrorEvent;

  /**
   * Construct an instance with `new RTCPeerConnectionIceErrorEvent(type, eventInitDict)`.
   *
   * The **`RTCPeerConnectionIceErrorEvent`** interface—based upon the Event interface—provides details pertaining to an ICE error announced by sending an icecandidateerror event to the RTCPeerConnection object.
   */
  constructor(type: string, eventInitDict: RTCPeerConnectionIceErrorEventInit);
}
