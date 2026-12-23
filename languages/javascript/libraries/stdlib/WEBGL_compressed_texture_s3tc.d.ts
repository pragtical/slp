/**
 * The **`WEBGL_compressed_texture_s3tc`** extension is part of the WebGL API and exposes four S3TC compressed texture formats.
 */
declare class WEBGL_compressed_texture_s3tc {

  /**
   * A DXT1-compressed image in an RGB image format.
   */
  COMPRESSED_RGB_S3TC_DXT1_EXT: 0x83F0;

  /**
   * A DXT1-compressed image in an RGB image format with an on/off alpha value.
   */
  COMPRESSED_RGBA_S3TC_DXT1_EXT: 0x83F1;

  /**
   * A DXT3-compressed image in an RGBA image format. Compared to a 32-bit RGBA texture, it offers 4:1 compression.
   */
  COMPRESSED_RGBA_S3TC_DXT3_EXT: 0x83F2;

  /**
   * A DXT5-compressed image in an RGBA image format. It also provides a 4:1 compression, but differs to the DXT3 compression in how the alpha compression is done.
   */
  COMPRESSED_RGBA_S3TC_DXT5_EXT: 0x83F3;
}
