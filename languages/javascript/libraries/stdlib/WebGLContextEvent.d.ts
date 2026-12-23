/**
 * The **`WebGLContextEvent`** interface is part of the WebGL API and is an interface for an event that is generated in response to a status change to the WebGL rendering context.
 */
declare class WebGLContextEvent extends Event {

  /**
   * The read-only **`WebGLContextEvent.statusMessage`** property contains additional event status information, or is an empty string if no additional information is available.
   */
  statusMessage: string;

  /**
   * Prototype shared by instances of `WebGLContextEvent`. Use it to inspect the instance API.
   */
  static prototype: WebGLContextEvent;

  /**
   * Construct an instance with `new WebGLContextEvent(type, eventInit)`.
   *
   * The **`WebGLContextEvent`** interface is part of the WebGL API and is an interface for an event that is generated in response to a status change to the WebGL rendering context.
   */
  constructor(type: string, eventInit?: WebGLContextEventInit);
}
