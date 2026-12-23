/**
 * The **`EXT_texture_compression_bptc`** extension is part of the WebGL API and exposes 4 BPTC compressed texture formats. These compression formats are called BC7 and BC6H in Microsoft's DirectX API.
 */
declare class EXT_texture_compression_bptc {

  /**
   * Compressed RGBA bptc unorm ext texture format. Obtain the `EXT_texture_compression_bptc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGBA_BPTC_UNORM_EXT: 0x8E8C;

  /**
   * Compressed srgb alpha bptc unorm ext texture format. Obtain the `EXT_texture_compression_bptc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SRGB_ALPHA_BPTC_UNORM_EXT: 0x8E8D;

  /**
   * Compressed RGB bptc signed float ext texture format. Obtain the `EXT_texture_compression_bptc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGB_BPTC_SIGNED_FLOAT_EXT: 0x8E8E;

  /**
   * Compressed RGB bptc unsigned float ext texture format. Obtain the `EXT_texture_compression_bptc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_EXT: 0x8E8F;
}
