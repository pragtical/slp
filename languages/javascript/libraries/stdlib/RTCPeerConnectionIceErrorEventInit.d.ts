/**
 * Pass an options object to `new RTCPeerConnectionIceErrorEvent()`. Include `errorCode`.
 */
declare class RTCPeerConnectionIceErrorEventInit extends EventInit {

  /**
   * A string indicating the local address used to communicate with the `STUN` or `TURN` server.
   */
  address: string | null;

  /**
   * A positive number providing the STUN error code returned by the STUN or TURN server.
   */
  errorCode: number;

  /**
   * A string providing the STUN reason text returned by the STUN or TURN server.
   */
  errorText: string;

  /**
   * A positive number indicating the local port used to communicate with the STUN or TURN server.
   */
  port: number | null;

  /**
   * A string indicating the URL of the STUN or TURN server being used.
   */
  url: string;
}
