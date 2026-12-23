/**
 * Options for media encoding. Pass to `MediaCapabilities.encodingInfo()`. Include `type`.
 */
declare class MediaEncodingConfiguration extends MediaConfiguration {

  /**
   * Required type for `MediaEncodingConfiguration`. Pass to `MediaCapabilities.encodingInfo()`.
   */
  type: MediaEncodingType;
}
