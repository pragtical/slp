/**
 * Extends `RTCEncodedFrameMetadata` with rtc encoded audio frame metadata behavior. Returned by `RTCEncodedAudioFrame.getMetadata()`.
 */
declare class RTCEncodedAudioFrameMetadata extends RTCEncodedFrameMetadata {

  /**
   * The sequence number of an incoming audio frame (not used for outgoing frames) that can be used for reconstructing the original send-order of frames.
   */
  sequenceNumber: number;
}
