/**
 * The **`EXT_sRGB`** extension is part of the WebGL API and adds sRGB support to textures and framebuffer objects.
 */
declare class EXT_sRGB {

  /**
   * Unsized sRGB format that leaves the precision up to the driver.
   */
  SRGB_EXT: 0x8C40;

  /**
   * Unsized sRGB format with unsized alpha component.
   */
  SRGB_ALPHA_EXT: 0x8C42;

  /**
   * Sized (8-bit) sRGB and alpha formats.
   */
  SRGB8_ALPHA8_EXT: 0x8C43;

  /**
   * Returns the framebuffer color encoding.
   */
  FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING_EXT: 0x8210;
}
