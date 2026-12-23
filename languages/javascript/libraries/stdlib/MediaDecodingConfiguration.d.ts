/**
 * Options for media decoding. Pass to `MediaCapabilities.decodingInfo()`. Include `type`.
 */
declare class MediaDecodingConfiguration extends MediaConfiguration {

  /**
   * Object specifying the key system configuration for encrypted media.
   */
  keySystemConfiguration: MediaCapabilitiesKeySystemConfiguration;

  /**
   * Required type for `MediaDecodingConfiguration`. Pass to `MediaCapabilities.decodingInfo()`.
   */
  type: MediaDecodingType;
}
