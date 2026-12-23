/**
 * The **`RTCDataChannelEvent`** interface represents an event related to a specific RTCDataChannel.
 */
declare class RTCDataChannelEvent extends Event {

  /**
   * The read-only property **`RTCDataChannelEvent.channel`** returns the RTCDataChannel associated with the event.
   */
  channel: RTCDataChannel;

  /**
   * Prototype shared by instances of `RTCDataChannelEvent`. Use it to inspect the instance API.
   */
  static prototype: RTCDataChannelEvent;

  /**
   * Construct an instance with `new RTCDataChannelEvent(type, eventInitDict)`.
   *
   * The **`RTCDataChannelEvent`** interface represents an event related to a specific RTCDataChannel.
   */
  constructor(type: string, eventInitDict: RTCDataChannelEventInit);
}
