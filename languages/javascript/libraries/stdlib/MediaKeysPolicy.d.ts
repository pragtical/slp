/**
 * Media keys policy interface. Pass to `MediaKeys.getStatusForPolicy()`.
 */
declare class MediaKeysPolicy {

  /**
   * A string indicating the semantic version of the minimum HDCP version to check for usability, such as `1.0`, `1.4`, `2.2`, `2.3`.
   */
  minHdcpVersion: string;
}
