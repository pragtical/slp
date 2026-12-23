/**
 * The **`WEBGL_compressed_texture_astc`** extension is part of the WebGL API and exposes Adaptive Scalable Texture Compression (ASTC) compressed texture formats to WebGL.
 */
declare class WEBGL_compressed_texture_astc {

  /**
   * The **`WEBGL_compressed_texture_astc.getSupportedProfiles()`** method returns an array of strings containing the names of the ASTC profiles supported by the implementation.
   */
  getSupportedProfiles(): string[];

  /**
   * Compressed RGBA astc 4x4 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_4x4_KHR: 0x93B0;

  /**
   * Compressed RGBA astc 5x4 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_5x4_KHR: 0x93B1;

  /**
   * Compressed RGBA astc 5x5 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_5x5_KHR: 0x93B2;

  /**
   * Compressed RGBA astc 6x5 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_6x5_KHR: 0x93B3;

  /**
   * Compressed RGBA astc 6x6 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_6x6_KHR: 0x93B4;

  /**
   * Compressed RGBA astc 8x5 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_8x5_KHR: 0x93B5;

  /**
   * Compressed RGBA astc 8x6 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_8x6_KHR: 0x93B6;

  /**
   * Compressed RGBA astc 8x8 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_8x8_KHR: 0x93B7;

  /**
   * Compressed RGBA astc 10x5 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_10x5_KHR: 0x93B8;

  /**
   * Compressed RGBA astc 10x6 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_10x6_KHR: 0x93B9;

  /**
   * Compressed RGBA astc 10x8 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_10x8_KHR: 0x93BA;

  /**
   * Compressed RGBA astc 10x10 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_10x10_KHR: 0x93BB;

  /**
   * Compressed RGBA astc 12x10 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_12x10_KHR: 0x93BC;

  /**
   * Compressed RGBA astc 12x12 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_ASTC_12x12_KHR: 0x93BD;

  /**
   * Compressed srgb8 alpha8 astc 4x4 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_4x4_KHR: 0x93D0;

  /**
   * Compressed srgb8 alpha8 astc 5x4 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_5x4_KHR: 0x93D1;

  /**
   * Compressed srgb8 alpha8 astc 5x5 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_5x5_KHR: 0x93D2;

  /**
   * Compressed srgb8 alpha8 astc 6x5 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_6x5_KHR: 0x93D3;

  /**
   * Compressed srgb8 alpha8 astc 6x6 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_6x6_KHR: 0x93D4;

  /**
   * Compressed srgb8 alpha8 astc 8x5 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_8x5_KHR: 0x93D5;

  /**
   * Compressed srgb8 alpha8 astc 8x6 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_8x6_KHR: 0x93D6;

  /**
   * Compressed srgb8 alpha8 astc 8x8 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_8x8_KHR: 0x93D7;

  /**
   * Compressed srgb8 alpha8 astc 10x5 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_10x5_KHR: 0x93D8;

  /**
   * Compressed srgb8 alpha8 astc 10x6 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_10x6_KHR: 0x93D9;

  /**
   * Compressed srgb8 alpha8 astc 10x8 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_10x8_KHR: 0x93DA;

  /**
   * Compressed srgb8 alpha8 astc 10x10 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_10x10_KHR: 0x93DB;

  /**
   * Compressed srgb8 alpha8 astc 12x10 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_12x10_KHR: 0x93DC;

  /**
   * Compressed srgb8 alpha8 astc 12x12 khr texture format. Obtain the `WEBGL_compressed_texture_astc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB8_ALPHA8_ASTC_12x12_KHR: 0x93DD;
}
