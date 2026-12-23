/**
 * Pass an options object to `new RTCDataChannelEvent()`. Include `channel`.
 */
declare class RTCDataChannelEventInit extends EventInit {

  /**
   * A `RTCDataChannel`, representing the data channel being associated with the event.
   */
  channel: RTCDataChannel;
}
