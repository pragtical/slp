/**
 * Options for media recorder. Supported fields include `audioBitsPerSecond`, `bitsPerSecond`, `mimeType` and `videoBitsPerSecond`.
 */
declare class MediaRecorderOptions {

  /**
   * The chosen bitrate for the audio component of the media.
   */
  audioBitsPerSecond: number;

  /**
   * The chosen bitrate for the audio and video components of the media.
   */
  bitsPerSecond: number;

  /**
   * A MIME type specifying the format for the resulting media; you may specify the container format (the browser will select its preferred codecs for audio and/or video), or you may use the `codecs` parameter and/or the `profiles` parameter to provide detailed information about which codecs to use and how to configure them.
   */
  mimeType: string;

  /**
   * The chosen bitrate for the video component of the media.
   */
  videoBitsPerSecond: number;
}
