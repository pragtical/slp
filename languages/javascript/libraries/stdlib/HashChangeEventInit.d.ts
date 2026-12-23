/**
 * Pass an options object to `new HashChangeEvent()`. Supported fields include `newURL` and `oldURL`.
 */
declare class HashChangeEventInit extends EventInit {

  /**
   * A string containing the new URL. Its default value is the empty string (`""`).
   */
  newURL: string;

  /**
   * A string containing the old URL. Its default value is the empty string (`""`).
   */
  oldURL: string;
}
