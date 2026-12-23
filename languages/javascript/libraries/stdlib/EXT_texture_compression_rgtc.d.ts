/**
 * The **`EXT_texture_compression_rgtc`** extension is part of the WebGL API and exposes 4 RGTC compressed texture formats. RGTC is a block-based texture compression format suited for unsigned and signed red and red-green textures (Red-Green Texture Compression).
 */
declare class EXT_texture_compression_rgtc {

  /**
   * Compressed red rgtc1 ext texture format. Obtain the `EXT_texture_compression_rgtc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RED_RGTC1_EXT: 0x8DBB;

  /**
   * Compressed signed red rgtc1 ext texture format. Obtain the `EXT_texture_compression_rgtc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SIGNED_RED_RGTC1_EXT: 0x8DBC;

  /**
   * Compressed red green rgtc2 ext texture format. Obtain the `EXT_texture_compression_rgtc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_RED_GREEN_RGTC2_EXT: 0x8DBD;

  /**
   * Compressed signed red green rgtc2 ext texture format. Obtain the `EXT_texture_compression_rgtc` extension from `gl.getExtension()` before uploading data with `compressedTexImage2D()`.
   */
  COMPRESSED_SIGNED_RED_GREEN_RGTC2_EXT: 0x8DBE;
}
