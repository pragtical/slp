/**
 * The **`WEBGL_compressed_texture_etc`** extension is part of the WebGL API and exposes 10 ETC/EAC compressed texture formats.
 */
declare class WEBGL_compressed_texture_etc {

  /**
   * One-channel (red) unsigned format compression.
   */
  COMPRESSED_R11_EAC: 0x9270;

  /**
   * One-channel (red) signed format compression.
   */
  COMPRESSED_SIGNED_R11_EAC: 0x9271;

  /**
   * Two-channel (red and green) unsigned format compression.
   */
  COMPRESSED_RG11_EAC: 0x9272;

  /**
   * Two-channel (red and green) signed format compression.
   */
  COMPRESSED_SIGNED_RG11_EAC: 0x9273;

  /**
   * Compresses RGB8 data with no alpha channel.
   */
  COMPRESSED_RGB8_ETC2: 0x9274;

  /**
   * Compresses sRGB8 data with no alpha channel.
   */
  COMPRESSED_SRGB8_ETC2: 0x9275;

  /**
   * Similar to `RGB8_ETC`, but with ability to punch through the alpha channel, which means to make it completely opaque or transparent.
   */
  COMPRESSED_RGB8_PUNCHTHROUGH_ALPHA1_ETC2: 0x9276;

  /**
   * Similar to `SRGB8_ETC`, but with ability to punch through the alpha channel, which means to make it completely opaque or transparent.
   */
  COMPRESSED_SRGB8_PUNCHTHROUGH_ALPHA1_ETC2: 0x9277;

  /**
   * Compresses RGBA8 data. The RGB part is encoded the same as `RGB_ETC2`, but the alpha part is encoded separately.
   */
  COMPRESSED_RGBA8_ETC2_EAC: 0x9278;

  /**
   * Compresses sRGBA8 data. The sRGB part is encoded the same as `SRGB_ETC2`, but the alpha part is encoded separately.
   */
  COMPRESSED_SRGB8_ALPHA8_ETC2_EAC: 0x9279;
}
