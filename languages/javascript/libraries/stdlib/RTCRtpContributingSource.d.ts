/**
 * Rtc rtp contributing source interface. Returned by `RTCRtpReceiver.getContributingSources()`.
 */
declare class RTCRtpContributingSource {

  /**
   * A floating-point value between 0.0 and 1.0 specifying the audio level contained in the last RTP packet played from the synchronization source.
   */
  audioLevel: number;

  /**
   * The RTP timestamp (an integer `DOMHighResTimeStamp`) of the media.
   */
  rtpTimestamp: number;

  /**
   * A positive integer value specifying the SSRC identifier of the synchronization source.
   */
  source: number;

  /**
   * A `DOMHighResTimeStamp` indicating the most recent time at which a frame originating from this source was delivered to the receiver's `MediaStreamTrack`
   */
  timestamp: DOMHighResTimeStamp;
}
