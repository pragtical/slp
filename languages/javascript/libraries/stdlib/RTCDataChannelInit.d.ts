/**
 * Options for rtc data channel. Pass to `RTCPeerConnection.createDataChannel()`. Supported fields include `id`, `maxPacketLifeTime`, `maxRetransmits` and `negotiated`.
 */
declare class RTCDataChannelInit {

  /**
   * Set the initial `id` value for `RTCDataChannel`. The read-only `RTCDataChannel` property `id` returns an ID number (between 0 and 65,534) which uniquely identifies the `RTCDataChannel`. This ID is set at the time the data channel is created, either by the user agent (if `RTCDataChannel.negotiated` is `false`) or by the site or app script (if `negotiated` is `true`).
   */
  id: number;

  /**
   * Set the initial `maxPacketLifeTime` value for `RTCDataChannel`. The read-only `RTCDataChannel` property `maxPacketLifeTime` returns the amount of time, in milliseconds, the browser is allowed to take to attempt to transmit a message, as set when the data channel was created, or `null`. This limits how long the browser can continue to attempt to transmit and retransmit the message before giving up.
   */
  maxPacketLifeTime: number;

  /**
   * Set the initial `maxRetransmits` value for `RTCDataChannel`. The read-only `RTCDataChannel` property `maxRetransmits` returns the maximum number of times the browser should try to retransmit a message before giving up, as set when the data channel was created, or `null`, which indicates that there is no maximum. This can only be set when the `RTCDataChannel` is created by calling `RTCPeerConnection.createDataChannel()`, using the `maxRetransmits` field in the specified `options`.
   */
  maxRetransmits: number;

  /**
   * Set the initial `negotiated` value for `RTCDataChannel`. The read-only `RTCDataChannel` property `negotiated` indicates whether the `RTCDataChannel`'s connection was negotiated by the Web app (`true`) or by the WebRTC layer (`false`). The default is `false`.
   */
  negotiated: boolean;

  /**
   * Set the initial `ordered` value for `RTCDataChannel`. The read-only `RTCDataChannel` property `ordered` indicates whether or not the data channel guarantees in-order delivery of messages; the default is `true`, which indicates that the data channel is indeed ordered. This is set when the `RTCDataChannel` is created, by setting the `ordered` property on the object passed as `RTCPeerConnection.createDataChannel()`'s `options` parameter.
   */
  ordered: boolean;

  /**
   * Set the initial `protocol` value for `RTCDataChannel`. The read-only `RTCDataChannel` property `protocol` returns a string containing the name of the subprotocol in use. If no protocol was specified when the data channel was created, then this property's value is the empty string (`""`).
   */
  protocol: string;
}
