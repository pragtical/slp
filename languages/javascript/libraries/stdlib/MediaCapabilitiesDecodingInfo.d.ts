/**
 * Extends `MediaCapabilitiesInfo` with media capabilities decoding info behavior. Returned by `MediaCapabilities.decodingInfo()`.
 */
declare class MediaCapabilitiesDecodingInfo extends MediaCapabilitiesInfo {

  /**
   * A `MediaKeySystemAccess` that can be used to create a `MediaKeys` object to set up encrypted playback, or `null` if decoding is not supported using the supplied configuration.
   */
  keySystemAccess: MediaKeySystemAccess | null;
}
