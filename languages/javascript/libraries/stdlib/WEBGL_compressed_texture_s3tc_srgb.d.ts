/**
 * The **`WEBGL_compressed_texture_s3tc_srgb`** extension is part of the WebGL API and exposes four S3TC compressed texture formats for the sRGB colorspace.
 */
declare class WEBGL_compressed_texture_s3tc_srgb {

  /**
   * Compressed srgb s3 tc dxt1 ext texture format. Obtain the `WEBGL_compressed_texture_s3tc_srgb` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB_S3TC_DXT1_EXT: 0x8C4C;

  /**
   * Compressed srgb alpha s3 tc dxt1 ext texture format. Obtain the `WEBGL_compressed_texture_s3tc_srgb` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT: 0x8C4D;

  /**
   * Compressed srgb alpha s3 tc dxt3 ext texture format. Obtain the `WEBGL_compressed_texture_s3tc_srgb` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT: 0x8C4E;

  /**
   * Compressed srgb alpha s3 tc dxt5 ext texture format. Obtain the `WEBGL_compressed_texture_s3tc_srgb` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT: 0x8C4F;
}
