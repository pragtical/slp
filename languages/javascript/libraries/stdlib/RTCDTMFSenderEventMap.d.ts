/**
 * Rtcdtmf sender event map interface. Pass to `RTCDTMFSender.addEventListener()` and `RTCDTMFSender.removeEventListener()`.
 */
declare class RTCDTMFSenderEventMap {

  /**
   * The `tonechange` event supplies a `RTCDTMFToneChangeEvent` to a listener registered for this name.
   */
  tonechange: RTCDTMFToneChangeEvent;
}
