/**
 * The **`GeolocationPositionError`** interface represents the reason of an error occurring when using the geolocating device.
 */
declare class GeolocationPositionError {

  /**
   * The **`code`** read-only property of the GeolocationPositionError interface is an unsigned short representing the error code.
   */
  code: number;

  /**
   * The **`message`** read-only property of the GeolocationPositionError interface returns a human-readable string describing the details of the error.
   */
  message: string;

  /**
   * Named value for denied on `GeolocationPositionError`. Compare against `GeolocationPositionError.PERMISSION_DENIED` to avoid depending on the numeric code.
   */
  PERMISSION_DENIED: 1;

  /**
   * Named value for unavailable on `GeolocationPositionError`. Compare against `GeolocationPositionError.POSITION_UNAVAILABLE` to avoid depending on the numeric code.
   */
  POSITION_UNAVAILABLE: 2;

  /**
   * Named value for timeout on `GeolocationPositionError`. Compare against `GeolocationPositionError.TIMEOUT` to avoid depending on the numeric code.
   */
  TIMEOUT: 3;

  /**
   * Prototype shared by instances of `GeolocationPositionError`. Use it to inspect the instance API.
   */
  static prototype: GeolocationPositionError;

  /**
   * Construct an instance with `new GeolocationPositionError()`.
   *
   * The **`GeolocationPositionError`** interface represents the reason of an error occurring when using the geolocating device.
   */
  constructor();

  /**
   * Named value for denied on `GeolocationPositionError`. Compare against `GeolocationPositionError.PERMISSION_DENIED` to avoid depending on the numeric code.
   */
  static PERMISSION_DENIED: 1;

  /**
   * Named value for unavailable on `GeolocationPositionError`. Compare against `GeolocationPositionError.POSITION_UNAVAILABLE` to avoid depending on the numeric code.
   */
  static POSITION_UNAVAILABLE: 2;

  /**
   * Named value for timeout on `GeolocationPositionError`. Compare against `GeolocationPositionError.TIMEOUT` to avoid depending on the numeric code.
   */
  static TIMEOUT: 3;
}
