/**
 * Pass an options object to `new RTCIceCandidate()`. Pass to `RTCPeerConnection.addIceCandidate()`. Supported fields include `candidate`, `sdpMLineIndex`, `sdpMid` and `usernameFragment`.
 */
declare class RTCIceCandidateInit {

  /**
   * A string describing the properties of the candidate, taken directly from the SDP attribute `"candidate"`.
   */
  candidate: string;

  /**
   * A number property containing the zero-based index of the m-line with which the candidate is associated, within the SDP of the media description, or `null` if no such associated exists. The default is `null`.
   */
  sdpMLineIndex: number | null;

  /**
   * A string containing the identification tag of the media stream with which the candidate is associated, or `null` if there is no associated media stream. The default is `null`.
   */
  sdpMid: string | null;

  /**
   * A string containing the username fragment (usually referred to in shorthand as "ufrag" or "ice-ufrag").
   */
  usernameFragment: string | null;
}
