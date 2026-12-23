/**
 * Media capabilities info interface. Members include `powerEfficient`, `smooth` and `supported`.
 */
declare class MediaCapabilitiesInfo {

  /**
   * `true` if playback of the media will be power efficient. Otherwise, it is `false`.
   */
  powerEfficient: boolean;

  /**
   * `true` if playback of the media will be smooth (of high quality). Otherwise it is `false`.
   */
  smooth: boolean;

  /**
   * `true` if the media content can be encoded at all. Otherwise, it is `false`.
   */
  supported: boolean;
}
