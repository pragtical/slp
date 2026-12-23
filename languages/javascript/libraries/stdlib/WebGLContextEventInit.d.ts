/**
 * Pass an options object to `new WebGLContextEvent()`. Supported fields include `statusMessage`.
 */
declare class WebGLContextEventInit extends EventInit {

  /**
   * A string with additional status information. It defaults to the empty string (`""`).
   */
  statusMessage: string;
}
