/**
 * The **`EXT_texture_filter_anisotropic`** extension is part of the WebGL API and exposes two constants for anisotropic filtering (AF).
 */
declare class EXT_texture_filter_anisotropic {

  /**
   * Passed to `texParameter` to set the desired maximum anisotropy for a texture.
   */
  TEXTURE_MAX_ANISOTROPY_EXT: 0x84FE;

  /**
   * Returns the maximum available anisotropy.
   */
  MAX_TEXTURE_MAX_ANISOTROPY_EXT: 0x84FF;
}
