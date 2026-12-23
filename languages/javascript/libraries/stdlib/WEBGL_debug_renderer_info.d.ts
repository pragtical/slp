/**
 * The **`WEBGL_debug_renderer_info`** extension is part of the WebGL API and exposes two constants with information about the graphics driver for debugging purposes.
 */
declare class WEBGL_debug_renderer_info {

  /**
   * Passed to `getParameter` to get the vendor string of the graphics driver.
   */
  UNMASKED_VENDOR_WEBGL: 0x9245;

  /**
   * Passed to `getParameter` to get the renderer string of the graphics driver.
   */
  UNMASKED_RENDERER_WEBGL: 0x9246;
}
