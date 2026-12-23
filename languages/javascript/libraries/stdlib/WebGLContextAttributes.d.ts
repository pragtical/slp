/**
 * Web GL context attributes interface. Pass to `HTMLCanvasElement.getContext()`.
 */
declare class WebGLContextAttributes {

  /**
   * A boolean value that indicates if the canvas contains an alpha buffer.
   */
  alpha: boolean;

  /**
   * A boolean value that indicates whether or not to perform anti-aliasing if possible.
   */
  antialias: boolean;

  /**
   * A boolean value that indicates that the drawing buffer is requested to have a depth buffer of at least 16 bits.
   */
  depth: boolean;

  /**
   * A boolean value that hints the user agent to reduce the latency by desynchronizing the canvas paint cycle from the event loop.
   */
  desynchronized: boolean;

  /**
   * A boolean value that indicates if a context will be created if the system performance is low or if no hardware GPU is available.
   */
  failIfMajorPerformanceCaveat: boolean;

  /**
   * Optional power preference for `WebGLContextAttributes`. Pass to `HTMLCanvasElement.getContext()`.
   */
  powerPreference: WebGLPowerPreference;

  /**
   * A boolean value that indicates that the page compositor will assume the drawing buffer contains colors with pre-multiplied alpha.
   */
  premultipliedAlpha: boolean;

  /**
   * If the value is true the buffers will not be cleared and will preserve their values until cleared or overwritten by the author.
   */
  preserveDrawingBuffer: boolean;

  /**
   * A boolean value that indicates that the drawing buffer is requested to have a stencil buffer of at least 8 bits.
   */
  stencil: boolean;

  /**
   * A boolean value that hints to the user agent to use a compatible graphics adapter for an immersive XR device. Setting this synchronous flag at context creation is discouraged; rather call the asynchronous `WebGLRenderingContext.makeXRCompatible()` method the moment you intend to start an XR session.
   */
  xrCompatible: boolean;
}
