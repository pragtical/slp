/**
 * Options for rtc offer. Pass to `RTCPeerConnection.createOffer()`. Supported fields include `iceRestart`, `offerToReceiveAudio` and `offerToReceiveVideo`.
 */
declare class RTCOfferOptions extends RTCOfferAnswerOptions {

  /**
   * To restart ICE on an active connection, set this to `true`.
   */
  iceRestart: boolean;

  /**
   * Provides additional control over the directionality of audio. For example, it can be used to ensure that audio can be received, regardless if audio is sent or not.
   */
  offerToReceiveAudio: boolean;

  /**
   * Provides additional control over the directionality of video. For example, it can be used to ensure that video can be received, regardless if video is sent or not.
   */
  offerToReceiveVideo: boolean;
}
