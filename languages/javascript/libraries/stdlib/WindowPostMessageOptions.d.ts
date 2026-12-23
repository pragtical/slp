/**
 * Options for window post message. Pass to `postMessage()` and `window.postMessage()`. Supported fields include `targetOrigin`.
 */
declare class WindowPostMessageOptions extends StructuredSerializeOptions {

  /**
   * Has the same meaning as the `targetOrigin` parameter.
   */
  targetOrigin: string;
}
