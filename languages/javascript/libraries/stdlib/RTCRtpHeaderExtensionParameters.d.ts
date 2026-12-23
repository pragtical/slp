/**
 * Options for rtc rtp header extension. Include `id` and `uri`.
 */
declare class RTCRtpHeaderExtensionParameters {

  /**
   * Optional encrypted for `RTCRtpHeaderExtensionParameters`. Supply the field as `encrypted: boolean`.
   */
  encrypted: boolean;

  /**
   * Required ID for `RTCRtpHeaderExtensionParameters`. Supply the field as `id: number`.
   */
  id: number;

  /**
   * Required URI for `RTCRtpHeaderExtensionParameters`. Supply the field as `uri: string`.
   */
  uri: string;
}
