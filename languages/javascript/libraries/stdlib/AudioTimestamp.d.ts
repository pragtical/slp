/**
 * Audio timestamp interface. Returned by `AudioContext.getOutputTimestamp()`.
 */
declare class AudioTimestamp {

  /**
   * Optional context time for `AudioTimestamp`. Returned by `AudioContext.getOutputTimestamp()`.
   */
  contextTime: number;

  /**
   * Optional performance time for `AudioTimestamp`. Returned by `AudioContext.getOutputTimestamp()`.
   */
  performanceTime: DOMHighResTimeStamp;
}
