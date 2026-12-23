/**
 * Options for rtc rtp encoding. Supported fields include `active`, `maxBitrate`, `maxFramerate` and `networkPriority`.
 */
declare class RTCRtpEncodingParameters extends RTCRtpCodingParameters {

  /**
   * Setting this value `true` (the default) causes this encoding to be sent, while `false` stops it from being sent and used (but does not cause the SSRC to be removed).
   */
  active: boolean;

  /**
   * A positive integer indicating the maximum number of bits per second that the user agent is allowed to grant to tracks encoded with this encoding.
   */
  maxBitrate: number;

  /**
   * A value specifying the maximum number of frames per second to allow for this encoding.
   */
  maxFramerate: number;

  /**
   * Optional network priority for `RTCRtpEncodingParameters`. Supply the field as `networkPriority: RTCPriorityType`.
   */
  networkPriority: RTCPriorityType;

  /**
   * A string indicating the priority of the `RTCRtpSender`, which may determine how the user agent allocates bandwidth between senders.
   */
  priority: RTCPriorityType;

  /**
   * Only used for senders whose track's `kind` is `video`, this is a floating-point value specifying a factor by which to scale down the video during encoding.
   */
  scaleResolutionDownBy: number;
}
