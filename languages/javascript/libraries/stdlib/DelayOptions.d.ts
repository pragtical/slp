/**
 * Options for delay. Supported fields include `delayTime` and `maxDelayTime`.
 */
declare class DelayOptions extends AudioNodeOptions {

  /**
   * The initial delay time for the node, in seconds. The
   */
  delayTime: number;

  /**
   * The maximum delay time for the node, in seconds.
   */
  maxDelayTime: number;
}
