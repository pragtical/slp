/**
 * Options for position. Pass to `Geolocation.getCurrentPosition()` and `Geolocation.watchPosition()`. Supported fields include `enableHighAccuracy`, `maximumAge` and `timeout`.
 */
declare class PositionOptions {

  /**
   * A boolean value that indicates the application would like to receive the best possible results. If `true` and if the device is able to provide a more accurate position, it will do so. Note that this can result in slower response times or increased power consumption (with a GPS chip on a mobile device for example).
   */
  enableHighAccuracy: boolean;

  /**
   * A positive `long` value indicating the maximum age in milliseconds of a possible cached position that is acceptable to return. If set to `0`, it means that the device cannot use a cached position and must attempt to retrieve the real current position. If set to `Infinity` the device must return a cached position regardless of its age. Default: `0`.
   */
  maximumAge: number;

  /**
   * A positive `long` value representing the maximum length of time (in milliseconds) the device is allowed to take in order to return a position. The default value is `Infinity`, meaning that `getCurrentPosition()` won't return until the position is available.
   */
  timeout: number;
}
