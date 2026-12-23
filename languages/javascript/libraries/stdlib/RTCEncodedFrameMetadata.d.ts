/**
 * Rtc encoded frame metadata interface. Members include `contributingSources`, `mimeType`, `payloadType` and `rtpTimestamp`.
 */
declare class RTCEncodedFrameMetadata {

  /**
   * An `Array` of sources (ssrc) that have contributed to the frame.
   */
  contributingSources: number[];

  /**
   * A string containing the `MIME type` of the codec used, such as "video/VP8".
   */
  mimeType: string;

  /**
   * A positive integer value in the range from 0 to 127 that describes the format of the RTP payload.
   */
  payloadType: number;

  /**
   * A positive integer that reflects the sampling instant of the first octet in the RTP data packet (see `3550`).
   */
  rtpTimestamp: number;

  /**
   * A positive integer value indicating synchronization source ("ssrc") of the stream of RTP packets that are described by this encoded video frame.
   */
  synchronizationSource: number;
}
