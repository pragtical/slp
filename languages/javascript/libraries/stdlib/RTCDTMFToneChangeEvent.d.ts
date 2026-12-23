/**
 * The **`RTCDTMFToneChangeEvent`** interface represents events sent to indicate that DTMF tones have started or finished playing. This interface is used by the tonechange event.
 */
declare class RTCDTMFToneChangeEvent extends Event {

  /**
   * The read-only property **`RTCDTMFToneChangeEvent.tone`** returns the DTMF character which has just begun to play, or an empty string (""). if all queued tones have finished playing (that is, RTCDTMFSender.toneBuffer is empty).
   */
  tone: string;

  /**
   * Prototype shared by instances of `RTCDTMFToneChangeEvent`. Use it to inspect the instance API.
   */
  static prototype: RTCDTMFToneChangeEvent;

  /**
   * Construct an instance with `new RTCDTMFToneChangeEvent(type, eventInitDict)`.
   *
   * The **`RTCDTMFToneChangeEvent`** interface represents events sent to indicate that DTMF tones have started or finished playing. This interface is used by the tonechange event.
   */
  constructor(type: string, eventInitDict?: RTCDTMFToneChangeEventInit);
}
