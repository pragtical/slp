/**
 * The **`WEBGL_compressed_texture_pvrtc`** extension is part of the WebGL API and exposes four PVRTC compressed texture formats.
 */
declare class WEBGL_compressed_texture_pvrtc {

  /**
   * RGB compression in 4-bit mode. One block for each 4×4 pixels.
   */
  COMPRESSED_RGB_PVRTC_4BPPV1_IMG: 0x8C00;

  /**
   * RGB compression in 2-bit mode. One block for each 8×4 pixels.
   */
  COMPRESSED_RGB_PVRTC_2BPPV1_IMG: 0x8C01;

  /**
   * RGBA compression in 4-bit mode. One block for each 4×4 pixels.
   */
  COMPRESSED_RGBA_PVRTC_4BPPV1_IMG: 0x8C02;

  /**
   * RGBA compression in 2-bit mode. One block for each 8×4 pixels.
   */
  COMPRESSED_RGBA_PVRTC_2BPPV1_IMG: 0x8C03;
}
